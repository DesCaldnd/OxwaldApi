# `go/notify` — Notifications, Activity Cards & Event->Action Bus

## 1. Purpose
Thin Go SDK wrapper unifying `oxwald.ecosystem.v1.NotifyServiceClient`, `ActivityServiceClient`, and `ActionServiceClient` with bearer token propagation and auto-reconnecting notification streaming. Use this package to push notifications, manage cross-device "Continue" handoff cards, emit automation events, and resolve file handlers.

## 2. Public API
Import path: `github.com/DesCaldnd/OxwaldApi/go/notify`

- **Constants & Errors:**
  - `DefaultInitialBackoff = 500 * time.Millisecond`, `DefaultMaxBackoff = 30 * time.Second`
  - `ErrNotifyClientNil`, `ErrActivityClientNil`, `ErrActionClientNil`, `ErrNilHandler`
- **Types:**
  - `type TokenFunc func(ctx context.Context) (string, error)`
  - `type NotificationHandler func(n *ecosystemv1.Notification) error`
- **Constructors:**
  - `NewClient(notifyClient ecosystemv1.NotifyServiceClient, activityClient ecosystemv1.ActivityServiceClient, actionClient ecosystemv1.ActionServiceClient, opts ...Option) *Client`
  - `NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client`
- **Methods on `*Client`:**
  - `PushNotification(ctx context.Context, req *ecosystemv1.PushNotificationRequest) (*ecosystemv1.Notification, error)`
  - `SubscribeNotifications(ctx context.Context, handler NotificationHandler, opts ...SubscribeOption) error`
  - `MarkRead(ctx context.Context, notificationIDs ...string) (uint32, error)`
  - `ExecuteNotificationAction(ctx context.Context, notificationID, buttonID string) (*ecosystemv1.ExecuteNotificationActionResponse, error)`
  - `UpsertActivityCard(ctx context.Context, card *ecosystemv1.ActivityCard) (*ecosystemv1.ActivityCard, error)`
  - `ClearActivityCard(ctx context.Context, appID, cardID string) (bool, error)`
  - `ListActiveCards(ctx context.Context, appID string) ([]*ecosystemv1.ActivityCard, error)`
  - `EmitEvent(ctx context.Context, req *ecosystemv1.EmitEventRequest) (*ecosystemv1.EmitEventResponse, error)`
  - `ResolveFileHandler(ctx context.Context, filename, mimeType string) ([]*ecosystemv1.ResolvedFileHandler, error)`
- **Options:**
  - Client: `WithTokenFunc(TokenFunc)`, `WithInitialBackoff(time.Duration)`, `WithMaxBackoff(time.Duration)`, `WithOnError(func(error))`
  - Subscribe: `WithSince(time.Time)`, `WithAppIDs(...string)`

## 3. Minimal Integration Example
```go
package main

import (
	"context"

	ecosystemv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/ecosystem/v1"
	"github.com/DesCaldnd/OxwaldApi/go/notify"
	"google.golang.org/grpc"
)

func notifyAndEmit(ctx context.Context, conn *grpc.ClientConn, token string) error {
	nc := notify.NewClientFromConn(conn,
		notify.WithTokenFunc(func(context.Context) (string, error) { return token, nil }),
	)
	if _, err := nc.PushNotification(ctx, &ecosystemv1.PushNotificationRequest{
		UserId:   "user-1",
		AppId:    "oxwald.abook",
		Title:    "Audiobook ready",
		Body:     "Chapter synthesis finished.",
		Priority: ecosystemv1.NotificationPriority_NOTIFICATION_PRIORITY_NORMAL,
	}); err != nil {
		return err
	}
	_, err := nc.EmitEvent(ctx, &ecosystemv1.EmitEventRequest{
		AppId:       "oxwald.abook",
		EventType:   "abook.book_ready",
		PayloadJson: `{"book_id":"b-42"}`,
	})
	return err
}
```

## 4. Invariants and Constraints
- **ECOSYSTEM tier only:** Notification, Activity, and Action RPCs require an `ECOSYSTEM` tier token.
- **Auto-reconnect & cursor resume:** `SubscribeNotifications` reconnects with exponential backoff on stream errors and advances `Since` to the latest received notification's `CreatedAt` timestamp. It stops only when `ctx` is canceled or `handler` returns a non-nil error.
- **Partial wiring allowed:** `NewClient` accepts nil for unused sub-clients; calling a method on a nil sub-client returns `ErrNotifyClientNil`, `ErrActivityClientNil`, or `ErrActionClientNil`.

## 5. Extension Points and Configuration
- **Token injection:** Pass `WithTokenFunc` to attach service or user bearer tokens on every RPC and stream reconnect.
- **Stream filtering:** Pass `WithSince` and `WithAppIDs` to `SubscribeNotifications`.
- **Observability & backoff:** Pass `WithOnError`, `WithInitialBackoff`, and `WithMaxBackoff`.

## 6. Verification and Tests
Run race-enabled unit tests with coverage from `go/`:

```bash
go test -race -cover ./notify/...
```
