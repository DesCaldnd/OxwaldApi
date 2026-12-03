package p2p

import (
	"context"
	"crypto/ed25519"
	"crypto/rand"
	"errors"
	"io"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
	"google.golang.org/protobuf/types/known/timestamppb"
)

type fakePeerStream struct {
	grpc.ClientStream
	mu     sync.Mutex
	events []*idv1.WatchGroupPeersResponse
	err    error
}

func (s *fakePeerStream) Recv() (*idv1.WatchGroupPeersResponse, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if len(s.events) > 0 {
		ev := s.events[0]
		s.events = s.events[1:]
		return ev, nil
	}
	if s.err != nil {
		return nil, s.err
	}
	return nil, io.EOF
}

type fakeDevicesClient struct {
	idv1.DevicesServiceClient
	mu             sync.Mutex
	lastAuth       string
	heartbeats     []*idv1.UpdateDeviceHeartbeatRequest
	bundle         *idv1.GroupDeviceKeysBundle
	watchStreams   []*fakePeerStream
	watchOpenCount atomic.Int32
	watchFailFirst int32
}

func (f *fakeDevicesClient) captureAuth(ctx context.Context) {
	if md, ok := metadata.FromOutgoingContext(ctx); ok {
		if vals := md.Get("authorization"); len(vals) > 0 {
			f.mu.Lock()
			f.lastAuth = vals[0]
			f.mu.Unlock()
		}
	}
}

func (f *fakeDevicesClient) RegisterDevice(ctx context.Context, req *idv1.RegisterDeviceRequest, _ ...grpc.CallOption) (*idv1.RegisterDeviceResponse, error) {
	f.captureAuth(ctx)
	return &idv1.RegisterDeviceResponse{
		Device: &idv1.Device{
			DeviceId: "dev-123",
			Name:     req.GetName(),
			Platform: req.GetPlatform(),
		},
	}, nil
}

func (f *fakeDevicesClient) UpdateDeviceHeartbeat(ctx context.Context, req *idv1.UpdateDeviceHeartbeatRequest, _ ...grpc.CallOption) (*idv1.UpdateDeviceHeartbeatResponse, error) {
	f.captureAuth(ctx)
	f.mu.Lock()
	f.heartbeats = append(f.heartbeats, req)
	f.mu.Unlock()
	return &idv1.UpdateDeviceHeartbeatResponse{LastSeenAt: timestamppb.Now()}, nil
}

func (f *fakeDevicesClient) ListGroupDeviceKeys(ctx context.Context, _ *idv1.ListGroupDeviceKeysRequest, _ ...grpc.CallOption) (*idv1.ListGroupDeviceKeysResponse, error) {
	f.captureAuth(ctx)
	return &idv1.ListGroupDeviceKeysResponse{Bundle: f.bundle}, nil
}

func (f *fakeDevicesClient) PublishP2PEndpoint(ctx context.Context, req *idv1.PublishP2PEndpointRequest, _ ...grpc.CallOption) (*idv1.PublishP2PEndpointResponse, error) {
	f.captureAuth(ctx)
	return &idv1.PublishP2PEndpointResponse{
		Endpoint: &idv1.PeerEndpoint{
			DeviceId:  req.GetDeviceId(),
			AppId:     req.GetAppId(),
			Addresses: req.GetAddresses(),
		},
	}, nil
}

func (f *fakeDevicesClient) WatchGroupPeers(ctx context.Context, _ *idv1.WatchGroupPeersRequest, _ ...grpc.CallOption) (grpc.ServerStreamingClient[idv1.WatchGroupPeersResponse], error) {
	f.captureAuth(ctx)
	attempt := f.watchOpenCount.Add(1)
	if attempt <= f.watchFailFirst {
		return nil, errors.New("temporary connect failure")
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.watchStreams) == 0 {
		return &fakePeerStream{err: io.EOF}, nil
	}
	st := f.watchStreams[0]
	f.watchStreams = f.watchStreams[1:]
	return st, nil
}

func TestRegisterListAndPublish(t *testing.T) {
	pub, priv, err := ed25519.GenerateKey(rand.Reader)
	if err != nil {
		t.Fatalf("GenerateKey failed: %v", err)
	}
	payload := []byte(`{"group_id":"fam-1","devices":["dev-123"]}`)
	sig := ed25519.Sign(priv, payload)

	fake := &fakeDevicesClient{
		bundle: &idv1.GroupDeviceKeysBundle{
			GroupType:             idv1.GroupType_GROUP_TYPE_FAMILY,
			GroupId:               "fam-1",
			Payload:               payload,
			ServerSignatureEd25519: sig,
			ExpiresAt:             timestamppb.New(time.Now().Add(time.Hour)),
		},
	}

	c := NewClient(fake, WithTokenFunc(func(context.Context) (string, error) {
		return "p2p-token", nil
	}))

	dev, err := c.RegisterDevice(context.Background(), &idv1.RegisterDeviceRequest{
		Name:     "worker-1",
		Platform: idv1.DevicePlatform_DEVICE_PLATFORM_SERVER_WORKER,
	})
	if err != nil || dev.GetDeviceId() != "dev-123" {
		t.Fatalf("RegisterDevice unexpected result: dev=%v err=%v", dev, err)
	}
	if fake.lastAuth != "Bearer p2p-token" {
		t.Fatalf("expected bearer token propagation, got %q", fake.lastAuth)
	}

	bundle, err := c.ListGroupDeviceKeys(context.Background(), idv1.GroupType_GROUP_TYPE_FAMILY, "fam-1")
	if err != nil {
		t.Fatalf("ListGroupDeviceKeys failed: %v", err)
	}
	if err := VerifyKeyBundle(bundle, pub); err != nil {
		t.Fatalf("VerifyKeyBundle failed for valid bundle: %v", err)
	}

	ep, err := c.PublishP2PEndpoint(context.Background(), &idv1.PublishP2PEndpointRequest{
		DeviceId:  "dev-123",
		AppId:     "oxwald.torrent",
		Addresses: []string{"192.168.1.10:51413"},
	})
	if err != nil || ep.GetDeviceId() != "dev-123" || len(ep.GetAddresses()) != 1 {
		t.Fatalf("PublishP2PEndpoint unexpected result: ep=%v err=%v", ep, err)
	}
}

