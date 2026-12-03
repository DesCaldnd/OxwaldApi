package notify

import (
	"context"
	"errors"
	"io"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	ecosystemv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/ecosystem/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
	"google.golang.org/protobuf/types/known/timestamppb"
)

type fakeNotifyStream struct {
	grpc.ClientStream
	mu    sync.Mutex
	items []*ecosystemv1.SubscribeNotificationsResponse
	err   error
}

func (s *fakeNotifyStream) Recv() (*ecosystemv1.SubscribeNotificationsResponse, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if len(s.items) > 0 {
		it := s.items[0]
		s.items = s.items[1:]
		return it, nil
	}
	if s.err != nil {
		return nil, s.err
	}
	return nil, io.EOF
}

type fakeNotifyService struct {
	mu           sync.Mutex
	lastAuth     string
	subReqs      []*ecosystemv1.SubscribeNotificationsRequest
	subStreams   []*fakeNotifyStream
	subOpenCount atomic.Int32
	subFailFirst int32
}

func (f *fakeNotifyService) captureAuth(ctx context.Context) {
	if md, ok := metadata.FromOutgoingContext(ctx); ok {
		if vals := md.Get("authorization"); len(vals) > 0 {
			f.mu.Lock()
			f.lastAuth = vals[0]
			f.mu.Unlock()
		}
	}
}

func (f *fakeNotifyService) PushNotification(ctx context.Context, req *ecosystemv1.PushNotificationRequest, _ ...grpc.CallOption) (*ecosystemv1.PushNotificationResponse, error) {
	f.captureAuth(ctx)
	return &ecosystemv1.PushNotificationResponse{
		Notification: &ecosystemv1.Notification{
			NotificationId: "notif-1",
			Title:          req.GetTitle(),
			Body:           req.GetBody(),
		},
	}, nil
}

func (f *fakeNotifyService) SubscribeNotifications(ctx context.Context, req *ecosystemv1.SubscribeNotificationsRequest, _ ...grpc.CallOption) (grpc.ServerStreamingClient[ecosystemv1.SubscribeNotificationsResponse], error) {
	f.captureAuth(ctx)
	f.mu.Lock()
	f.subReqs = append(f.subReqs, req)
	f.mu.Unlock()

	attempt := f.subOpenCount.Add(1)
	if attempt <= f.subFailFirst {
		return nil, errors.New("stream dial failed")
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.subStreams) == 0 {
		return &fakeNotifyStream{err: io.EOF}, nil
	}
	st := f.subStreams[0]
	f.subStreams = f.subStreams[1:]
	return st, nil
}

func (f *fakeNotifyService) MarkRead(ctx context.Context, req *ecosystemv1.MarkReadRequest, _ ...grpc.CallOption) (*ecosystemv1.MarkReadResponse, error) {
	f.captureAuth(ctx)
	return &ecosystemv1.MarkReadResponse{MarkedCount: uint32(len(req.GetNotificationIds()))}, nil
}

func (f *fakeNotifyService) ExecuteNotificationAction(ctx context.Context, req *ecosystemv1.ExecuteNotificationActionRequest, _ ...grpc.CallOption) (*ecosystemv1.ExecuteNotificationActionResponse, error) {
	f.captureAuth(ctx)
	return &ecosystemv1.ExecuteNotificationActionResponse{
		Dispatched:  true,
		TargetAppId: "oxwald.torrent",
		ActionId:    "torrent.add_task",
	}, nil
}

type fakeActivityService struct {
	mu       sync.Mutex
	lastAuth string
	cards    []*ecosystemv1.ActivityCard
}

func (f *fakeActivityService) captureAuth(ctx context.Context) {
	if md, ok := metadata.FromOutgoingContext(ctx); ok {
		if vals := md.Get("authorization"); len(vals) > 0 {
			f.mu.Lock()
			f.lastAuth = vals[0]
			f.mu.Unlock()
		}
	}
}

func (f *fakeActivityService) UpsertActivityCard(ctx context.Context, req *ecosystemv1.UpsertActivityCardRequest, _ ...grpc.CallOption) (*ecosystemv1.UpsertActivityCardResponse, error) {
	f.captureAuth(ctx)
	f.mu.Lock()
	f.cards = append(f.cards, req.GetCard())
	f.mu.Unlock()
	return &ecosystemv1.UpsertActivityCardResponse{Card: req.GetCard()}, nil
}

