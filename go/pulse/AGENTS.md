# `go/pulse` — Asynchronous Telemetry Batch Sender

## 1. Purpose
Non-blocking in-memory telemetry client for Go backends sending `oxwald.pulse.v1.PulseEvent` batches to `PulseIngestService`. Use this package to record backend metrics without blocking request handlers or crashing the host service when the telemetry endpoint is temporarily unavailable.

## 2. Public API
Import path: `github.com/DesCaldnd/OxwaldApi/go/pulse`

- **Constants & Errors:**
  - `DefaultCapacity = 2000`, `DefaultBatchSize = 100`, `MaxBatchSize = 500`
  - `DefaultFlushInterval = 30 * time.Second`, `DefaultInitialBackoff = 1 * time.Second`, `DefaultMaxBackoff = 60 * time.Second`, `DefaultFlushTimeout = 10 * time.Second`
  - `ErrNilClient`
- **Types:**
  - `type TokenFunc func(ctx context.Context) (string, error)`
  - `type Stats struct { Enqueued, Sent, Deduplicated, Dropped, Failed uint64 }`
- **Constructors:**
  - `NewClient(grpcClient pulsev1.PulseIngestServiceClient, opts ...Option) *Client`
  - `NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client`
- **Methods on `*Client`:**
  - `Enqueue(event *pulsev1.PulseEvent) bool`
  - `Stats() Stats`
  - `Buffered() int`
  - `Close(ctx context.Context) error`
- **Utilities & Options:**
  - `NewUUIDv7() string`
  - `WithCapacity(int)`, `WithBatchSize(int)`, `WithFlushInterval(time.Duration)`, `WithInitialBackoff(time.Duration)`, `WithMaxBackoff(time.Duration)`, `WithFlushTimeout(time.Duration)`, `WithTokenFunc(TokenFunc)`, `WithAppID(string)`, `WithDeviceID(string)`, `WithOnError(func(error))`

## 3. Minimal Integration Example
```go
package main

import (
	"context"
	"time"

	pulsev1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/pulse/v1"
	"github.com/DesCaldnd/OxwaldApi/go/pulse"
	"google.golang.org/grpc"
)

func recordMetric(conn *grpc.ClientConn, token string) {
	pc := pulse.NewClientFromConn(conn,
		pulse.WithAppID("oxwald.food"),
		pulse.WithTokenFunc(func(context.Context) (string, error) { return token, nil }),
	)
	defer func() {
		ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		_ = pc.Close(ctx)
	}()

	pc.Enqueue(&pulsev1.PulseEvent{
		MetricKey: "recipe.cooked",
		Kind:      pulsev1.MetricKind_METRIC_KIND_COUNT,
		NumValue:  1,
	})
}
```

## 4. Invariants and Constraints
- **Never blocks callers:** `Enqueue` only acquires a short in-memory mutex and overwrites the oldest event when the ring buffer reaches capacity (incrementing `Stats.Dropped`).
- **Idempotency by default:** Empty `EventId` fields are populated with an RFC 9562 UUIDv7 (`NewUUIDv7`), and nil `OccurredAt` timestamps default to `timestamppb.Now()`.
- **Batch cap:** `WithBatchSize` is clamped to `MaxBatchSize` (500), matching the `IngestBatch` RPC contract.
- **Fault isolation:** RPC failures trigger exponential backoff, re-queue failed events up to buffer capacity, and honor `IngestBatchResponse.retry_after_sec` without panicking.
- **Graceful shutdown:** Always call `Close(ctx)` on service shutdown to drain remaining buffered events.

## 5. Extension Points and Configuration
- **Authentication:** Supply `WithTokenFunc` to attach bearer tokens on every `IngestBatch` call.
- **Observability:** Supply `WithOnError` to log transport errors and poll `Stats()` / `Buffered()` for Prometheus or health metrics.
- **Tuning:** Override buffer size, batch size, flush cadence, and backoff bounds via `WithCapacity`, `WithBatchSize`, `WithFlushInterval`, `WithInitialBackoff`, and `WithMaxBackoff`.

## 6. Verification and Tests
Run race-enabled unit tests with coverage from `go/`:

```bash
go test -race -cover ./pulse/...
```
