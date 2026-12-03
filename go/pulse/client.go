package pulse

import (
	"context"
	"errors"
	"strings"
	"sync"
	"time"

	pulsev1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/pulse/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/timestamppb"
)

const (
	// DefaultCapacity is the default in-memory ring-buffer capacity.
	DefaultCapacity = 2000
	// DefaultBatchSize is the default event count threshold that triggers an immediate flush.
	DefaultBatchSize = 100
	// MaxBatchSize is the protocol limit per IngestBatch RPC.
	MaxBatchSize = 500
	// DefaultFlushInterval is the default periodic background flush interval.
	DefaultFlushInterval = 30 * time.Second
	// DefaultInitialBackoff is the initial delay after an IngestBatch RPC error.
	DefaultInitialBackoff = 1 * time.Second
	// DefaultMaxBackoff is the maximum exponential backoff delay.
	DefaultMaxBackoff = 60 * time.Second
	// DefaultFlushTimeout is the per-RPC timeout for background flushes.
	DefaultFlushTimeout = 10 * time.Second
)

// ErrNilClient is reported when a flush is attempted without a configured gRPC client.
var ErrNilClient = errors.New("pulse: gRPC ingest client is nil")

// TokenFunc returns a bearer token attached to outgoing IngestBatch metadata.
type TokenFunc func(ctx context.Context) (string, error)

// Stats is a point-in-time snapshot of Pulse client counters.
type Stats struct {
	Enqueued     uint64
	Sent         uint64
	Deduplicated uint64
	Dropped      uint64
	Failed       uint64
}

// Option configures a Pulse Client.
type Option func(*Client)

// WithCapacity sets the in-memory ring-buffer capacity (defaults to DefaultCapacity).
func WithCapacity(capacity int) Option {
	return func(c *Client) {
		if capacity > 0 {
			c.capacity = capacity
		}
	}
}

// WithBatchSize sets the batch flush threshold (defaults to DefaultBatchSize, capped at MaxBatchSize).
func WithBatchSize(size int) Option {
	return func(c *Client) {
		if size > 0 {
			if size > MaxBatchSize {
				size = MaxBatchSize
			}
			c.batchSize = size
		}
	}
}

// WithFlushInterval sets the periodic flush interval (defaults to DefaultFlushInterval).
func WithFlushInterval(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.flushInterval = d
		}
	}
}

// WithInitialBackoff sets the initial exponential backoff delay on RPC errors.
func WithInitialBackoff(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.initialBackoff = d
		}
	}
}

// WithMaxBackoff sets the maximum exponential backoff delay on RPC errors.
func WithMaxBackoff(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.maxBackoff = d
		}
	}
}

// WithFlushTimeout sets the per-RPC timeout for background IngestBatch calls.
func WithFlushTimeout(d time.Duration) Option {
	return func(c *Client) {
		if d > 0 {
			c.flushTimeout = d
		}
	}
}

// WithTokenFunc sets a token provider used to attach "authorization: Bearer <token>" metadata.
func WithTokenFunc(fn TokenFunc) Option {
	return func(c *Client) {
		c.tokenFunc = fn
	}
}

// WithAppID sets a default app_id applied to enqueued events with an empty AppId.
func WithAppID(appID string) Option {
	return func(c *Client) {
		c.defaultAppID = appID
	}
}

// WithDeviceID sets a default device_id applied to enqueued events with an empty DeviceId.
func WithDeviceID(deviceID string) Option {
	return func(c *Client) {
		c.defaultDeviceID = deviceID
	}
}

// WithOnError registers an optional callback invoked when a background flush fails.
func WithOnError(fn func(error)) Option {
	return func(c *Client) {
		c.onError = fn
	}
}

// Client is a non-blocking asynchronous batch sender for OxwaldPulse telemetry events.
type Client struct {
	grpcClient pulsev1.PulseIngestServiceClient

	capacity        int
	batchSize       int
	flushInterval   time.Duration
	initialBackoff  time.Duration
	maxBackoff      time.Duration
	flushTimeout    time.Duration
	tokenFunc       TokenFunc
	defaultAppID    string
	defaultDeviceID string
	onError         func(error)

	mu       sync.Mutex
	buf      []*pulsev1.PulseEvent
	head     int
	count    int
	closed   bool
	closeCtx context.Context
	stats    Stats

	notifyCh  chan struct{}
	closeCh   chan struct{}
	doneCh    chan struct{}
	closeOnce sync.Once
}

