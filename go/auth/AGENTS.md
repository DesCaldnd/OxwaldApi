# `go/auth` — JWT/JWKS Verification, Tier Enforcement & Revocation Middleware

## 1. Purpose
`github.com/DesCaldnd/OxwaldApi/go/auth` validates OxwaldId JWT access tokens in Go backends over gRPC and `net/http`. It fetches and caches JWKS keys in memory, enforces `ECOSYSTEM` vs `EXTERNAL` app tiers and OAuth scopes, and subscribes to real-time device/session/user revocations so revoked tokens are rejected within < 2 seconds.

## 2. Public API

Package: `auth` (`import "github.com/DesCaldnd/OxwaldApi/go/auth"`)

- **Enums & Principal**
  - `type AppTier string`: `TierEcosystem = "ECOSYSTEM"`, `TierExternal = "EXTERNAL"`, `ParseAppTier(string) AppTier`
  - `type Role string`: `RoleOwner`, `RoleAdmin`, `RoleMember`, `RoleGuest`, `ParseRole(string) Role`
  - `type AuthPrincipal struct { UserID, DeviceID, SessionID, AppID string; AppTier AppTier; Email, FamilyID string; Teams map[string]Role; Scopes []string }`
  - `(*AuthPrincipal).HasScope(scope string) bool`, `IsEcosystem() bool`, `TeamRole(teamID string) (Role, bool)`
  - `WithPrincipal(ctx context.Context, principal *AuthPrincipal) context.Context`
  - `FromContext(ctx context.Context) (*AuthPrincipal, bool)`
- **JWKS & Verifier**
  - `type KeyProvider interface { GetKey(ctx context.Context, kid string) (crypto.PublicKey, error) }`
  - `NewJWKSProvider(jwksURL string, opts ...JWKSOption) *JWKSProvider` (default URL: `https://oxwald.ru/pass/.well-known/jwks.json`)
  - `(*JWKSProvider).Start(ctx context.Context) error`, `Refresh(ctx context.Context) error`, `GetKey(ctx context.Context, kid string) (crypto.PublicKey, error)`, `Close()`
  - `NewVerifier(keys KeyProvider, opts ...VerifierOption) *Verifier`
  - `(*Verifier).Verify(ctx context.Context, rawToken string) (*AuthPrincipal, error)`
- **Revocation Cache & Stream**
  - `NewRevocationCache(opts ...RevocationOption) *RevocationCache`
  - `(*RevocationCache).RevokeDevice(id string)`, `RevokeSession(id string)`, `RevokeUser(id string)`, `ApplyEvent(*idv1.RevocationEvent)`, `IsRevoked(userID, deviceID, sessionID string) bool`, `Cleanup()`
  - `(*RevocationCache).WatchRevocations(ctx context.Context, client idv1.AuthServiceClient, opts ...WatchOption) error`
- **gRPC Interceptors & HTTP Middleware**
  - `UnaryServerInterceptor(v *Verifier, opts ...Option) grpc.UnaryServerInterceptor`
  - `StreamServerInterceptor(v *Verifier, opts ...Option) grpc.StreamServerInterceptor`
  - `HTTPMiddleware(v *Verifier, opts ...Option) func(http.Handler) http.Handler`
  - Options: `RequireTier(AppTier)`, `RequireScope(string)`, `AllowAnonymous()`, `SkipMethods(methods ...string)`
- **Sentinel Errors**: `ErrMissingToken`, `ErrInvalidToken`, `ErrTokenExpired`, `ErrTokenNotYetValid`, `ErrInvalidIssuer`, `ErrInvalidAudience`, `ErrInvalidSignature`, `ErrKeyNotFound`, `ErrRevoked`, `ErrInsufficientTier`, `ErrInsufficientScope`

## 3. Minimal Integration Example

```go
jwks := auth.NewJWKSProvider(auth.DefaultJWKSURL)
if err := jwks.Start(ctx); err != nil {
    log.Printf("initial jwks fetch failed, will retry in background: %v", err)
}
defer jwks.Close()

revocations := auth.NewRevocationCache()
go func() {
    _ = revocations.WatchRevocations(ctx, idv1.NewAuthServiceClient(idConn),
        auth.WithWatchAppID("oxwald.example"))
}()

verifier := auth.NewVerifier(jwks, auth.WithRevocationCache(revocations))

grpcSrv := grpc.NewServer(
    grpc.ChainUnaryInterceptor(auth.UnaryServerInterceptor(
        verifier,
        auth.RequireTier(auth.TierEcosystem),
        auth.RequireScope("example:write"),
        auth.SkipMethods("/grpc.health.v1.Health/Check"),
    )),
    grpc.ChainStreamInterceptor(auth.StreamServerInterceptor(
        verifier,
        auth.RequireTier(auth.TierEcosystem),
    )),
)

// Inside any gRPC or HTTP handler:
principal, ok := auth.FromContext(ctx)
```

## 4. Invariants & Constraints
- **Thread-safety**: `JWKSProvider`, `RevocationCache`, `Verifier`, and all interceptors/middleware are safe for concurrent use across goroutines.
- **Resilience**: On remote JWKS outage (network error or non-200 HTTP status), `JWKSProvider` retains the last known good keyset and continues verifying tokens. Unknown `kid` misses trigger a rate-limited refresh (`DefaultMinRefreshCooldown = 10s`) to handle key rotation without stampeding the endpoint.
- **Cryptography**: Pure Go stdlib only (`EdDSA`/Ed25519, `RS256`, `ES256`). Tokens with `alg: "none"`, unsupported algorithms, or algorithm/key-type mismatches are rejected.
- **Error mapping**: Missing/invalid/expired/revoked tokens return gRPC `codes.Unauthenticated` / HTTP `401` JSON; tier or scope failures return gRPC `codes.PermissionDenied` / HTTP `403` JSON.
- **Revocations**: `WatchRevocations` reconnects automatically with exponential backoff and updates the in-memory TTL blacklist immediately upon receiving events.

## 5. Extension & Configuration Points
- **JWKS options**: `WithHTTPClient`, `WithRefreshInterval`, `WithMinRefreshCooldown`, `WithClock`.
- **Verifier options**: `WithIssuer` (pass `""` to disable), `WithAudience`, `WithClockSkew`, `WithRevocationCache`, `WithVerifierClock`.
- **Revocation options**: `WithRevocationTTL`, `WithRevocationClock`, `WithOnRevocation` (hook for `REVOCATION_KIND_GROUP_MEMBERSHIP` cache invalidation).
- **Watch options**: `WithWatchAppID`, `WithWatchBackoff`, `WithWatchCleanupInterval`.
- **Custom key source**: Implement `KeyProvider` to inject static or custom keys into `NewVerifier`.

## 6. Verification & Testing
Run unit tests with race detector and coverage:

```bash
cd go && go test -race -cover ./auth/... ./testing/...
```

For unit-testing downstream Go services without running `OxwaldId`, import `github.com/DesCaldnd/OxwaldApi/go/testing` (`package oxwaldtesting`):
- `oxwaldtesting.NewFakeJWKS()` — ephemeral `httptest.Server` + `SignToken(principal, ttl)` + `RotateKey()`.
- `oxwaldtesting.FakeAuthContext(ctx, oxwaldtesting.NewTestPrincipal(...))` — injects an `AuthPrincipal` directly into handler contexts.
- `oxwaldtesting.NewFakeRevocationStream()` — in-memory `idv1.AuthServiceClient` stream double for testing revocation handling.
