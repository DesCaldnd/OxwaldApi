package auth

import (
	"context"
	"sync"
	"time"

	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/protobuf/types/known/timestamppb"
)

const (
	// DefaultRevocationTTL is how long a revocation entry is retained in memory.
	// It exceeds the 15-minute access token lifetime to cover clock skew.
	DefaultRevocationTTL = 20 * time.Minute
)

// RevocationOption configures a RevocationCache.
type RevocationOption func(*RevocationCache)

// WithRevocationTTL sets the retention TTL for revocation entries.
func WithRevocationTTL(ttl time.Duration) RevocationOption {
	return func(c *RevocationCache) {
		if ttl > 0 {
			c.ttl = ttl
		}
	}
}

// WithRevocationClock overrides the clock used by RevocationCache (for testing).
func WithRevocationClock(now func() time.Time) RevocationOption {
	return func(c *RevocationCache) {
		if now != nil {
			c.now = now
		}
	}
}

// WithOnRevocation registers a callback invoked for every received RevocationEvent
// (including group membership revocations).
func WithOnRevocation(fn func(*idv1.RevocationEvent)) RevocationOption {
	return func(c *RevocationCache) {
		c.onRevocation = fn
	}
}

// RevocationCache is a thread-safe in-memory blacklist of revoked devices,
// sessions, and users with automatic TTL expiration.
type RevocationCache struct {
	mu           sync.RWMutex
	devices      map[string]time.Time
	sessions     map[string]time.Time
	users        map[string]time.Time
	ttl          time.Duration
	now          func() time.Time
	onRevocation func(*idv1.RevocationEvent)
}

// NewRevocationCache constructs a new RevocationCache.
func NewRevocationCache(opts ...RevocationOption) *RevocationCache {
	c := &RevocationCache{
		devices:  make(map[string]time.Time),
		sessions: make(map[string]time.Time),
		users:    make(map[string]time.Time),
		ttl:      DefaultRevocationTTL,
		now:      time.Now,
	}
	for _, opt := range opts {
		if opt != nil {
			opt(c)
		}
	}
	return c
}

// RevokeDevice adds deviceID to the revocation blacklist for the configured TTL.
func (c *RevocationCache) RevokeDevice(deviceID string) {
	if deviceID == "" {
		return
	}
	c.mu.Lock()
	c.devices[deviceID] = c.now().Add(c.ttl)
	c.mu.Unlock()
}

// RevokeSession adds sessionID to the revocation blacklist for the configured TTL.
func (c *RevocationCache) RevokeSession(sessionID string) {
	if sessionID == "" {
		return
	}
	c.mu.Lock()
	c.sessions[sessionID] = c.now().Add(c.ttl)
	c.mu.Unlock()
}

// RevokeUser adds userID to the revocation blacklist for the configured TTL.
func (c *RevocationCache) RevokeUser(userID string) {
	if userID == "" {
		return
	}
	c.mu.Lock()
	c.users[userID] = c.now().Add(c.ttl)
	c.mu.Unlock()
}

// ApplyEvent applies a RevocationEvent from OxwaldId to the local cache.
func (c *RevocationCache) ApplyEvent(ev *idv1.RevocationEvent) {
	if ev == nil {
		return
	}
	switch ev.GetKind() {
	case idv1.RevocationKind_REVOCATION_KIND_DEVICE:
		c.RevokeDevice(ev.GetDeviceId())
	case idv1.RevocationKind_REVOCATION_KIND_SESSION:
		c.RevokeSession(ev.GetSessionId())
	case idv1.RevocationKind_REVOCATION_KIND_USER:
		c.RevokeUser(ev.GetUserId())
	}
	if c.onRevocation != nil {
		c.onRevocation(ev)
	}
}

// IsRevoked reports whether any of userID, deviceID, or sessionID has an active revocation entry.
func (c *RevocationCache) IsRevoked(userID, deviceID, sessionID string) bool {
	now := c.now()
	c.mu.RLock()
	defer c.mu.RUnlock()

	if userID != "" {
		if exp, ok := c.users[userID]; ok && now.Before(exp) {
			return true
		}
	}
	if deviceID != "" {
		if exp, ok := c.devices[deviceID]; ok && now.Before(exp) {
			return true
		}
	}
	if sessionID != "" {
		if exp, ok := c.sessions[sessionID]; ok && now.Before(exp) {
			return true
		}
	}
	return false
}

