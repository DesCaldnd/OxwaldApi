package auth

import (
	"context"
	"errors"
	"strings"
)

// AppTier distinguishes first-party ecosystem applications from third-party external OAuth apps.
type AppTier string

const (
	// TierEcosystem represents first-party Oxwald ecosystem applications.
	TierEcosystem AppTier = "ECOSYSTEM"
	// TierExternal represents third-party OAuth/OIDC applications.
	TierExternal AppTier = "EXTERNAL"
)

// ParseAppTier normalizes string representations of an AppTier claim.
func ParseAppTier(s string) AppTier {
	switch strings.ToUpper(strings.TrimSpace(s)) {
	case "ECOSYSTEM", "APP_TIER_ECOSYSTEM":
		return TierEcosystem
	case "EXTERNAL", "APP_TIER_EXTERNAL":
		return TierExternal
	default:
		return AppTier("")
	}
}

// Role represents a user's role within a Family or Team group.
type Role string

const (
	RoleOwner  Role = "OWNER"
	RoleAdmin  Role = "ADMIN"
	RoleMember Role = "MEMBER"
	RoleGuest  Role = "GUEST"
)

// ParseRole normalizes string representations of a group role claim.
func ParseRole(s string) Role {
	v := strings.ToUpper(strings.TrimSpace(s))
	v = strings.TrimPrefix(v, "GROUP_ROLE_")
	switch v {
	case "OWNER":
		return RoleOwner
	case "ADMIN":
		return RoleAdmin
	case "MEMBER":
		return RoleMember
	case "GUEST":
		return RoleGuest
	default:
		return Role(v)
	}
}

// AuthPrincipal holds the authenticated identity extracted from a verified OxwaldId JWT.
type AuthPrincipal struct {
	UserID    string
	DeviceID  string
	SessionID string
	AppID     string
	AppTier   AppTier
	Email     string
	FamilyID  string
	Teams     map[string]Role
	Scopes    []string
}

// HasScope reports whether the principal was granted the specified OAuth scope.
func (p *AuthPrincipal) HasScope(scope string) bool {
	if p == nil || scope == "" {
		return false
	}
	for _, s := range p.Scopes {
		if s == scope {
			return true
		}
	}
	return false
}

// IsEcosystem reports whether the token belongs to a first-party ECOSYSTEM application.
func (p *AuthPrincipal) IsEcosystem() bool {
	return p != nil && p.AppTier == TierEcosystem
}

// TeamRole returns the principal's role in teamID and whether they are a member of that team.
func (p *AuthPrincipal) TeamRole(teamID string) (Role, bool) {
	if p == nil || p.Teams == nil {
		return "", false
	}
	r, ok := p.Teams[teamID]
	return r, ok
}

type principalContextKey struct{}

// WithPrincipal attaches an AuthPrincipal to ctx.
func WithPrincipal(ctx context.Context, principal *AuthPrincipal) context.Context {
	return context.WithValue(ctx, principalContextKey{}, principal)
}

// FromContext extracts the AuthPrincipal previously stored in ctx via WithPrincipal.
func FromContext(ctx context.Context) (*AuthPrincipal, bool) {
	if ctx == nil {
		return nil, false
	}
	p, ok := ctx.Value(principalContextKey{}).(*AuthPrincipal)
	if !ok || p == nil {
		return nil, false
	}
	return p, true
}

// Sentinel authentication and authorization errors.
var (
	ErrMissingToken      = errors.New("auth: missing bearer token")
	ErrInvalidToken      = errors.New("auth: invalid token")
	ErrTokenExpired      = errors.New("auth: token expired")
	ErrTokenNotYetValid  = errors.New("auth: token not yet valid")
	ErrInvalidIssuer     = errors.New("auth: invalid issuer")
	ErrInvalidAudience   = errors.New("auth: invalid audience")
	ErrInvalidSignature  = errors.New("auth: invalid signature")
	ErrKeyNotFound       = errors.New("auth: signing key not found")
	ErrRevoked           = errors.New("auth: token revoked")
	ErrInsufficientTier  = errors.New("auth: insufficient app tier")
	ErrInsufficientScope = errors.New("auth: insufficient scope")
)
