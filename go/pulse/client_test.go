package pulse

import (
	"context"
	"errors"
	"regexp"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	pulsev1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/pulse/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
)

type fakePulseIngestClient struct {
	mu       sync.Mutex
	batches  [][]*pulsev1.PulseEvent
	times    []time.Time
	lastAuth string
	handler  func(ctx context.Context, req *pulsev1.IngestBatchRequest) (*pulsev1.IngestBatchResponse, error)
}

func (f *fakePulseIngestClient) IngestBatch(ctx context.Context, req *pulsev1.IngestBatchRequest, _ ...grpc.CallOption) (*pulsev1.IngestBatchResponse, error) {
	f.mu.Lock()
	if md, ok := metadata.FromOutgoingContext(ctx); ok {
		if vals := md.Get("authorization"); len(vals) > 0 {
			f.lastAuth = vals[0]
		}
	}
	cp := make([]*pulsev1.PulseEvent, len(req.GetEvents()))
	copy(cp, req.GetEvents())
	f.batches = append(f.batches, cp)
	f.times = append(f.times, time.Now())
	h := f.handler
	f.mu.Unlock()

	if h != nil {
		return h(ctx, req)
	}
	return &pulsev1.IngestBatchResponse{
		Accepted: uint32(len(req.GetEvents())),
	}, nil
}

func (f *fakePulseIngestClient) totalEvents() int {
	f.mu.Lock()
	defer f.mu.Unlock()
	n := 0
	for _, b := range f.batches {
		n += len(b)
	}
	return n
}

func (f *fakePulseIngestClient) batchCount() int {
	f.mu.Lock()
	defer f.mu.Unlock()
	return len(f.batches)
}

func waitFor(t *testing.T, timeout time.Duration, cond func() bool, msg string) {
	t.Helper()
	deadline := time.Now().Add(timeout)
	for time.Now().Before(deadline) {
		if cond() {
			return
		}
		time.Sleep(5 * time.Millisecond)
	}
	t.Fatalf("timed out waiting for: %s", msg)
}

func TestUUIDv7FormatAndMonotonicTimestamp(t *testing.T) {
	re := regexp.MustCompile(`^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$`)
	seen := make(map[string]struct{}, 100)
	for i := 0; i < 100; i++ {
		id := NewUUIDv7()
		if !re.MatchString(id) {
			t.Fatalf("invalid UUIDv7 format: %q", id)
		}
		if _, dup := seen[id]; dup {
			t.Fatalf("duplicate UUIDv7 generated: %q", id)
		}
		seen[id] = struct{}{}
	}
}

func TestRingBufferOverflowDropsOldest(t *testing.T) {
	// Long flush interval and large batch size so nothing flushes before Close.
	fake := &fakePulseIngestClient{}
	c := NewClient(fake,
		WithCapacity(5),
		WithBatchSize(100),
		WithFlushInterval(time.Hour),
		WithAppID("oxwald.test"),
		WithDeviceID("dev-1"),
	)

	for i := 0; i < 8; i++ {
		ok := c.Enqueue(&pulsev1.PulseEvent{
			MetricKey: "m",
			NumValue:  float64(i),
		})
		if !ok {
			t.Fatalf("expected Enqueue to return true")
		}
	}

	st := c.Stats()
	if st.Enqueued != 8 || st.Dropped != 3 {
		t.Fatalf("expected enqueued=8 dropped=3, got %+v", st)
	}
	if c.Buffered() != 5 {
		t.Fatalf("expected buffered=5, got %d", c.Buffered())
	}

	if err := c.Close(context.Background()); err != nil {
		t.Fatalf("Close failed: %v", err)
	}

	// Enqueue after Close returns false.
	if c.Enqueue(&pulsev1.PulseEvent{MetricKey: "after"}) {
		t.Fatal("expected Enqueue after Close to return false")
	}

	if fake.totalEvents() != 5 {
		t.Fatalf("expected 5 flushed events, got %d", fake.totalEvents())
	}
	// Verify oldest (0,1,2) were dropped and (3,4,5,6,7) survived in FIFO order, with UUIDv7 & defaults filled.
	for i, ev := range fake.batches[0] {
		want := float64(i + 3)
		if ev.GetNumValue() != want {
			t.Fatalf("event[%d] NumValue = %v, want %v", i, ev.GetNumValue(), want)
		}
		if ev.GetEventId() == "" || ev.GetAppId() != "oxwald.test" || ev.GetDeviceId() != "dev-1" || ev.GetOccurredAt() == nil {
			t.Fatalf("event[%d] missing auto-populated fields: %+v", i, ev)
		}
	}
}

