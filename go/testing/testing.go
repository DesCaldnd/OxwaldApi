// Package oxwaldtesting provides test doubles and helpers for unit-testing
// Go services that integrate with OxwaldApi without running an OxwaldId server.
package oxwaldtesting

import (
	"context"
	"crypto"
	"crypto/ecdsa"
	"crypto/ed25519"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/rsa"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math/big"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

// KeyAlgorithm selects the signing algorithm used by FakeJWKS.
type KeyAlgorithm string

const (
	AlgEdDSA KeyAlgorithm = "EdDSA"
	AlgRS256 KeyAlgorithm = "RS256"
	AlgES256 KeyAlgorithm = "ES256"
)

// FakeJWKSOption configures FakeJWKS.
type FakeJWKSOption func(*FakeJWKS)

// WithFakeIssuer sets the "iss" claim written into signed tokens (default: auth.DefaultIssuer).
func WithFakeIssuer(issuer string) FakeJWKSOption {
	return func(f *FakeJWKS) {
		f.issuer = issuer
	}
}

// WithFakeAlgorithm sets the signing algorithm for generated keys (default: AlgEdDSA).
func WithFakeAlgorithm(alg KeyAlgorithm) FakeJWKSOption {
	return func(f *FakeJWKS) {
		f.alg = alg
	}
}

type signingKey struct {
	kid     string
	alg     KeyAlgorithm
	privKey crypto.Signer
	jwk     map[string]any
}

// FakeJWKS is an in-process JWKS HTTP server and JWT signer for deterministic unit tests.
type FakeJWKS struct {
	server *httptest.Server
	issuer string
	alg    KeyAlgorithm

	mu          sync.RWMutex
	keys        []signingKey
	active      signingKey
	seq         int
	unavailable bool
	reqCount    atomic.Int64
}

// NewFakeJWKS generates an ephemeral signing keypair and starts an httptest.Server
// serving /.well-known/jwks.json. Call Close() when done.
func NewFakeJWKS(opts ...FakeJWKSOption) *FakeJWKS {
	f := &FakeJWKS{
		issuer: auth.DefaultIssuer,
		alg:    AlgEdDSA,
	}
	for _, opt := range opts {
		if opt != nil {
			opt(f)
		}
	}

	f.RotateKey()

	mux := http.NewServeMux()
	mux.HandleFunc("/.well-known/jwks.json", f.handleJWKS)
	mux.HandleFunc("/", f.handleJWKS)
	f.server = httptest.NewServer(mux)
	return f
}

func (f *FakeJWKS) handleJWKS(w http.ResponseWriter, _ *http.Request) {
	f.reqCount.Add(1)

	f.mu.RLock()
	unavail := f.unavailable
	jwkList := make([]map[string]any, len(f.keys))
	for i, k := range f.keys {
		jwkList[i] = k.jwk
	}
	f.mu.RUnlock()

	if unavail {
		http.Error(w, "service unavailable", http.StatusServiceUnavailable)
		return
	}

	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(map[string]any{"keys": jwkList})
}

// URL returns the full /.well-known/jwks.json URL served by this FakeJWKS instance.
func (f *FakeJWKS) URL() string {
	return f.server.URL + "/.well-known/jwks.json"
}

// Issuer returns the issuer value embedded in tokens signed by this FakeJWKS instance.
func (f *FakeJWKS) Issuer() string {
	return f.issuer
}

// ActiveKid returns the key ID currently used to sign new tokens.
func (f *FakeJWKS) ActiveKid() string {
	f.mu.RLock()
	defer f.mu.RUnlock()
	return f.active.kid
}

// RequestCount returns the total number of HTTP requests received by the JWKS server.
func (f *FakeJWKS) RequestCount() int {
	return int(f.reqCount.Load())
}

// SetUnavailable toggles HTTP 503 responses on the JWKS endpoint to test outage fallback.
func (f *FakeJWKS) SetUnavailable(unavailable bool) {
	f.mu.Lock()
	f.unavailable = unavailable
	f.mu.Unlock()
}

// RotateKey generates a new ephemeral keypair, publishes it in the JWKS document,
// and activates it for subsequent SignToken calls. Returns the new kid.
func (f *FakeJWKS) RotateKey() string {
	f.mu.Lock()
	defer f.mu.Unlock()

	f.seq++
	kid := fmt.Sprintf("test-key-%d", f.seq)
	sk, err := generateSigningKey(kid, f.alg)
	if err != nil {
		panic(fmt.Sprintf("oxwaldtesting: generate key: %v", err))
	}
	f.keys = append(f.keys, sk)
	f.active = sk
	return kid
}

// Close shuts down the underlying httptest.Server.
func (f *FakeJWKS) Close() {
	if f.server != nil {
		f.server.Close()
	}
}

// SignToken creates a signed JWT representing principal valid for ttl from now.
func (f *FakeJWKS) SignToken(principal *auth.AuthPrincipal, ttl time.Duration) (string, error) {
	if principal == nil {
		principal = NewTestPrincipal()
	}
	now := time.Now()
	claims := map[string]any{
		"iss":      f.issuer,
		"sub":      principal.UserID,
		"iat":      now.Unix(),
		"nbf":      now.Unix(),
		"exp":      now.Add(ttl).Unix(),
		"app_tier": string(principal.AppTier),
	}
	if principal.DeviceID != "" {
		claims["did"] = principal.DeviceID
	}
	if principal.SessionID != "" {
		claims["sid"] = principal.SessionID
	}
	if principal.AppID != "" {
		claims["azp"] = principal.AppID
	}
	if principal.Email != "" {
		claims["email"] = principal.Email
	}
	if principal.FamilyID != "" {
		claims["family_id"] = principal.FamilyID
	}
	if len(principal.Teams) > 0 {
		teams := make(map[string]string, len(principal.Teams))
		for id, role := range principal.Teams {
			teams[id] = string(role)
		}
		claims["teams"] = teams
	}
	if len(principal.Scopes) > 0 {
		claims["scope"] = strings.Join(principal.Scopes, " ")
	}
	return f.SignTokenWithClaims(claims)
}

// SignTokenWithClaims signs an arbitrary JWT claims map with the current active key.
func (f *FakeJWKS) SignTokenWithClaims(claims map[string]any) (string, error) {
	f.mu.RLock()
	sk := f.active
	f.mu.RUnlock()

	headerJSON, err := json.Marshal(map[string]string{
		"alg": string(sk.alg),
		"typ": "JWT",
		"kid": sk.kid,
	})
	if err != nil {
		return "", err
	}
	payloadJSON, err := json.Marshal(claims)
	if err != nil {
		return "", err
	}

	signingInput := base64.RawURLEncoding.EncodeToString(headerJSON) + "." +
		base64.RawURLEncoding.EncodeToString(payloadJSON)

	sig, err := signBytes(sk, []byte(signingInput))
	if err != nil {
		return "", err
	}
	return signingInput + "." + base64.RawURLEncoding.EncodeToString(sig), nil
}

func generateSigningKey(kid string, alg KeyAlgorithm) (signingKey, error) {
	switch alg {
	case AlgEdDSA:
		pub, priv, err := ed25519.GenerateKey(rand.Reader)
		if err != nil {
			return signingKey{}, err
		}
		return signingKey{
			kid:     kid,
			alg:     alg,
			privKey: priv,
			jwk: map[string]any{
				"kty": "OKP",
				"crv": "Ed25519",
				"use": "sig",
				"alg": "EdDSA",
				"kid": kid,
				"x":   base64.RawURLEncoding.EncodeToString(pub),
			},
		}, nil

	case AlgRS256:
		priv, err := rsa.GenerateKey(rand.Reader, 2048)
		if err != nil {
			return signingKey{}, err
		}
		eBytes := big.NewInt(int64(priv.PublicKey.E)).Bytes()
		return signingKey{
			kid:     kid,
			alg:     alg,
			privKey: priv,
			jwk: map[string]any{
				"kty": "RSA",
				"use": "sig",
				"alg": "RS256",
				"kid": kid,
				"n":   base64.RawURLEncoding.EncodeToString(priv.PublicKey.N.Bytes()),
				"e":   base64.RawURLEncoding.EncodeToString(eBytes),
			},
		}, nil

	case AlgES256:
		priv, err := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
		if err != nil {
			return signingKey{}, err
		}
		xBuf := make([]byte, 32)
		yBuf := make([]byte, 32)
		priv.PublicKey.X.FillBytes(xBuf)
		priv.PublicKey.Y.FillBytes(yBuf)
		return signingKey{
			kid:     kid,
			alg:     alg,
			privKey: priv,
			jwk: map[string]any{
				"kty": "EC",
				"crv": "P-256",
				"use": "sig",
				"alg": "ES256",
				"kid": kid,
				"x":   base64.RawURLEncoding.EncodeToString(xBuf),
				"y":   base64.RawURLEncoding.EncodeToString(yBuf),
			},
		}, nil

	default:
		return signingKey{}, fmt.Errorf("unsupported algorithm %q", alg)
	}
}

func signBytes(sk signingKey, input []byte) ([]byte, error) {
	switch sk.alg {
	case AlgEdDSA:
		priv := sk.privKey.(ed25519.PrivateKey)
		return ed25519.Sign(priv, input), nil
	case AlgRS256:
		priv := sk.privKey.(*rsa.PrivateKey)
		sum := sha256.Sum256(input)
		return rsa.SignPKCS1v15(rand.Reader, priv, crypto.SHA256, sum[:])
	case AlgES256:
		priv := sk.privKey.(*ecdsa.PrivateKey)
		sum := sha256.Sum256(input)
		r, s, err := ecdsa.Sign(rand.Reader, priv, sum[:])
		if err != nil {
			return nil, err
		}
		sig := make([]byte, 64)
		r.FillBytes(sig[:32])
		s.FillBytes(sig[32:])
		return sig, nil
	default:
		return nil, fmt.Errorf("unsupported algorithm %q", sk.alg)
	}
}

// FakeAuthContext returns a context carrying principal as if authenticated by go/auth middleware.
func FakeAuthContext(ctx context.Context, principal *auth.AuthPrincipal) context.Context {
	if principal == nil {
		principal = NewTestPrincipal()
	}
	return auth.WithPrincipal(ctx, principal)
}

// PrincipalOption customizes a test AuthPrincipal built by NewTestPrincipal.
type PrincipalOption func(*auth.AuthPrincipal)

func WithUserID(id string) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.UserID = id }
}

