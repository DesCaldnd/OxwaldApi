package auth

import (
	"context"
	"crypto"
	"crypto/ecdsa"
	"crypto/ed25519"
	"crypto/rsa"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"math/big"
	"strings"
	"time"
)

const (
	// DefaultClockSkew is the default leeway applied to exp/nbf/iat checks.
	DefaultClockSkew = 30 * time.Second
)

// VerifierOption configures a Verifier.
type VerifierOption func(*Verifier)

// WithIssuer sets the expected JWT "iss" claim. Passing "" disables issuer verification.
func WithIssuer(issuer string) VerifierOption {
	return func(v *Verifier) {
		v.issuer = issuer
	}
}

// WithAudience sets an expected JWT "aud" claim. If non-empty, the token's aud
// claim (string or string array) must contain this value.
func WithAudience(audience string) VerifierOption {
	return func(v *Verifier) {
		v.audience = audience
	}
}

// WithClockSkew sets the allowed clock skew for exp, nbf, and iat validation.
func WithClockSkew(d time.Duration) VerifierOption {
	return func(v *Verifier) {
		if d >= 0 {
			v.clockSkew = d
		}
	}
}

// WithRevocationCache attaches a RevocationCache checked during Verify.
func WithRevocationCache(cache *RevocationCache) VerifierOption {
	return func(v *Verifier) {
		v.revocations = cache
	}
}

// WithVerifierClock overrides the clock used by Verifier (for testing).
func WithVerifierClock(now func() time.Time) VerifierOption {
	return func(v *Verifier) {
		if now != nil {
			v.now = now
		}
	}
}

// Verifier validates OxwaldId JWTs against a KeyProvider and optional RevocationCache.
type Verifier struct {
	keys        KeyProvider
	issuer      string
	audience    string
	clockSkew   time.Duration
	revocations *RevocationCache
	now         func() time.Time
}

// NewVerifier creates a JWT Verifier backed by keys.
func NewVerifier(keys KeyProvider, opts ...VerifierOption) *Verifier {
	v := &Verifier{
		keys:      keys,
		issuer:    DefaultIssuer,
		clockSkew: DefaultClockSkew,
		now:       time.Now,
	}
	for _, opt := range opts {
		if opt != nil {
			opt(v)
		}
	}
	return v
}

type jwtHeader struct {
	Alg string `json:"alg"`
	Kid string `json:"kid"`
	Typ string `json:"typ"`
}

type jwtClaims struct {
	Iss       string            `json:"iss"`
	Sub       string            `json:"sub"`
	Aud       json.RawMessage   `json:"aud"`
	Exp       *int64            `json:"exp"`
	Nbf       *int64            `json:"nbf"`
	Iat       *int64            `json:"iat"`
	Did       string            `json:"did"`
	DeviceID  string            `json:"device_id"`
	Sid       string            `json:"sid"`
	SessionID string            `json:"session_id"`
	Azp       string            `json:"azp"`
	AppID     string            `json:"app_id"`
	AppTier   string            `json:"app_tier"`
	Email     string            `json:"email"`
	FamilyID  string            `json:"family_id"`
	Teams     map[string]string `json:"teams"`
	Scope     string            `json:"scope"`
	Scopes    []string          `json:"scopes"`
}

