# `go/groups` — Family & Team Membership Cache

## 1. Purpose
Thread-safe in-memory TTL cache wrapping `oxwald.id.v1.GroupsServiceClient` for Go backends. Use this package to check a caller's Family membership or Team role without hitting the identity service on every request, while supporting immediate cache invalidation on revocation events.

## 2. Public API
Import path: `github.com/DesCaldnd/OxwaldApi/go/groups`

- **Constants & Errors:**
  - `DefaultTTL = 60 * time.Second`
  - `ErrNilClient`
- **Constructors:**
  - `NewClient(grpcClient idv1.GroupsServiceClient, opts ...Option) *Client`
  - `NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client`
- **Methods on `*Client`:**
  - `GetMyGroups(ctx context.Context, token string) (*idv1.GetMyGroupsResponse, error)`
  - `IsInFamily(ctx context.Context, token, familyID string) (bool, error)`
  - `TeamRole(ctx context.Context, token, teamID string) (idv1.GroupRole, bool, error)`
  - `Invalidate(userKey string)`
  - `InvalidateAll()`
- **Metadata Helper:**
  - `WithBearerToken(ctx context.Context, token string) context.Context`
- **Options:**
  - `WithTTL(ttl time.Duration) Option`
  - `WithClock(now func() time.Time) Option`
  - `WithKeyFunc(fn func(token string) string) Option`
  - `WithUserIDFunc(fn func(token string) string) Option`

## 3. Minimal Integration Example
```go
package main

import (
	"context"
	"time"

	"github.com/DesCaldnd/OxwaldApi/go/groups"
	"google.golang.org/grpc"
)

func checkAccess(ctx context.Context, conn *grpc.ClientConn, bearerToken, familyID, teamID string) error {
	gc := groups.NewClientFromConn(conn, groups.WithTTL(60*time.Second))

	inFamily, err := gc.IsInFamily(ctx, bearerToken, familyID)
	if err != nil {
		return err
	}
	role, isMember, err := gc.TeamRole(ctx, bearerToken, teamID)
	if err != nil {
		return err
	}
	_, _, _ = inFamily, role, isMember
	return nil
}
```

## 4. Invariants and Constraints
- **Thread-safety:** All methods on `*Client` are safe for concurrent use across goroutines.
- **Immutability of cached entries:** `GetMyGroups` clones protobuf responses on both store and read so caller mutations cannot corrupt the cache.
- **Cache key derivation:** By default, JWT tokens are keyed by their `sub` claim (decoded without signature verification because the upstream RPC validates the token); opaque non-JWT tokens are keyed by the raw token string. Call `Invalidate(userID)` when handling revocation events.
- **No external dependencies:** Uses only Go stdlib, `google.golang.org/grpc`, `google.golang.org/protobuf`, and `go/gen/oxwald/id/v1`.

## 5. Extension Points and Configuration
- **Custom TTL / disable caching:** Pass `WithTTL(d)`; a non-positive duration bypasses the cache on every call.
- **Custom cache key / user ID extraction:** Pass `WithKeyFunc` or `WithUserIDFunc` when using opaque tokens or custom claim layouts.
- **Deterministic testing:** Inject a fake `idv1.GroupsServiceClient` into `NewClient` and a controllable clock via `WithClock`.

## 6. Verification and Tests
Run race-enabled unit tests with coverage from `go/`:

```bash
go test -race -cover ./groups/...
```