func WithDeviceID(id string) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.DeviceID = id }
}

func WithSessionID(id string) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.SessionID = id }
}

func WithAppID(id string) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.AppID = id }
}

func WithTier(tier auth.AppTier) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.AppTier = tier }
}

func WithEmail(email string) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.Email = email }
}

func WithFamilyID(id string) PrincipalOption {
	return func(p *auth.AuthPrincipal) { p.FamilyID = id }
}

func WithTeam(teamID string, role auth.Role) PrincipalOption {
	return func(p *auth.AuthPrincipal) {
		if p.Teams == nil {
			p.Teams = make(map[string]auth.Role)
		}
		p.Teams[teamID] = role
	}
}

func WithScopes(scopes ...string) PrincipalOption {
	return func(p *auth.AuthPrincipal) {
		p.Scopes = append([]string(nil), scopes...)
	}
}

// NewTestPrincipal constructs an AuthPrincipal with sensible defaults for unit tests.
func NewTestPrincipal(opts ...PrincipalOption) *auth.AuthPrincipal {
	p := &auth.AuthPrincipal{
		UserID:    "user-test-1",
		DeviceID:  "device-test-1",
		SessionID: "session-test-1",
		AppID:     "oxwald.test",
		AppTier:   auth.TierEcosystem,
		Email:     "test@oxwald.ru",
		FamilyID:  "family-test-1",
		Teams:     map[string]auth.Role{},
		Scopes:    []string{"openid", "profile", "email"},
	}
	for _, opt := range opts {
		if opt != nil {
			opt(p)
		}
	}
	return p
}