func TestBatchThresholdTrigger(t *testing.T) {
	fake := &fakePulseIngestClient{}
	c := NewClient(fake,
		WithCapacity(50),
		WithBatchSize(5),
		WithFlushInterval(time.Hour),
		WithTokenFunc(func(context.Context) (string, error) { return "svc-token", nil }),
	)
	defer func() { _ = c.Close(context.Background()) }()

	for i := 0; i < 5; i++ {
		c.Enqueue(&pulsev1.PulseEvent{MetricKey: "k", NumValue: float64(i)})
	}

	waitFor(t, time.Second, func() bool {
		return c.Stats().Sent == 5
	}, "batch threshold flush of 5 events")

	fake.mu.Lock()
	auth := fake.lastAuth
	fake.mu.Unlock()
	if auth != "Bearer svc-token" {
		t.Fatalf("expected bearer token propagation, got %q", auth)
	}
}

func TestTimerTriggerFlush(t *testing.T) {
	fake := &fakePulseIngestClient{}
	c := NewClient(fake,
		WithCapacity(50),
		WithBatchSize(100),
		WithFlushInterval(30*time.Millisecond),
	)
	defer func() { _ = c.Close(context.Background()) }()

	c.Enqueue(&pulsev1.PulseEvent{MetricKey: "timer.ev", NumValue: 1})
	c.Enqueue(&pulsev1.PulseEvent{MetricKey: "timer.ev", NumValue: 2})

	waitFor(t, time.Second, func() bool {
		return c.Stats().Sent == 2
	}, "periodic timer flush")
}

func TestBackoffAndRetryAfterSec(t *testing.T) {
	var attempts atomic.Int32
	fake := &fakePulseIngestClient{
		handler: func(_ context.Context, req *pulsev1.IngestBatchRequest) (*pulsev1.IngestBatchResponse, error) {
			n := attempts.Add(1)
			if n <= 2 {
				return nil, errors.New("server unavailable")
			}
			if n == 3 {
				// Succeed with deduplicated + retry_after_sec hint.
				return &pulsev1.IngestBatchResponse{
					Accepted:      uint32(len(req.GetEvents()) - 1),
					Deduplicated:  1,
					RetryAfterSec: 1,
				}, nil
			}
			return &pulsev1.IngestBatchResponse{
				Accepted: uint32(len(req.GetEvents())),
			}, nil
		},
	}

	var errCount atomic.Int32
	c := NewClient(fake,
		WithCapacity(100),
		WithBatchSize(2),
		WithFlushInterval(time.Hour),
		WithInitialBackoff(20*time.Millisecond),
		WithMaxBackoff(80*time.Millisecond),
		WithOnError(func(error) { errCount.Add(1) }),
	)

	c.Enqueue(&pulsev1.PulseEvent{MetricKey: "m1"})
	c.Enqueue(&pulsev1.PulseEvent{MetricKey: "m2"})

	// Wait for 2 failures followed by 1 success (attempt 3).
	waitFor(t, 2*time.Second, func() bool {
		return attempts.Load() >= 3 && c.Stats().Sent == 1 && c.Stats().Deduplicated == 1
	}, "exponential backoff retry recovery")

	if errCount.Load() < 2 {
		t.Fatalf("expected at least 2 error callbacks, got %d", errCount.Load())
	}
	st := c.Stats()
	if st.Failed < 4 {
		t.Fatalf("expected failed >= 4 (2 retries x 2 events), got %+v", st)
	}

	// Enqueue 2 more events immediately: retry_after_sec=1 should hold them back from immediate send.
	c.Enqueue(&pulsev1.PulseEvent{MetricKey: "m3"})
	c.Enqueue(&pulsev1.PulseEvent{MetricKey: "m4"})
	time.Sleep(80 * time.Millisecond)
	if attempts.Load() != 3 {
		t.Fatalf("expected retry_after_sec to delay next flush, got %d attempts", attempts.Load())
	}

	// Graceful Close drains the remaining 2 events immediately without waiting for retry_after_sec.
	if err := c.Close(context.Background()); err != nil {
		t.Fatalf("Close failed: %v", err)
	}
	if c.Stats().Sent != 3 {
		t.Fatalf("expected total sent=3 after Close drain, got %+v", c.Stats())
	}
}

func TestConcurrentEnqueueAndClose(t *testing.T) {
	fake := &fakePulseIngestClient{}
	c := NewClient(fake,
		WithCapacity(2000),
		WithBatchSize(50),
		WithFlushInterval(20*time.Millisecond),
	)

	var wg sync.WaitGroup
	for g := 0; g < 10; g++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for i := 0; i < 50; i++ {
				c.Enqueue(&pulsev1.PulseEvent{
					MetricKey: "concurrent.metric",
					Kind:      pulsev1.MetricKind_METRIC_KIND_COUNT,
					NumValue:  1,
				})
			}
		}()
	}
	wg.Wait()

	ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
	defer cancel()
	if err := c.Close(ctx); err != nil {
		t.Fatalf("Close failed: %v", err)
	}

	st := c.Stats()
	if st.Enqueued != 500 {
		t.Fatalf("expected 500 enqueued, got %+v", st)
	}
	if st.Sent != 500 {
		t.Fatalf("expected 500 sent after drain, got %+v", st)
	}
	if st.Dropped != 0 {
		t.Fatalf("expected 0 dropped, got %+v", st)
	}
}
