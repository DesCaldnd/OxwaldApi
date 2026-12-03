package auth

import (
	"context"
	"crypto"
	"crypto/ecdh"
	"crypto/ecdsa"
	"crypto/ed25519"
	"crypto/elliptic"
	"crypto/rsa"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"io"
	"math/big"
	"net/http"
	"sync"
	"time"
)

const (
	// DefaultJWKSURL is the default OxwaldId JWKS endpoint.
	DefaultJWKSURL = "https://oxwald.ru/pass/.well-known/jwks.json"
	// DefaultIssuer is the default OxwaldId OIDC issuer URL.
	DefaultIssuer = "https://oxwald.ru/pass"
	// DefaultRefreshInterval is the default background JWKS refresh interval.
	DefaultRefreshInterval = 15 * time.Minute
	// DefaultMinRefreshCooldown is the minimum interval between kid-miss triggered refreshes.
	DefaultMinRefreshCooldown = 10 * time.Second
)

// KeyProvider resolves public signing keys by key ID (kid).
type KeyProvider interface {
	GetKey(ctx context.Context, kid string) (crypto.PublicKey, error)
}

// JWKSOption configures a JWKSProvider.
type JWKSOption func(*JWKSProvider)

// WithHTTPClient sets a custom HTTP client used to fetch JWKS.
func WithHTTPClient(client *http.Client) JWKSOption {
	return func(p *JWKSProvider) {
		if client != nil {
			p.httpClient = client
		}
	}
}

// WithRefreshInterval sets the periodic background refresh interval.
// A non-positive duration disables periodic background refreshes.
func WithRefreshInterval(d time.Duration) JWKSOption {
	return func(p *JWKSProvider) {
		p.refreshInterval = d
	}
}

// WithMinRefreshCooldown sets the minimum delay between kid-miss triggered refreshes.
func WithMinRefreshCooldown(d time.Duration) JWKSOption {
	return func(p *JWKSProvider) {
		if d >= 0 {
			p.minRefreshCooldown = d
		}
	}
}

// WithClock overrides the clock used by JWKSProvider (primarily for testing).
func WithClock(now func() time.Time) JWKSOption {
	return func(p *JWKSProvider) {
		if now != nil {
			p.now = now
		}
	}
}

// JWKSProvider fetches and caches JSON Web Key Sets with background refresh,
// fallback to the last known good keyset on remote outage, and rate-limited
// refresh on unknown key IDs.
type JWKSProvider struct {
	url                string
	httpClient         *http.Client
	refreshInterval    time.Duration
	minRefreshCooldown time.Duration
	now                func() time.Time

	mu          sync.RWMutex
	keys        map[string]crypto.PublicKey
	lastAttempt time.Time

	refreshMu sync.Mutex

	stopMu  sync.Mutex
	cancel  context.CancelFunc
	stopped chan struct{}
}

// NewJWKSProvider creates a new JWKSProvider for jwksURL.
// If jwksURL is empty, DefaultJWKSURL is used.
func NewJWKSProvider(jwksURL string, opts ...JWKSOption) *JWKSProvider {
	if jwksURL == "" {
		jwksURL = DefaultJWKSURL
	}
	p := &JWKSProvider{
		url:                jwksURL,
		httpClient:         &http.Client{Timeout: 10 * time.Second},
		refreshInterval:    DefaultRefreshInterval,
		minRefreshCooldown: DefaultMinRefreshCooldown,
		now:                time.Now,
		keys:               make(map[string]crypto.PublicKey),
	}
	for _, opt := range opts {
		if opt != nil {
			opt(p)
		}
	}
	return p
}

// Start performs an initial JWKS fetch and launches the periodic background refresh loop.
// Even if the initial fetch fails, the background loop is started so recovery happens
// automatically when the remote endpoint becomes reachable again.
func (p *JWKSProvider) Start(ctx context.Context) error {
	err := p.Refresh(ctx)

	p.stopMu.Lock()
	if p.cancel == nil && p.refreshInterval > 0 {
		bgCtx, cancel := context.WithCancel(ctx)
		done := make(chan struct{})
		p.cancel = cancel
		p.stopped = done
		go p.refreshLoop(bgCtx, done)
	}
	p.stopMu.Unlock()

	return err
}

// Close stops the background refresh goroutine if it is running.
func (p *JWKSProvider) Close() {
	p.stopMu.Lock()
	cancel := p.cancel
	done := p.stopped
	p.cancel = nil
	p.stopped = nil
	p.stopMu.Unlock()

	if cancel != nil {
		cancel()
		<-done
	}
}

func (p *JWKSProvider) refreshLoop(ctx context.Context, done chan struct{}) {
	defer close(done)
	ticker := time.NewTicker(p.refreshInterval)
	defer ticker.Stop()

	for {
		select {
		case <-ctx.Done():
			return
		case <-ticker.C:
			_ = p.Refresh(ctx)
		}
	}
}

// GetKey returns the public key matching kid. On a cache miss, it triggers a
// rate-limited refresh before returning ErrKeyNotFound.
func (p *JWKSProvider) GetKey(ctx context.Context, kid string) (crypto.PublicKey, error) {
	if key, ok := p.lookup(kid); ok {
		return key, nil
	}

	// Rate-limited refresh on cache miss.
	if p.canTriggerRefresh() {
		_ = p.Refresh(ctx)
		if key, ok := p.lookup(kid); ok {
			return key, nil
		}
	}

	return nil, ErrKeyNotFound
}

func (p *JWKSProvider) lookup(kid string) (crypto.PublicKey, bool) {
	p.mu.RLock()
	defer p.mu.RUnlock()

	if kid != "" {
		k, ok := p.keys[kid]
		return k, ok
	}
	// If no kid was specified in the JWT header and exactly one key exists, use it.
	if len(p.keys) == 1 {
		for _, k := range p.keys {
			return k, true
		}
	}
	return nil, false
}