func (f *fakeActivityService) ClearActivityCard(ctx context.Context, _ *ecosystemv1.ClearActivityCardRequest, _ ...grpc.CallOption) (*ecosystemv1.ClearActivityCardResponse, error) {
	f.captureAuth(ctx)
	return &ecosystemv1.ClearActivityCardResponse{Cleared: true}, nil
}

func (f *fakeActivityService) ListActiveCards(ctx context.Context, _ *ecosystemv1.ListActiveCardsRequest, _ ...grpc.CallOption) (*ecosystemv1.ListActiveCardsResponse, error) {
	f.captureAuth(ctx)
	f.mu.Lock()
	defer f.mu.Unlock()
	return &ecosystemv1.ListActiveCardsResponse{Cards: f.cards}, nil
}

type fakeActionService struct {
	ecosystemv1.ActionServiceClient
	mu       sync.Mutex
	lastAuth string
}

func (f *fakeActionService) captureAuth(ctx context.Context) {
	if md, ok := metadata.FromOutgoingContext(ctx); ok {
		if vals := md.Get("authorization"); len(vals) > 0 {
			f.mu.Lock()
			f.lastAuth = vals[0]
			f.mu.Unlock()
		}
	}
}

func (f *fakeActionService) EmitEvent(ctx context.Context, _ *ecosystemv1.EmitEventRequest, _ ...grpc.CallOption) (*ecosystemv1.EmitEventResponse, error) {
	f.captureAuth(ctx)
	return &ecosystemv1.EmitEventResponse{EventId: "evt-1", MatchedRules: 2}, nil
}

func (f *fakeActionService) ResolveFileHandler(ctx context.Context, _ *ecosystemv1.ResolveFileHandlerRequest, _ ...grpc.CallOption) (*ecosystemv1.ResolveFileHandlerResponse, error) {
	f.captureAuth(ctx)
	return &ecosystemv1.ResolveFileHandlerResponse{
		Handlers: []*ecosystemv1.ResolvedFileHandler{
			{AppId: "oxwald.ibook", AppName: "OxwaldIBook", UriScheme: "oxwald-ibook://", Priority: 10},
		},
	}, nil
}

func TestUnaryMethodsAndTokenPropagation(t *testing.T) {
	nf := &fakeNotifyService{}
	af := &fakeActivityService{}
	acf := &fakeActionService{}

	c := NewClient(nf, af, acf, WithTokenFunc(func(context.Context) (string, error) {
		return "eco-token", nil
	}))

	n, err := c.PushNotification(context.Background(), &ecosystemv1.PushNotificationRequest{
		UserId: "u1",
		AppId:  "oxwald.food",
		Title:  "Expiring soon",
	})
	if err != nil || n.GetNotificationId() != "notif-1" {
		t.Fatalf("PushNotification failed: n=%v err=%v", n, err)
	}
	if nf.lastAuth != "Bearer eco-token" {
		t.Fatalf("expected bearer token on notify service, got %q", nf.lastAuth)
	}

	marked, err := c.MarkRead(context.Background(), "n1", "n2")
	if err != nil || marked != 2 {
		t.Fatalf("MarkRead failed: marked=%d err=%v", marked, err)
	}

	actResp, err := c.ExecuteNotificationAction(context.Background(), "n1", "btn-1")
	if err != nil || !actResp.GetDispatched() {
		t.Fatalf("ExecuteNotificationAction failed: resp=%v err=%v", actResp, err)
	}

	card, err := c.UpsertActivityCard(context.Background(), &ecosystemv1.ActivityCard{
		CardId:   "c1",
		AppId:    "oxwald.player",
		Title:    "Chapter 4",
		Progress: 0.42,
	})
	if err != nil || card.GetCardId() != "c1" {
		t.Fatalf("UpsertActivityCard failed: card=%v err=%v", card, err)
	}
	if af.lastAuth != "Bearer eco-token" {
		t.Fatalf("expected bearer token on activity service, got %q", af.lastAuth)
	}

	cards, err := c.ListActiveCards(context.Background(), "oxwald.player")
	if err != nil || len(cards) != 1 {
		t.Fatalf("ListActiveCards failed: cards=%v err=%v", cards, err)
	}

	cleared, err := c.ClearActivityCard(context.Background(), "oxwald.player", "c1")
	if err != nil || !cleared {
		t.Fatalf("ClearActivityCard failed: cleared=%v err=%v", cleared, err)
	}

	evResp, err := c.EmitEvent(context.Background(), &ecosystemv1.EmitEventRequest{
		AppId:       "oxwald.abook",
		EventType:   "abook.book_ready",
		PayloadJson: `{"path":"/books/a.m4b"}`,
	})
	if err != nil || evResp.GetMatchedRules() != 2 {
		t.Fatalf("EmitEvent failed: resp=%v err=%v", evResp, err)
	}
	if acf.lastAuth != "Bearer eco-token" {
		t.Fatalf("expected bearer token on action service, got %q", acf.lastAuth)
	}

	handlers, err := c.ResolveFileHandler(context.Background(), "novel.oxibook", "application/octet-stream")
	if err != nil || len(handlers) != 1 || handlers[0].GetAppId() != "oxwald.ibook" {
		t.Fatalf("ResolveFileHandler failed: handlers=%v err=%v", handlers, err)
	}
}