// Cleanup removes expired entries from the cache.
func (c *RevocationCache) Cleanup() {
	now := c.now()
	c.mu.Lock()
	defer c.mu.Unlock()

	for k, exp := range c.devices {
		if !now.Before(exp) {
			delete(c.devices, k)
		}
	}
	for k, exp := range c.sessions {
		if !now.Before(exp) {
			delete(c.sessions, k)
		}
	}
	for k, exp := range c.users {
		if !now.Before(exp) {
			delete(c.users, k)
		}
	}
}

type watchConfig struct {
	appID           string
	initialBackoff  time.Duration
	maxBackoff      time.Duration
	cleanupInterval time.Duration
}

// WatchOption configures WatchRevocations.
type WatchOption func(*watchConfig)

// WithWatchAppID sets the app_id sent in SubscribeRevocationsRequest.
func WithWatchAppID(appID string) WatchOption {
	return func(cfg *watchConfig) {
		cfg.appID = appID
	}
}

// WithWatchBackoff sets the initial and maximum reconnect backoff durations.
func WithWatchBackoff(initial, max time.Duration) WatchOption {
	return func(cfg *watchConfig) {
		if initial > 0 {
			cfg.initialBackoff = initial
		}
		if max > 0 {
			cfg.maxBackoff = max
		}
	}
}

// WithWatchCleanupInterval sets how often expired revocation entries are purged.
func WithWatchCleanupInterval(d time.Duration) WatchOption {
	return func(cfg *watchConfig) {
		if d > 0 {
			cfg.cleanupInterval = d
		}
	}
}

// WatchRevocations subscribes to AuthServiceClient.SubscribeRevocations and applies
// incoming revocation events to the cache in real time. It automatically reconnects
// with exponential backoff on stream errors until ctx is cancelled.
func (c *RevocationCache) WatchRevocations(ctx context.Context, client idv1.AuthServiceClient, opts ...WatchOption) error {
	cfg := watchConfig{
		initialBackoff:  200 * time.Millisecond,
		maxBackoff:      10 * time.Second,
		cleanupInterval: time.Minute,
	}
	for _, opt := range opts {
		if opt != nil {
			opt(&cfg)
		}
	}
	if cfg.maxBackoff < cfg.initialBackoff {
		cfg.maxBackoff = cfg.initialBackoff
	}

	cleanupDone := make(chan struct{})
	go func() {
		defer close(cleanupDone)
		ticker := time.NewTicker(cfg.cleanupInterval)
		defer ticker.Stop()
		for {
			select {
			case <-ctx.Done():
				return
			case <-ticker.C:
				c.Cleanup()
			}
		}
	}()
	defer func() { <-cleanupDone }()

	backoff := cfg.initialBackoff
	var since *timestamppb.Timestamp

	for {
		if ctx.Err() != nil {
			return ctx.Err()
		}

		req := &idv1.SubscribeRevocationsRequest{
			AppId: cfg.appID,
			Since: since,
		}
		stream, err := client.SubscribeRevocations(ctx, req)
		if err != nil {
			if ctx.Err() != nil {
				return ctx.Err()
			}
			if !sleepWithContext(ctx, backoff) {
				return ctx.Err()
			}
			backoff = nextBackoff(backoff, cfg.maxBackoff)
			continue
		}

		// Connected: read events until stream fails or context is cancelled.
		for {
			resp, err := stream.Recv()
			if err != nil {
				if ctx.Err() != nil {
					return ctx.Err()
				}
				break
			}
			// Successful message resets backoff.
			backoff = cfg.initialBackoff
			if ev := resp.GetEvent(); ev != nil {
				c.ApplyEvent(ev)
				if ts := ev.GetRevokedAt(); ts != nil {
					since = ts
				} else {
					since = timestamppb.New(c.now())
				}
			}
		}

		if !sleepWithContext(ctx, backoff) {
			return ctx.Err()
		}
		backoff = nextBackoff(backoff, cfg.maxBackoff)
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