func (p *JWKSProvider) canTriggerRefresh() bool {
	p.mu.RLock()
	last := p.lastAttempt
	p.mu.RUnlock()
	if last.IsZero() {
		return true
	}
	return p.now().Sub(last) >= p.minRefreshCooldown
}

// Refresh fetches the JWKS document and atomically replaces the cached keyset.
// If the fetch or parsing fails, the previously cached keyset is preserved.
func (p *JWKSProvider) Refresh(ctx context.Context) error {
	p.refreshMu.Lock()
	defer p.refreshMu.Unlock()

	p.mu.Lock()
	p.lastAttempt = p.now()
	p.mu.Unlock()

	req, err := http.NewRequestWithContext(ctx, http.MethodGet, p.url, nil)
	if err != nil {
		return fmt.Errorf("auth: build jwks request: %w", err)
	}
	req.Header.Set("Accept", "application/json")

	resp, err := p.httpClient.Do(req)
	if err != nil {
		return fmt.Errorf("auth: fetch jwks: %w", err)
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return fmt.Errorf("auth: jwks endpoint returned status %d", resp.StatusCode)
	}

	body, err := io.ReadAll(io.LimitReader(resp.Body, 1<<20)) // 1 MiB safety limit
	if err != nil {
		return fmt.Errorf("auth: read jwks body: %w", err)
	}

	parsed, err := parseJWKS(body)
	if err != nil {
		return err
	}
	if len(parsed) == 0 {
		return fmt.Errorf("auth: jwks contains no usable signing keys")
	}

	p.mu.Lock()
	p.keys = parsed
	p.mu.Unlock()
	return nil
}

type jwksDocument struct {
	Keys []jwkKey `json:"keys"`
}

type jwkKey struct {
	Kty string `json:"kty"`
	Use string `json:"use"`
	Kid string `json:"kid"`
	Alg string `json:"alg"`
	Crv string `json:"crv"`
	X   string `json:"x"`
	Y   string `json:"y"`
	N   string `json:"n"`
	E   string `json:"e"`
}

func parseJWKS(data []byte) (map[string]crypto.PublicKey, error) {
	var doc jwksDocument
	if err := json.Unmarshal(data, &doc); err != nil {
		return nil, fmt.Errorf("auth: decode jwks json: %w", err)
	}

	keys := make(map[string]crypto.PublicKey, len(doc.Keys))
	for _, k := range doc.Keys {
		if k.Use != "" && k.Use != "sig" {
			continue
		}
		pub, err := parseJWK(k)
		if err != nil {
			continue
		}
		keys[k.Kid] = pub
	}
	return keys, nil
}

func parseJWK(k jwkKey) (crypto.PublicKey, error) {
	switch k.Kty {
	case "OKP":
		if k.Crv != "Ed25519" {
			return nil, fmt.Errorf("unsupported OKP curve %q", k.Crv)
		}
		raw, err := base64.RawURLEncoding.DecodeString(k.X)
		if err != nil || len(raw) != ed25519.PublicKeySize {
			return nil, fmt.Errorf("invalid Ed25519 key")
		}
		return ed25519.PublicKey(raw), nil

	case "RSA":
		nBytes, err := base64.RawURLEncoding.DecodeString(k.N)
		if err != nil || len(nBytes) == 0 {
			return nil, fmt.Errorf("invalid RSA modulus")
		}
		eBytes, err := base64.RawURLEncoding.DecodeString(k.E)
		if err != nil || len(eBytes) == 0 {
			return nil, fmt.Errorf("invalid RSA exponent")
		}
		eBig := new(big.Int).SetBytes(eBytes)
		if !eBig.IsInt64() {
			return nil, fmt.Errorf("RSA exponent out of range")
		}
		e := int(eBig.Int64())
		if e < 3 || e%2 == 0 {
			return nil, fmt.Errorf("invalid RSA exponent")
		}
		n := new(big.Int).SetBytes(nBytes)
		if n.BitLen() < 2048 {
			return nil, fmt.Errorf("RSA key too small")
		}
		return &rsa.PublicKey{N: n, E: e}, nil

	case "EC":
		if k.Crv != "P-256" {
			return nil, fmt.Errorf("unsupported EC curve %q", k.Crv)
		}
		xBytes, err := base64.RawURLEncoding.DecodeString(k.X)
		if err != nil || len(xBytes) == 0 || len(xBytes) > 32 {
			return nil, fmt.Errorf("invalid EC x coordinate")
		}
		yBytes, err := base64.RawURLEncoding.DecodeString(k.Y)
		if err != nil || len(yBytes) == 0 || len(yBytes) > 32 {
			return nil, fmt.Errorf("invalid EC y coordinate")
		}
		// Validate point is on P-256 using crypto/ecdh uncompressed format: 0x04 || X(32) || Y(32).
		uncompressed := make([]byte, 65)
		uncompressed[0] = 0x04
		copy(uncompressed[1+32-len(xBytes):33], xBytes)
		copy(uncompressed[33+32-len(yBytes):65], yBytes)
		if _, err := ecdh.P256().NewPublicKey(uncompressed); err != nil {
			return nil, fmt.Errorf("EC point not on P-256: %w", err)
		}
		return &ecdsa.PublicKey{
			Curve: elliptic.P256(),
			X:     new(big.Int).SetBytes(xBytes),
			Y:     new(big.Int).SetBytes(yBytes),
		}, nil

	default:
		return nil, fmt.Errorf("unsupported JWK kty %q", k.Kty)
	}
}