// NewClient constructs a Pulse Client and starts its background flush worker.
func NewClient(grpcClient pulsev1.PulseIngestServiceClient, opts ...Option) *Client {
	c := &Client{
		grpcClient:     grpcClient,
		capacity:       DefaultCapacity,
		batchSize:      DefaultBatchSize,
		flushInterval:  DefaultFlushInterval,
		initialBackoff: DefaultInitialBackoff,
		maxBackoff:     DefaultMaxBackoff,
		flushTimeout:   DefaultFlushTimeout,
		notifyCh:       make(chan struct{}, 1),
		closeCh:        make(chan struct{}),
		doneCh:         make(chan struct{}),
	}
	for _, opt := range opts {
		if opt != nil {
			opt(c)
		}
	}
	if c.batchSize > MaxBatchSize {
		c.batchSize = MaxBatchSize
	}
	if c.maxBackoff < c.initialBackoff {
		c.maxBackoff = c.initialBackoff
	}
	c.buf = make([]*pulsev1.PulseEvent, c.capacity)

	go c.run()
	return c
}

// NewClientFromConn constructs a Pulse Client from a gRPC connection.
func NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client {
	return NewClient(pulsev1.NewPulseIngestServiceClient(cc), opts...)
}

// Enqueue adds an event to the in-memory ring buffer without blocking.
// If EventId is empty, a UUIDv7 identifier is generated automatically.
// If OccurredAt is nil, the current UTC timestamp is set.
// If the buffer is full, the oldest buffered event is overwritten and Stats.Dropped is incremented.
// Returns false if event is nil or the client has been closed.
func (c *Client) Enqueue(event *pulsev1.PulseEvent) bool {
	if event == nil {
		return false
	}

	cloned := proto.Clone(event).(*pulsev1.PulseEvent)
	if cloned.GetEventId() == "" {
		cloned.EventId = NewUUIDv7()
	}
	if cloned.GetAppId() == "" && c.defaultAppID != "" {
		cloned.AppId = c.defaultAppID
	}
	if cloned.GetDeviceId() == "" && c.defaultDeviceID != "" {
		cloned.DeviceId = c.defaultDeviceID
	}
	if cloned.GetOccurredAt() == nil {
		cloned.OccurredAt = timestamppb.Now()
	}

	c.mu.Lock()
	if c.closed {
		c.mu.Unlock()
		return false
	}
	c.pushLocked(cloned)
	c.stats.Enqueued++
	shouldNotify := c.count >= c.batchSize
	c.mu.Unlock()

	if shouldNotify {
		select {
		case c.notifyCh <- struct{}{}:
		default:
		}
	}
	return true
}

// Stats returns a thread-safe snapshot of the client's counters.
func (c *Client) Stats() Stats {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.stats
}

// Buffered returns the current number of events waiting in the ring buffer.
func (c *Client) Buffered() int {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.count
}

// Close stops accepting new events and gracefully drains and flushes remaining
// buffered events until the buffer is empty or ctx is canceled.
// Calling Close multiple times is safe.
func (c *Client) Close(ctx context.Context) error {
	if ctx == nil {
		ctx = context.Background()
	}
	c.closeOnce.Do(func() {
		c.mu.Lock()
		c.closed = true
		c.closeCtx = ctx
		c.mu.Unlock()
		close(c.closeCh)
	})

	select {
	case <-c.doneCh:
		return nil
	case <-ctx.Done():
		return ctx.Err()
	}
}

func (c *Client) pushLocked(ev *pulsev1.PulseEvent) {
	if c.count == len(c.buf) {
		c.buf[c.head] = ev
		c.head = (c.head + 1) % len(c.buf)
		c.stats.Dropped++
		return
	}
	idx := (c.head + c.count) % len(c.buf)
	c.buf[idx] = ev
	c.count++
}

func (c *Client) popBatchLocked(max int) []*pulsev1.PulseEvent {
	if c.count == 0 || max <= 0 {
		return nil
	}
	n := c.count
	if n > max {
		n = max
	}
	batch := make([]*pulsev1.PulseEvent, n)
	for i := 0; i < n; i++ {
		batch[i] = c.buf[c.head]
		c.buf[c.head] = nil
		c.head = (c.head + 1) % len(c.buf)
		c.count--
	}
	return batch
}

func (c *Client) requeueFrontLocked(batch []*pulsev1.PulseEvent) {
	if len(batch) == 0 {
		return
	}
	space := len(c.buf) - c.count
	if space <= 0 {
		c.stats.Dropped += uint64(len(batch))
		return
	}
	keep := batch
	if len(batch) > space {
		dropped := len(batch) - space
		c.stats.Dropped += uint64(dropped)
		keep = batch[dropped:]
	}
	for i := len(keep) - 1; i >= 0; i-- {
		c.head = (c.head - 1 + len(c.buf)) % len(c.buf)
		c.buf[c.head] = keep[i]
		c.count++
	}
}