// Verify validates rawToken and returns the extracted AuthPrincipal.
func (v *Verifier) Verify(ctx context.Context, rawToken string) (*AuthPrincipal, error) {
	if v == nil || v.keys == nil {
		return nil, fmt.Errorf("%w: verifier not configured", ErrInvalidToken)
	}
	rawToken = strings.TrimSpace(rawToken)
	if rawToken == "" {
		return nil, ErrMissingToken
	}

	parts := strings.Split(rawToken, ".")
	if len(parts) != 3 {
		return nil, fmt.Errorf("%w: malformed jwt", ErrInvalidToken)
	}

	headerBytes, err := base64.RawURLEncoding.DecodeString(parts[0])
	if err != nil {
		return nil, fmt.Errorf("%w: invalid header encoding", ErrInvalidToken)
	}
	var hdr jwtHeader
	if err := json.Unmarshal(headerBytes, &hdr); err != nil {
		return nil, fmt.Errorf("%w: invalid header json", ErrInvalidToken)
	}
	switch hdr.Alg {
	case "EdDSA", "RS256", "ES256":
	default:
		return nil, fmt.Errorf("%w: unsupported alg %q", ErrInvalidToken, hdr.Alg)
	}

	pubKey, err := v.keys.GetKey(ctx, hdr.Kid)
	if err != nil {
		return nil, err
	}

	sigBytes, err := base64.RawURLEncoding.DecodeString(parts[2])
	if err != nil {
		return nil, fmt.Errorf("%w: invalid signature encoding", ErrInvalidSignature)
	}

	signingInput := []byte(parts[0] + "." + parts[1])
	if err := verifySignature(hdr.Alg, pubKey, signingInput, sigBytes); err != nil {
		return nil, err
	}

	payloadBytes, err := base64.RawURLEncoding.DecodeString(parts[1])
	if err != nil {
		return nil, fmt.Errorf("%w: invalid payload encoding", ErrInvalidToken)
	}
	var claims jwtClaims
	if err := json.Unmarshal(payloadBytes, &claims); err != nil {
		return nil, fmt.Errorf("%w: invalid payload json", ErrInvalidToken)
	}

	now := v.now()
	if claims.Exp == nil {
		return nil, fmt.Errorf("%w: missing exp claim", ErrInvalidToken)
	}
	if now.Add(-v.clockSkew).After(time.Unix(*claims.Exp, 0)) {
		return nil, ErrTokenExpired
	}
	if claims.Nbf != nil && now.Add(v.clockSkew).Before(time.Unix(*claims.Nbf, 0)) {
		return nil, ErrTokenNotYetValid
	}
	if claims.Iat != nil && now.Add(v.clockSkew).Before(time.Unix(*claims.Iat, 0)) {
		return nil, ErrTokenNotYetValid
	}

	if v.issuer != "" && claims.Iss != v.issuer {
		return nil, fmt.Errorf("%w: got %q", ErrInvalidIssuer, claims.Iss)
	}
	if v.audience != "" && !matchesAudience(claims.Aud, v.audience) {
		return nil, ErrInvalidAudience
	}

	if claims.Sub == "" {
		return nil, fmt.Errorf("%w: missing sub claim", ErrInvalidToken)
	}

	principal := claimsToPrincipal(&claims)

	if v.revocations != nil && v.revocations.IsRevoked(principal.UserID, principal.DeviceID, principal.SessionID) {
		return nil, ErrRevoked
	}

	return principal, nil
}

func verifySignature(alg string, key crypto.PublicKey, signingInput, sig []byte) error {
	switch alg {
	case "EdDSA":
		pub, ok := key.(ed25519.PublicKey)
		if !ok {
			return fmt.Errorf("%w: key type mismatch for EdDSA", ErrInvalidSignature)
		}
		if !ed25519.Verify(pub, signingInput, sig) {
			return ErrInvalidSignature
		}
		return nil

	case "RS256":
		pub, ok := key.(*rsa.PublicKey)
		if !ok {
			return fmt.Errorf("%w: key type mismatch for RS256", ErrInvalidSignature)
		}
		sum := sha256.Sum256(signingInput)
		if err := rsa.VerifyPKCS1v15(pub, crypto.SHA256, sum[:], sig); err != nil {
			return ErrInvalidSignature
		}
		return nil

	case "ES256":
		pub, ok := key.(*ecdsa.PublicKey)
		if !ok {
			return fmt.Errorf("%w: key type mismatch for ES256", ErrInvalidSignature)
		}
		if len(sig) != 64 {
			return ErrInvalidSignature
		}
		r := new(big.Int).SetBytes(sig[:32])
		s := new(big.Int).SetBytes(sig[32:])
		sum := sha256.Sum256(signingInput)
		if !ecdsa.Verify(pub, sum[:], r, s) {
			return ErrInvalidSignature
		}
		return nil

	default:
		return fmt.Errorf("%w: unsupported alg %q", ErrInvalidToken, alg)
	}
}

func matchesAudience(raw json.RawMessage, expected string) bool {
	if len(raw) == 0 {
		return false
	}
	var single string
	if err := json.Unmarshal(raw, &single); err == nil {
		return single == expected
	}
	var list []string
	if err := json.Unmarshal(raw, &list); err == nil {
		for _, a := range list {
			if a == expected {
				return true
			}
		}
	}
	return false
}

func claimsToPrincipal(c *jwtClaims) *AuthPrincipal {
	deviceID := c.Did
	if deviceID == "" {
		deviceID = c.DeviceID
	}
	sessionID := c.Sid
	if sessionID == "" {
		sessionID = c.SessionID
	}
	appID := c.Azp
	if appID == "" {
		appID = c.AppID
	}

	var teams map[string]Role
	if len(c.Teams) > 0 {
		teams = make(map[string]Role, len(c.Teams))
		for id, roleStr := range c.Teams {
			teams[id] = ParseRole(roleStr)
		}
	}

	var scopes []string
	if c.Scope != "" {
		scopes = strings.Fields(c.Scope)
	} else if len(c.Scopes) > 0 {
		scopes = append([]string(nil), c.Scopes...)
	}

	return &AuthPrincipal{
		UserID:    c.Sub,
		DeviceID:  deviceID,
		SessionID: sessionID,
		AppID:     appID,
		AppTier:   ParseAppTier(c.AppTier),
		Email:     c.Email,
		FamilyID:  c.FamilyID,
		Teams:     teams,
		Scopes:    scopes,
	}
}