func TestVerifyKeyBundleErrors(t *testing.T) {
	pub, priv, _ := ed25519.GenerateKey(rand.Reader)
	otherPub, _, _ := ed25519.GenerateKey(rand.Reader)

	payload := []byte("signed-payload")
	sig := ed25519.Sign(priv, payload)

	if err := VerifyKeyBundle(nil, pub); !errors.Is(err, ErrNilBundle) {
		t.Fatalf("expected ErrNilBundle, got %v", err)
	}
	if err := VerifyKeyBundle(&idv1.GroupDeviceKeysBundle{Payload: payload, ServerSignatureEd25519: sig}, []byte("short")); !errors.Is(err, ErrInvalidPublicKey) {
		t.Fatalf("expected ErrInvalidPublicKey, got %v", err)
	}
	if err := VerifyKeyBundle(&idv1.GroupDeviceKeysBundle{Payload: payload, ServerSignatureEd25519: sig}, otherPub); !errors.Is(err, ErrInvalidSignature) {
		t.Fatalf("expected ErrInvalidSignature for wrong key, got %v", err)
	}
	expiredBundle := &idv1.GroupDeviceKeysBundle{
		Payload:               payload,
		ServerSignatureEd25519: sig,
		ExpiresAt:             timestamppb.New(time.Now().Add(-time.Minute)),
	}
	if err := VerifyKeyBundle(expiredBundle, pub); !errors.Is(err, ErrBundleExpired) {
		t.Fatalf("expected ErrBundleExpired, got %v", err)
	}
}

func TestStartHeartbeatLoop(t *testing.T) {
	fake := &fakeDevicesClient{}
	c := NewClient(fake, WithTokenFunc(func(context.Context) (string, error) {
		return "hb-token", nil
	}))

	ctx, cancel := context.WithCancel(context.Background())
	done := c.StartHeartbeat(ctx, "dev-1", 15*time.Millisecond, func(context.Context) ([]string, []string) {
		return []string{"storage:raid"}, []string{"10.0.0.5:8080"}
	})

	deadline := time.Now().Add(time.Second)
	for time.Now().Before(deadline) {
		fake.mu.Lock()
		n := len(fake.heartbeats)
		fake.mu.Unlock()
		if n >= 3 {
			break
		}
		time.Sleep(5 * time.Millisecond)
	}

	cancel()
	select {
	case <-done:
	case <-time.After(time.Second):
		t.Fatal("heartbeat goroutine did not exit after cancel")
	}

	fake.mu.Lock()
	defer fake.mu.Unlock()
	if len(fake.heartbeats) < 3 {
		t.Fatalf("expected at least 3 heartbeats, got %d", len(fake.heartbeats))
	}
	if fake.heartbeats[0].GetDeviceId() != "dev-1" || len(fake.heartbeats[0].GetCapabilities()) != 1 {
		t.Fatalf("unexpected heartbeat payload: %+v", fake.heartbeats[0])
	}
}

func TestWatchGroupPeersReconnectAndStop(t *testing.T) {
	fake := &fakeDevicesClient{
		watchFailFirst: 1,
		watchStreams: []*fakePeerStream{
			{
				events: []*idv1.WatchGroupPeersResponse{
					{Event: &idv1.PeerEvent{Type: idv1.PeerEventType_PEER_EVENT_TYPE_ONLINE, Peer: &idv1.PeerEndpoint{DeviceId: "peer-1"}}},
				},
				err: errors.New("stream reset"),
			},
			{
				events: []*idv1.WatchGroupPeersResponse{
					{Event: &idv1.PeerEvent{Type: idv1.PeerEventType_PEER_EVENT_TYPE_UPDATED, Peer: &idv1.PeerEndpoint{DeviceId: "peer-2"}}},
				},
			},
		},
	}

	var errCallbacks atomic.Int32
	c := NewClient(fake,
		WithInitialBackoff(10*time.Millisecond),
		WithMaxBackoff(30*time.Millisecond),
		WithAppID("oxwald.audio"),
		WithOnError(func(error) { errCallbacks.Add(1) }),
	)

	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()

	var received []string
	stopErr := errors.New("stop after second peer")
	err := c.WatchGroupPeers(ctx, idv1.GroupType_GROUP_TYPE_FAMILY, "fam-1", func(ev *idv1.PeerEvent) error {
		received = append(received, ev.GetPeer().GetDeviceId())
		if len(received) == 2 {
			return stopErr
		}
		return nil
	})

	if !errors.Is(err, stopErr) {
		t.Fatalf("expected handler stopErr, got %v", err)
	}
	if len(received) != 2 || received[0] != "peer-1" || received[1] != "peer-2" {
		t.Fatalf("unexpected received peers: %v", received)
	}
	if fake.watchOpenCount.Load() != 3 {
		t.Fatalf("expected 3 stream open attempts (1 fail + 2 streams), got %d", fake.watchOpenCount.Load())
	}
	if errCallbacks.Load() < 2 {
		t.Fatalf("expected at least 2 error callbacks, got %d", errCallbacks.Load())
	}
}