func TestSubscribeNotificationsReconnectAndResume(t *testing.T) {
	t1 := time.Date(2026, 2, 1, 10, 0, 0, 0, time.UTC)
	t2 := t1.Add(5 * time.Second)

	nf := &fakeNotifyService{
		subFailFirst: 1,
		subStreams: []*fakeNotifyStream{
			{
				items: []*ecosystemv1.SubscribeNotificationsResponse{
					{Notification: &ecosystemv1.Notification{NotificationId: "n1", CreatedAt: timestamppb.New(t1)}},
				},
				err: errors.New("connection dropped"),
			},
			{
				items: []*ecosystemv1.SubscribeNotificationsResponse{
					{Notification: &ecosystemv1.Notification{NotificationId: "n2", CreatedAt: timestamppb.New(t2)}},
				},
			},
		},
	}

	var errCallbacks atomic.Int32
	c := NewClient(nf, nil, nil,
		WithInitialBackoff(10*time.Millisecond),
		WithMaxBackoff(30*time.Millisecond),
		WithOnError(func(error) { errCallbacks.Add(1) }),
	)

	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()

	var got []string
	stopErr := errors.New("done")
	err := c.SubscribeNotifications(ctx, func(n *ecosystemv1.Notification) error {
		got = append(got, n.GetNotificationId())
		if len(got) == 2 {
			return stopErr
		}
		return nil
	}, WithAppIDs("oxwald.food"))

	if !errors.Is(err, stopErr) {
		t.Fatalf("expected stopErr, got %v", err)
	}
	if len(got) != 2 || got[0] != "n1" || got[1] != "n2" {
		t.Fatalf("unexpected notifications: %v", got)
	}
	if nf.subOpenCount.Load() != 3 {
		t.Fatalf("expected 3 subscribe attempts, got %d", nf.subOpenCount.Load())
	}
	// Third subscribe request should carry Since = t1 from first notification.
	nf.mu.Lock()
	thirdReq := nf.subReqs[2]
	nf.mu.Unlock()
	if thirdReq.GetSince() == nil || !thirdReq.GetSince().AsTime().Equal(t1) {
		t.Fatalf("expected reconnect Since=%v, got %v", t1, thirdReq.GetSince())
	}
	if errCallbacks.Load() < 2 {
		t.Fatalf("expected at least 2 error callbacks, got %d", errCallbacks.Load())
	}
}

func TestNilSubClients(t *testing.T) {
	c := NewClient(nil, nil, nil)
	if _, err := c.PushNotification(context.Background(), nil); !errors.Is(err, ErrNotifyClientNil) {
		t.Fatalf("expected ErrNotifyClientNil, got %v", err)
	}
	if _, err := c.UpsertActivityCard(context.Background(), nil); !errors.Is(err, ErrActivityClientNil) {
		t.Fatalf("expected ErrActivityClientNil, got %v", err)
	}
	if _, err := c.EmitEvent(context.Background(), nil); !errors.Is(err, ErrActionClientNil) {
		t.Fatalf("expected ErrActionClientNil, got %v", err)
	}
}