// FakeRevocationStream implements idv1.AuthServiceClient for testing RevocationCache.WatchRevocations.
type FakeRevocationStream struct {
	mu           sync.Mutex
	activeStream *fakeRecvStream
	connectCount int
	connectCh    chan struct{}
	closed       bool
}

// NewFakeRevocationStream creates a new FakeRevocationStream.
func NewFakeRevocationStream() *FakeRevocationStream {
	return &FakeRevocationStream{
		connectCh: make(chan struct{}, 32),
	}
}

// Send delivers ev to the currently connected revocation stream (if any).
func (f *FakeRevocationStream) Send(ev *idv1.RevocationEvent) {
	f.mu.Lock()
	st := f.activeStream
	f.mu.Unlock()
	if st != nil {
		st.push(ev)
	}
}

// DropStream terminates the current stream with err (default io.EOF) to test reconnect logic.
func (f *FakeRevocationStream) DropStream(err error) {
	if err == nil {
		err = io.EOF
	}
	f.mu.Lock()
	st := f.activeStream
	f.activeStream = nil
	f.mu.Unlock()
	if st != nil {
		st.fail(err)
	}
}

// ConnectCount returns the number of times SubscribeRevocations was invoked.
func (f *FakeRevocationStream) ConnectCount() int {
	f.mu.Lock()
	defer f.mu.Unlock()
	return f.connectCount
}

