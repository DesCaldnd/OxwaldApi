package p2p

import (
	"context"
	"crypto/ed25519"
	"errors"
	"strings"
	"time"

	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
)

const (
	// DefaultHeartbeatInterval is used by StartHeartbeat when a non-positive interval is supplied.
	DefaultHeartbeatInterval = 30 * time.Second
	// DefaultInitialBackoff is the initial reconnect delay for WatchGroupPeers.
	DefaultInitialBackoff = 500 * time.Millisecond
	// DefaultMaxBackoff is the maximum reconnect delay for WatchGroupPeers.
	DefaultMaxBackoff = 30 * time.Second
)

var (
	// ErrNilClient is returned when a Client is constructed without a DevicesServiceClient.
	ErrNilClient = errors.New("p2p: gRPC devices client is nil")
	// ErrNilHandler is returned when WatchGroupPeers is called with a nil handler.
	ErrNilHandler = errors.New("p2p: peer event handler is nil")
	// ErrNilBundle is returned by VerifyKeyBundle when bundle is nil.
	ErrNilBundle = errors.New("p2p: key bundle is nil")
	// ErrInvalidPublicKey is returned by VerifyKeyBundle when serverPubKey is not 32 bytes.
	ErrInvalidPublicKey = errors.New("p2p: invalid Ed25519 public key length")
	// ErrInvalidSignature is returned by VerifyKeyBundle when the Ed25519 signature check fails.
	ErrInvalidSignature = errors.New("p2p: invalid Ed25519 bundle signature")
	// ErrBundleExpired is returned by VerifyKeyBundle when the bundle's expires_at is in the past.
	ErrBundleExpired = errors.New("p2p: key bundle has expired")
)

// TokenFunc returns a bearer token attached to outgoing gRPC metadata.
type TokenFunc func(ctx context.Context) (string, error)

// EndpointsFunc dynamically returns current device capabilities and LAN endpoints for heartbeats.
type EndpointsFunc func(ctx context.Context) (capabilities []string, lanEndpoints []string)

// PeerEventHandler processes peer presence events emitted by WatchGroupPeers.
// Returning a non-nil error stops the watch loop and returns that error to the caller.
type PeerEventHandler func(event *idv1.PeerEvent) error

// Option configures a p2p Client.
type Option func(*Client)

// WithTokenFunc configures the bearer token provider for all RPCs.
func WithTokenFunc(fn TokenFunc) Option {
	return func(c *Client) {
		c.tokenFunc = fn
	}
}

// WithAppID sets the default app_id filter used by WatchGroupPeers.
func WithAppID(appID string) Option {
	return func(c *Client) {
		c.appID = appID
	}
}

// WithInitialBackoff sets the initial reconnect backoff for WatchGroupPeers.
func WithInitialBackoff(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.initialBackoff = d
		}
	}
}

// WithMaxBackoff sets the maximum reconnect backoff for WatchGroupPeers.
func WithMaxBackoff(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.maxBackoff = d
		}
	}
}

// WithOnError registers an optional callback invoked on background heartbeat or stream reconnect errors.
func WithOnError(fn func(error)) Option {
	return func(c *Client) {
		c.onError = fn
	}
}

// Client wraps idv1.DevicesServiceClient with token propagation, background heartbeats,
// key bundle verification, and auto-reconnecting peer discovery.
type Client struct {
	grpcClient     idv1.DevicesServiceClient
	tokenFunc      TokenFunc
	appID          string
	initialBackoff time.Duration
	maxBackoff     time.Duration
	onError        func(error)
}

// NewClient constructs a p2p Client wrapping grpcClient.
func NewClient(grpcClient idv1.DevicesServiceClient, opts ...Option) *Client {
	c := &Client{
		grpcClient:     grpcClient,
		initialBackoff: DefaultInitialBackoff,
		maxBackoff:     DefaultMaxBackoff,
	}
	for _, opt := range opts {
		if opt != nil {
			opt(c)
		}
	}
	if c.maxBackoff < c.initialBackoff {
		c.maxBackoff = c.initialBackoff
	}
	return c
}

