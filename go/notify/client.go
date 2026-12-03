package notify

import (
	"context"
	"errors"
	"strings"
	"time"

	ecosystemv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/ecosystem/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
	"google.golang.org/protobuf/types/known/timestamppb"
)

const (
	// DefaultInitialBackoff is the initial reconnect delay for SubscribeNotifications.
	DefaultInitialBackoff = 500 * time.Millisecond
	// DefaultMaxBackoff is the maximum reconnect delay for SubscribeNotifications.
	DefaultMaxBackoff = 30 * time.Second
)

var (
	// ErrNotifyClientNil is returned when NotifyServiceClient is not configured.
	ErrNotifyClientNil = errors.New("notify: NotifyServiceClient is nil")
	// ErrActivityClientNil is returned when ActivityServiceClient is not configured.
	ErrActivityClientNil = errors.New("notify: ActivityServiceClient is nil")
	// ErrActionClientNil is returned when ActionServiceClient is not configured.
	ErrActionClientNil = errors.New("notify: ActionServiceClient is nil")
	// ErrNilHandler is returned when SubscribeNotifications is called with a nil handler.
	ErrNilHandler = errors.New("notify: notification handler is nil")
)

// TokenFunc returns a bearer token attached to outgoing gRPC metadata.
type TokenFunc func(ctx context.Context) (string, error)

// NotificationHandler processes notifications received on SubscribeNotifications.
// Returning a non-nil error stops the subscription loop and returns that error.
type NotificationHandler func(n *ecosystemv1.Notification) error

// Option configures a notify Client.
type Option func(*Client)

// WithTokenFunc configures the bearer token provider for all RPCs.
func WithTokenFunc(fn TokenFunc) Option {
	return func(c *Client) {
		c.tokenFunc = fn
	}
}

// WithInitialBackoff sets the initial reconnect backoff for SubscribeNotifications.
func WithInitialBackoff(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.initialBackoff = d
		}
	}
}

// WithMaxBackoff sets the maximum reconnect backoff for SubscribeNotifications.
func WithMaxBackoff(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.maxBackoff = d
		}
	}
}

// WithOnError registers an optional callback invoked on stream reconnect errors.
func WithOnError(fn func(error)) Option {
	return func(c *Client) {
		c.onError = fn
	}
}

type subscribeConfig struct {
	since  *timestamppb.Timestamp
	appIDs []string
}

// SubscribeOption customizes SubscribeNotifications filtering.
type SubscribeOption func(*subscribeConfig)

// WithSince requests notifications created at or after t.
func WithSince(t time.Time) SubscribeOption {
	return func(cfg *subscribeConfig) {
		if !t.IsZero() {
			cfg.since = timestamppb.New(t)
		}
	}
}

// WithAppIDs filters the notification stream to the specified application IDs.
func WithAppIDs(appIDs ...string) SubscribeOption {
	return func(cfg *subscribeConfig) {
		cfg.appIDs = append([]string(nil), appIDs...)
	}
}

// Client wraps NotifyServiceClient, ActivityServiceClient, and ActionServiceClient
// with bearer token propagation and auto-reconnecting notification streaming.
type Client struct {
	notifyClient   ecosystemv1.NotifyServiceClient
	activityClient ecosystemv1.ActivityServiceClient
	actionClient   ecosystemv1.ActionServiceClient
	tokenFunc      TokenFunc
	initialBackoff time.Duration
	maxBackoff     time.Duration
	onError        func(error)
}