// WaitConnected blocks until SubscribeRevocations has been called at least minCount times or ctx expires.
func (f *FakeRevocationStream) WaitConnected(ctx context.Context, minCount int) error {
	for {
		if f.ConnectCount() >= minCount {
			return nil
		}
		select {
		case <-ctx.Done():
			return ctx.Err()
		case <-f.connectCh:
		}
	}
}

// Close closes any active stream and prevents further connections.
func (f *FakeRevocationStream) Close() {
	f.mu.Lock()
	f.closed = true
	st := f.activeStream
	f.activeStream = nil
	f.mu.Unlock()
	if st != nil {
		st.fail(io.EOF)
	}
}

func (f *FakeRevocationStream) StartQrLogin(context.Context, *idv1.StartQrLoginRequest, ...grpc.CallOption) (*idv1.StartQrLoginResponse, error) {
	return nil, status.Error(codes.Unimplemented, "not implemented in FakeRevocationStream")
}

func (f *FakeRevocationStream) PollQrLogin(context.Context, *idv1.PollQrLoginRequest, ...grpc.CallOption) (grpc.ServerStreamingClient[idv1.PollQrLoginResponse], error) {
	return nil, status.Error(codes.Unimplemented, "not implemented in FakeRevocationStream")
}

func (f *FakeRevocationStream) ApproveQrLogin(context.Context, *idv1.ApproveQrLoginRequest, ...grpc.CallOption) (*idv1.ApproveQrLoginResponse, error) {
	return nil, status.Error(codes.Unimplemented, "not implemented in FakeRevocationStream")
}

func (f *FakeRevocationStream) IssueOfflinePassport(context.Context, *idv1.IssueOfflinePassportRequest, ...grpc.CallOption) (*idv1.IssueOfflinePassportResponse, error) {
	return nil, status.Error(codes.Unimplemented, "not implemented in FakeRevocationStream")
}

func (f *FakeRevocationStream) SubscribeRevocations(ctx context.Context, _ *idv1.SubscribeRevocationsRequest, _ ...grpc.CallOption) (grpc.ServerStreamingClient[idv1.SubscribeRevocationsResponse], error) {
	f.mu.Lock()
	if f.closed {
		f.mu.Unlock()
		return nil, errors.New("fake revocation stream closed")
	}
	st := &fakeRecvStream{
		ctx:    ctx,
		events: make(chan *idv1.RevocationEvent, 32),
		errCh:  make(chan error, 1),
	}
	f.activeStream = st
	f.connectCount++
	f.mu.Unlock()

	select {
	case f.connectCh <- struct{}{}:
	default:
	}
	return st, nil
}

type fakeRecvStream struct {
	ctx    context.Context
	events chan *idv1.RevocationEvent
	errCh  chan error
	once   sync.Once
}

func (s *fakeRecvStream) push(ev *idv1.RevocationEvent) {
	select {
	case s.events <- ev:
	case <-s.ctx.Done():
	}
}

func (s *fakeRecvStream) fail(err error) {
	s.once.Do(func() {
		s.errCh <- err
	})
}

func (s *fakeRecvStream) Recv() (*idv1.SubscribeRevocationsResponse, error) {
	select {
	case <-s.ctx.Done():
		return nil, s.ctx.Err()
	case err := <-s.errCh:
		return nil, err
	case ev := <-s.events:
		return &idv1.SubscribeRevocationsResponse{Event: ev}, nil
	}
}

func (s *fakeRecvStream) Header() (metadata.MD, error) { return nil, nil }
func (s *fakeRecvStream) Trailer() metadata.MD         { return nil }
func (s *fakeRecvStream) CloseSend() error             { return nil }
func (s *fakeRecvStream) Context() context.Context     { return s.ctx }
func (s *fakeRecvStream) SendMsg(any) error            { return nil }
func (s *fakeRecvStream) RecvMsg(any) error            { return nil }