// NewClientFromConn constructs a p2p Client from a gRPC connection.
func NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client {
	return NewClient(idv1.NewDevicesServiceClient(cc), opts...)
}

// RegisterDevice registers the current device or server worker in the Oxwald device registry.
func (c *Client) RegisterDevice(ctx context.Context, req *idv1.RegisterDeviceRequest) (*idv1.Device, error) {
	if c.grpcClient == nil {
		return nil, ErrNilClient
	}
	if req == nil {
		req = &idv1.RegisterDeviceRequest{}
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.grpcClient.RegisterDevice(callCtx, req)
	if err != nil {
		return nil, err
	}
	return resp.GetDevice(), nil
}

// StartHeartbeat starts a background goroutine that sends UpdateDeviceHeartbeat immediately
// and then every interval until ctx is canceled. The returned channel is closed when the loop exits.
func (c *Client) StartHeartbeat(ctx context.Context, deviceID string, interval time.Duration, endpointsFn EndpointsFunc) <-chan struct{} {
	done := make(chan struct{})
	if interval <= 0 {
		interval = DefaultHeartbeatInterval
	}

	go func() {
		defer close(done)

		sendBeat := func() {
			if ctx.Err() != nil {
				return
			}
			if c.grpcClient == nil {
				c.reportError(ErrNilClient)
				return
			}
			var caps, endpoints []string
			if endpointsFn != nil {
				caps, endpoints = endpointsFn(ctx)
			}
			callCtx, err := c.withAuth(ctx)
			if err != nil {
				c.reportError(err)
				return
			}
			_, err = c.grpcClient.UpdateDeviceHeartbeat(callCtx, &idv1.UpdateDeviceHeartbeatRequest{
				DeviceId:     deviceID,
				Capabilities: caps,
				LanEndpoints: endpoints,
			})
			if err != nil && ctx.Err() == nil {
				c.reportError(err)
			}
		}

		sendBeat()

		ticker := time.NewTicker(interval)
		defer ticker.Stop()

		for {
			select {
			case <-ctx.Done():
				return
			case <-ticker.C:
				sendBeat()
			}
		}
	}()

	return done
}

// ListGroupDeviceKeys fetches the server-signed public key bundle for a user (when groupID is empty),
// Family, or Team.
func (c *Client) ListGroupDeviceKeys(ctx context.Context, groupType idv1.GroupType, groupID string) (*idv1.GroupDeviceKeysBundle, error) {
	if c.grpcClient == nil {
		return nil, ErrNilClient
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.grpcClient.ListGroupDeviceKeys(callCtx, &idv1.ListGroupDeviceKeysRequest{
		GroupType: groupType,
		GroupId:   groupID,
	})
	if err != nil {
		return nil, err
	}
	return resp.GetBundle(), nil
}

// VerifyKeyBundle verifies the server's Ed25519 signature over bundle.Payload and checks expiration
// against the current time.
func VerifyKeyBundle(bundle *idv1.GroupDeviceKeysBundle, serverPubKey ed25519.PublicKey) error {
	return VerifyKeyBundleAt(bundle, serverPubKey, time.Now())
}

// VerifyKeyBundleAt verifies the server's Ed25519 signature over bundle.Payload and checks expiration
// against now.
func VerifyKeyBundleAt(bundle *idv1.GroupDeviceKeysBundle, serverPubKey ed25519.PublicKey, now time.Time) error {
	if bundle == nil {
		return ErrNilBundle
	}
	if len(serverPubKey) != ed25519.PublicKeySize {
		return ErrInvalidPublicKey
	}
	payload := bundle.GetPayload()
	sig := bundle.GetServerSignatureEd25519()
	if len(payload) == 0 || len(sig) != ed25519.SignatureSize {
		return ErrInvalidSignature
	}
	if !ed25519.Verify(serverPubKey, payload, sig) {
		return ErrInvalidSignature
	}
	if exp := bundle.GetExpiresAt(); exp != nil && now.After(exp.AsTime()) {
		return ErrBundleExpired
	}
	return nil
}

// PublishP2PEndpoint publishes a device's reachable P2P addresses and metadata.
func (c *Client) PublishP2PEndpoint(ctx context.Context, req *idv1.PublishP2PEndpointRequest) (*idv1.PeerEndpoint, error) {
	if c.grpcClient == nil {
		return nil, ErrNilClient
	}
	if req == nil {
		req = &idv1.PublishP2PEndpointRequest{}
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.grpcClient.PublishP2PEndpoint(callCtx, req)
	if err != nil {
		return nil, err
	}
	return resp.GetEndpoint(), nil
}

// WatchGroupPeers subscribes to P2P peer presence updates for the given group and invokes handler
// for each event. On stream errors or disconnects, it automatically reconnects with exponential
// backoff until ctx is canceled or handler returns a non-nil error.
func (c *Client) WatchGroupPeers(ctx context.Context, groupType idv1.GroupType, groupID string, handler PeerEventHandler) error {
	return c.WatchGroupPeersForApp(ctx, groupType, groupID, c.appID, handler)
}

// WatchGroupPeersForApp behaves like WatchGroupPeers with an explicit app_id filter.
func (c *Client) WatchGroupPeersForApp(ctx context.Context, groupType idv1.GroupType, groupID, appID string, handler PeerEventHandler) error {
	if c.grpcClient == nil {
		return ErrNilClient
	}
	if handler == nil {
		return ErrNilHandler
	}

	backoff := c.initialBackoff
	for {
		if err := ctx.Err(); err != nil {
			return err
		}

		callCtx, err := c.withAuth(ctx)
		if err != nil {
			c.reportError(err)
			if !sleepWithContext(ctx, backoff) {
				return ctx.Err()
			}
			backoff = nextBackoff(backoff, c.maxBackoff)
			continue
		}

		stream, err := c.grpcClient.WatchGroupPeers(callCtx, &idv1.WatchGroupPeersRequest{
			GroupType: groupType,
			GroupId:   groupID,
			AppId:     appID,
		})
		if err != nil {
			if ctx.Err() != nil {
				return ctx.Err()
			}
			c.reportError(err)
			if !sleepWithContext(ctx, backoff) {
				return ctx.Err()
			}
			backoff = nextBackoff(backoff, c.maxBackoff)
			continue
		}

		for {
			resp, recvErr := stream.Recv()
			if recvErr != nil {
				if ctx.Err() != nil {
					return ctx.Err()
				}
				c.reportError(recvErr)
				break
			}
			backoff = c.initialBackoff
			if ev := resp.GetEvent(); ev != nil {
				if hErr := handler(ev); hErr != nil {
					return hErr
				}
			}
		}

		if !sleepWithContext(ctx, backoff) {
			return ctx.Err()
		}
		backoff = nextBackoff(backoff, c.maxBackoff)
	}
}

func (c *Client) withAuth(ctx context.Context) (context.Context, error) {
	if c.tokenFunc == nil {
		return ctx, nil
	}
	tok, err := c.tokenFunc(ctx)
	if err != nil {
		return nil, err
	}
	tok = strings.TrimSpace(tok)
	if len(tok) > 7 && strings.EqualFold(tok[:7], "Bearer ") {
		tok = strings.TrimSpace(tok[7:])
	}
	if tok == "" {
		return ctx, nil
	}
	return metadata.AppendToOutgoingContext(ctx, "authorization", "Bearer "+tok), nil
}

func (c *Client) reportError(err error) {
	if c.onError != nil && err != nil {
		c.onError(err)
	}
}

func nextBackoff(cur, max time.Duration) time.Duration {
	next := cur * 2
	if next > max {
		return max
	}
	return next
}

func sleepWithContext(ctx context.Context, d time.Duration) bool {
	timer := time.NewTimer(d)
	defer timer.Stop()
	select {
	case <-ctx.Done():
		return false
	case <-timer.C:
		return true
	}
}