func (c *Client) run() {
	defer close(c.doneCh)

	ticker := time.NewTicker(c.flushInterval)
	defer ticker.Stop()

	var (
		backoff     time.Duration
		nextAttempt time.Time
		retryTimer  *time.Timer
		retryCh     <-chan time.Time
	)

	stopRetryTimer := func() {
		if retryTimer != nil {
			if !retryTimer.Stop() {
				select {
				case <-retryTimer.C:
				default:
				}
			}
			retryTimer = nil
			retryCh = nil
		}
	}
	defer stopRetryTimer()

	scheduleRetry := func(delay time.Duration) {
		stopRetryTimer()
		if delay <= 0 {
			return
		}
		nextAttempt = time.Now().Add(delay)
		retryTimer = time.NewTimer(delay)
		retryCh = retryTimer.C
	}

	flushAvailable := func(flushAll bool) {
		now := time.Now()
		if !nextAttempt.IsZero() && now.Before(nextAttempt) {
			if retryTimer == nil {
				scheduleRetry(nextAttempt.Sub(now))
			}
			return
		}
		nextAttempt = time.Time{}
		stopRetryTimer()

		for {
			c.mu.Lock()
			if c.count == 0 || (!flushAll && c.count < c.batchSize) {
				c.mu.Unlock()
				return
			}
			batch := c.popBatchLocked(c.batchSize)
			c.mu.Unlock()

			retryAfter, err := c.sendBatch(context.Background(), batch)
			if err != nil {
				c.mu.Lock()
				c.stats.Failed += uint64(len(batch))
				c.requeueFrontLocked(batch)
				c.mu.Unlock()

				if c.onError != nil {
					c.onError(err)
				}
				if backoff == 0 {
					backoff = c.initialBackoff
				} else {
					backoff *= 2
					if backoff > c.maxBackoff {
						backoff = c.maxBackoff
					}
				}
				scheduleRetry(backoff)
				return
			}

			backoff = 0
			if retryAfter > 0 {
				scheduleRetry(retryAfter)
				return
			}
		}
	}

	for {
		select {
		case <-c.notifyCh:
			flushAvailable(false)
		case <-ticker.C:
			flushAvailable(true)
		case <-retryCh:
			retryTimer = nil
			retryCh = nil
			nextAttempt = time.Time{}
			flushAvailable(true)
		case <-c.closeCh:
			c.drainOnClose()
			return
		}
	}
}

func (c *Client) drainOnClose() {
	c.mu.Lock()
	ctx := c.closeCtx
	c.mu.Unlock()
	if ctx == nil {
		ctx = context.Background()
	}

	for {
		if ctx.Err() != nil {
			return
		}
		c.mu.Lock()
		batch := c.popBatchLocked(c.batchSize)
		c.mu.Unlock()
		if len(batch) == 0 {
			return
		}

		if _, err := c.sendBatch(ctx, batch); err != nil {
			c.mu.Lock()
			c.stats.Failed += uint64(len(batch))
			c.requeueFrontLocked(batch)
			c.mu.Unlock()
			if c.onError != nil {
				c.onError(err)
			}
			return
		}
	}
}

func (c *Client) sendBatch(parentCtx context.Context, batch []*pulsev1.PulseEvent) (time.Duration, error) {
	if c.grpcClient == nil {
		return 0, ErrNilClient
	}

	ctx := parentCtx
	var cancel context.CancelFunc
	if _, hasDeadline := parentCtx.Deadline(); !hasDeadline && c.flushTimeout > 0 {
		ctx, cancel = context.WithTimeout(parentCtx, c.flushTimeout)
		defer cancel()
	}

	if c.tokenFunc != nil {
		tok, err := c.tokenFunc(ctx)
		if err != nil {
			return 0, err
		}
		if tok = strings.TrimSpace(tok); tok != "" {
			if len(tok) > 7 && strings.EqualFold(tok[:7], "Bearer ") {
				tok = strings.TrimSpace(tok[7:])
			}
			if tok != "" {
				ctx = metadata.AppendToOutgoingContext(ctx, "authorization", "Bearer "+tok)
			}
		}
	}

	resp, err := c.grpcClient.IngestBatch(ctx, &pulsev1.IngestBatchRequest{Events: batch})
	if err != nil {
		return 0, err
	}

	c.mu.Lock()
	if resp != nil {
		c.stats.Sent += uint64(resp.GetAccepted())
		c.stats.Deduplicated += uint64(resp.GetDeduplicated())
		c.stats.Failed += uint64(resp.GetRejected())
	}
	c.mu.Unlock()

	if resp != nil && resp.GetRetryAfterSec() > 0 {
		return time.Duration(resp.GetRetryAfterSec()) * time.Second, nil
	}
	return 0, nil
}
