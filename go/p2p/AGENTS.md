# `go/p2p` — Device Registry, Key Directory & P2P Discovery

## 1. Purpose
Thin Go SDK wrapper around `oxwald.id.v1.DevicesServiceClient` for registering devices/workers, sending periodic heartbeats, fetching and verifying server-signed Ed25519/X25519 key bundles, publishing P2P endpoints, and watching group peers with automatic stream reconnection.

## 2. Public API
Import path: `github.com/DesCaldnd/OxwaldApi/go/p2p`

- **Constants & Errors:**
  - `DefaultHeartbeatInterval = 30 * time.Second`, `DefaultInitialBackoff = 500 * time.Millisecond`, `DefaultMaxBackoff = 30 * time.Second`
  - `ErrNilClient`, `ErrNilHandler`, `ErrNilBundle`, `ErrInvalidPublicKey`, `ErrInvalidSignature`, `ErrBundleExpired`
- **Types:**
  - `type TokenFunc func(ctx context.Context) (string, error)`
  - `type EndpointsFunc func(ctx context.Context) (capabilities []string, lanEndpoints []string)`
  - `type PeerEventHandler func(event *idv1.PeerEvent) error`
- **Constructors:**
  - `NewClient(grpcClient idv1.DevicesServiceClient, opts ...Option) *Client`
  - `NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client`
- **Methods on `*Client`:**
  - `RegisterDevice(ctx context.Context, req *idv1.RegisterDeviceRequest) (*idv1.Device, error)`
  - `StartHeartbeat(ctx context.Context, deviceID string, interval time.Duration, endpointsFn EndpointsFunc) <-chan struct{}`
  - `ListGroupDeviceKeys(ctx context.Context, groupType idv1.GroupType, groupID string) (*idv1.GroupDeviceKeysBundle, error)`
  - `PublishP2PEndpoint(ctx context.Context, req *idv1.PublishP2PEndpointRequest) (*idv1.PeerEndpoint, error)`
  - `WatchGroupPeers(ctx context.Context, groupType idv1.GroupType, groupID string, handler PeerEventHandler) error`
  - `WatchGroupPeersForApp(ctx context.Context, groupType idv1.GroupType, groupID, appID string, handler PeerEventHandler) error`
- **Verification Helpers:**
  - `VerifyKeyBundle(bundle *idv1.GroupDeviceKeysBundle, serverPubKey ed25519.PublicKey) error`
  - `VerifyKeyBundleAt(bundle *idv1.GroupDeviceKeysBundle, serverPubKey ed25519.PublicKey, now time.Time) error`
- **Options:**
  - `WithTokenFunc(TokenFunc)`, `WithAppID(string)`, `WithInitialBackoff(time.Duration)`, `WithMaxBackoff(time.Duration)`, `WithOnError(func(error))`

## 3. Minimal Integration Example
```go
package main

import (
	"context"
	"crypto/ed25519"
	"time"

	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"github.com/DesCaldnd/OxwaldApi/go/p2p"
	"google.golang.org/grpc"
)

func runPeerClient(ctx context.Context, conn *grpc.ClientConn, token string, serverPub ed25519.PublicKey) error {
	pc := p2p.NewClientFromConn(conn,
		p2p.WithTokenFunc(func(context.Context) (string, error) { return token, nil }),
		p2p.WithAppID("oxwald.audio"),
	)
	_ = pc.StartHeartbeat(ctx, "dev-1", 30*time.Second, func(context.Context) ([]string, []string) {
		return []string{"audio:sink"}, []string{"192.168.1.20:9000"}
	})

	bundle, err := pc.ListGroupDeviceKeys(ctx, idv1.GroupType_GROUP_TYPE_FAMILY, "fam-1")
	if err != nil {
		return err
	}
	if err := p2p.VerifyKeyBundle(bundle, serverPub); err != nil {
		return err
	}
	return pc.WatchGroupPeers(ctx, idv1.GroupType_GROUP_TYPE_FAMILY, "fam-1", func(ev *idv1.PeerEvent) error {
		_ = ev
		return nil
	})
}
```

## 4. Invariants and Constraints
- **ECOSYSTEM tier only:** Device registry and P2P discovery RPCs require an `ECOSYSTEM` tier token; `EXTERNAL` apps are rejected by the server.
- **Signature verification:** Always verify `GroupDeviceKeysBundle` via `VerifyKeyBundle` before trusting peer Ed25519/X25519 keys for E2E encryption.
- **Auto-reconnect semantics:** `WatchGroupPeers` reconnects with exponential backoff on stream disconnects and exits only when `ctx` is canceled or `handler` returns a non-nil error.
- **Clean shutdown:** Cancel the `ctx` passed to `StartHeartbeat` and wait on the returned `<-chan struct{}` during graceful shutdown.

## 5. Extension Points and Configuration
- **Dynamic tokens:** Pass `WithTokenFunc` to supply rotating service or user JWTs on every unary and reconnected streaming call.
- **Error telemetry:** Pass `WithOnError` to log background heartbeat or stream reconnect failures without interrupting the loops.
- **Backoff tuning:** Configure `WithInitialBackoff` and `WithMaxBackoff` to control reconnect cadence.

## 6. Verification and Tests
Run race-enabled unit tests with coverage from `go/`:

```bash
go test -race -cover ./p2p/...
```