// NewClient constructs a notify Client from explicit gRPC service clients.
// Individual sub-clients may be nil if only a subset of services is used.
func NewClient(
	notifyClient ecosystemv1.NotifyServiceClient,
	activityClient ecosystemv1.ActivityServiceClient,
	actionClient ecosystemv1.ActionServiceClient,
	opts ...Option,
) *Client {
	c := &Client{
		notifyClient:   notifyClient,
		activityClient: activityClient,
		actionClient:   actionClient,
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

// NewClientFromConn constructs a notify Client wiring all three ecosystem services from cc.
func NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client {
	return NewClient(
		ecosystemv1.NewNotifyServiceClient(cc),
		ecosystemv1.NewActivityServiceClient(cc),
		ecosystemv1.NewActionServiceClient(cc),
		opts...,
	)
}

// PushNotification sends a notification to the ecosystem hub.
func (c *Client) PushNotification(ctx context.Context, req *ecosystemv1.PushNotificationRequest) (*ecosystemv1.Notification, error) {
	if c.notifyClient == nil {
		return nil, ErrNotifyClientNil
	}
	if req == nil {
		req = &ecosystemv1.PushNotificationRequest{}
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.notifyClient.PushNotification(callCtx, req)
	if err != nil {
		return nil, err
	}
	return resp.GetNotification(), nil
}

// SubscribeNotifications opens a server-streaming notification subscription and calls handler
// for every notification. On stream errors or disconnects, it automatically reconnects with
// exponential backoff (resuming from the latest received CreatedAt timestamp) until ctx is
// canceled or handler returns a non-nil error.
func (c *Client) SubscribeNotifications(ctx context.Context, handler NotificationHandler, opts ...SubscribeOption) error {
	if c.notifyClient == nil {
		return ErrNotifyClientNil
	}
	if handler == nil {
		return ErrNilHandler
	}

	var cfg subscribeConfig
	for _, opt := range opts {
		if opt != nil {
			opt(&cfg)
		}
	}

	since := cfg.since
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

		stream, err := c.notifyClient.SubscribeNotifications(callCtx, &ecosystemv1.SubscribeNotificationsRequest{
			Since:  since,
			AppIds: cfg.appIDs,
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
			if n := resp.GetNotification(); n != nil {
				if ts := n.GetCreatedAt(); ts != nil {
					since = ts
				}
				if hErr := handler(n); hErr != nil {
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

// MarkRead marks one or more notifications as read and returns the count marked.
func (c *Client) MarkRead(ctx context.Context, notificationIDs ...string) (uint32, error) {
	if c.notifyClient == nil {
		return 0, ErrNotifyClientNil
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return 0, err
	}
	resp, err := c.notifyClient.MarkRead(callCtx, &ecosystemv1.MarkReadRequest{
		NotificationIds: notificationIDs,
	})
	if err != nil {
		return 0, err
	}
	return resp.GetMarkedCount(), nil
}

// ExecuteNotificationAction triggers an interactive action button on a notification.
func (c *Client) ExecuteNotificationAction(ctx context.Context, notificationID, buttonID string) (*ecosystemv1.ExecuteNotificationActionResponse, error) {
	if c.notifyClient == nil {
		return nil, ErrNotifyClientNil
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	return c.notifyClient.ExecuteNotificationAction(callCtx, &ecosystemv1.ExecuteNotificationActionRequest{
		NotificationId: notificationID,
		ButtonId:       buttonID,
	})
}

// UpsertActivityCard creates or updates a cross-device "Continue" handoff card.
func (c *Client) UpsertActivityCard(ctx context.Context, card *ecosystemv1.ActivityCard) (*ecosystemv1.ActivityCard, error) {
	if c.activityClient == nil {
		return nil, ErrActivityClientNil
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.activityClient.UpsertActivityCard(callCtx, &ecosystemv1.UpsertActivityCardRequest{
		Card: card,
	})
	if err != nil {
		return nil, err
	}
	return resp.GetCard(), nil
}

// ClearActivityCard removes an active handoff card.
func (c *Client) ClearActivityCard(ctx context.Context, appID, cardID string) (bool, error) {
	if c.activityClient == nil {
		return false, ErrActivityClientNil
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return false, err
	}
	resp, err := c.activityClient.ClearActivityCard(callCtx, &ecosystemv1.ClearActivityCardRequest{
		AppId:  appID,
		CardId: cardID,
	})
	if err != nil {
		return false, err
	}
	return resp.GetCleared(), nil
}

// ListActiveCards lists active handoff cards, optionally filtered by appID.
func (c *Client) ListActiveCards(ctx context.Context, appID string) ([]*ecosystemv1.ActivityCard, error) {
	if c.activityClient == nil {
		return nil, ErrActivityClientNil
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.activityClient.ListActiveCards(callCtx, &ecosystemv1.ListActiveCardsRequest{
		AppId: appID,
	})
	if err != nil {
		return nil, err
	}
	return resp.GetCards(), nil
}

// EmitEvent publishes a typed event onto the ecosystem Event -> Action automation bus.
func (c *Client) EmitEvent(ctx context.Context, req *ecosystemv1.EmitEventRequest) (*ecosystemv1.EmitEventResponse, error) {
	if c.actionClient == nil {
		return nil, ErrActionClientNil
	}
	if req == nil {
		req = &ecosystemv1.EmitEventRequest{}
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	return c.actionClient.EmitEvent(callCtx, req)
}

// ResolveFileHandler queries registered ecosystem applications capable of opening filename / mimeType.
func (c *Client) ResolveFileHandler(ctx context.Context, filename, mimeType string) ([]*ecosystemv1.ResolvedFileHandler, error) {
	if c.actionClient == nil {
		return nil, ErrActionClientNil
	}
	callCtx, err := c.withAuth(ctx)
	if err != nil {
		return nil, err
	}
	resp, err := c.actionClient.ResolveFileHandler(callCtx, &ecosystemv1.ResolveFileHandlerRequest{
		Filename: filename,
		MimeType: mimeType,
	})
	if err != nil {
		return nil, err
	}
	return resp.GetHandlers(), nil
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
