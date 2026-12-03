package groups

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"errors"
	"strings"
	"sync"
	"time"

	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
	"google.golang.org/protobuf/proto"
)

// DefaultTTL is the default cache time-to-live for GetMyGroups responses.
const DefaultTTL = 60 * time.Second

// ErrNilClient is returned when a Client is constructed without a gRPC client.
var ErrNilClient = errors.New("groups: gRPC client is nil")

// Option configures a groups Client.
type Option func(*Client)

// WithTTL sets the cache TTL for GetMyGroups responses.
// A non-positive TTL disables caching.
func WithTTL(ttl time.Duration) Option {
	return func(c *Client) {
		c.ttl = ttl
	}
}

// WithClock overrides the clock used for cache expiration checks.
func WithClock(now func() time.Time) Option {
	return func(c *Client) {
		if now != nil {
			c.now = now
		}
	}
}

// WithKeyFunc sets a custom function to derive the cache key from a bearer token.
// By default, the JWT "sub" claim is used when present; otherwise the raw token is used.
func WithKeyFunc(fn func(token string) string) Option {
	return func(c *Client) {
		if fn != nil {
			c.keyFunc = fn
		}
	}
}

// WithUserIDFunc sets a custom function to extract the caller's user ID from a bearer token
// when resolving membership roles in TeamRole. By default, the JWT "sub" claim is extracted.
func WithUserIDFunc(fn func(token string) string) Option {
	return func(c *Client) {
		if fn != nil {
			c.userIDFunc = fn
		}
	}
}

// WithBearerToken returns a context with an outgoing gRPC metadata entry
// "authorization: Bearer <token>". If token is empty, ctx is returned unchanged.
func WithBearerToken(ctx context.Context, token string) context.Context {
	tok := strings.TrimSpace(token)
	if tok == "" {
		return ctx
	}
	if len(tok) > 7 && strings.EqualFold(tok[:7], "Bearer ") {
		tok = strings.TrimSpace(tok[7:])
	}
	if tok == "" {
		return ctx
	}
	return metadata.AppendToOutgoingContext(ctx, "authorization", "Bearer "+tok)
}

type cacheEntry struct {
	resp      *idv1.GetMyGroupsResponse
	expiresAt time.Time
}

// Client is a thread-safe caching wrapper around idv1.GroupsServiceClient.
type Client struct {
	grpcClient idv1.GroupsServiceClient
	ttl        time.Duration
	now        func() time.Time
	keyFunc    func(token string) string
	userIDFunc func(token string) string

	mu    sync.RWMutex
	cache map[string]cacheEntry
}

// NewClient constructs a caching groups Client wrapping grpcClient.
func NewClient(grpcClient idv1.GroupsServiceClient, opts ...Option) *Client {
	c := &Client{
		grpcClient: grpcClient,
		ttl:        DefaultTTL,
		now:        time.Now,
		keyFunc:    defaultKeyFunc,
		userIDFunc: extractJWTSub,
		cache:      make(map[string]cacheEntry),
	}
	for _, opt := range opts {
		if opt != nil {
			opt(c)
		}
	}
	return c
}

// NewClientFromConn constructs a caching groups Client from a gRPC connection.
func NewClientFromConn(cc grpc.ClientConnInterface, opts ...Option) *Client {
	return NewClient(idv1.NewGroupsServiceClient(cc), opts...)
}

// GetMyGroups returns the caller's Family and Teams, serving from the in-memory
// TTL cache when a fresh entry is available. Returned messages are cloned so
// callers may safely read or mutate them without affecting cached state.
func (c *Client) GetMyGroups(ctx context.Context, token string) (*idv1.GetMyGroupsResponse, error) {
	if c.grpcClient == nil {
		return nil, ErrNilClient
	}

	key := c.keyFunc(token)
	if c.ttl > 0 {
		now := c.now()
		c.mu.RLock()
		entry, ok := c.cache[key]
		c.mu.RUnlock()
		if ok && now.Before(entry.expiresAt) {
			return cloneGroupsResponse(entry.resp), nil
		}
	}

	callCtx := WithBearerToken(ctx, token)
	resp, err := c.grpcClient.GetMyGroups(callCtx, &idv1.GetMyGroupsRequest{})
	if err != nil {
		return nil, err
	}
	if resp == nil {
		resp = &idv1.GetMyGroupsResponse{}
	}

	if c.ttl > 0 {
		c.mu.Lock()
		c.cache[key] = cacheEntry{
			resp:      cloneGroupsResponse(resp),
			expiresAt: c.now().Add(c.ttl),
		}
		c.mu.Unlock()
	}

	return cloneGroupsResponse(resp), nil
}

// Invalidate removes a single cached entry by its cache key (by default the JWT "sub"
// claim or raw token, or the value returned by WithKeyFunc).
func (c *Client) Invalidate(userKey string) {
	c.mu.Lock()
	delete(c.cache, userKey)
	c.mu.Unlock()
}

// InvalidateAll clears all cached entries.
func (c *Client) InvalidateAll() {
	c.mu.Lock()
	c.cache = make(map[string]cacheEntry)
	c.mu.Unlock()
}

// IsInFamily reports whether the caller authenticated by token belongs to familyID.
func (c *Client) IsInFamily(ctx context.Context, token, familyID string) (bool, error) {
	if familyID == "" {
		return false, nil
	}
	resp, err := c.GetMyGroups(ctx, token)
	if err != nil {
		return false, err
	}
	fam := resp.GetFamily()
	return fam != nil && fam.GetId() == familyID, nil
}

// TeamRole returns the caller's role in teamID and whether the caller is a member of that team.
func (c *Client) TeamRole(ctx context.Context, token, teamID string) (idv1.GroupRole, bool, error) {
	if teamID == "" {
		return idv1.GroupRole_GROUP_ROLE_UNSPECIFIED, false, nil
	}
	resp, err := c.GetMyGroups(ctx, token)
	if err != nil {
		return idv1.GroupRole_GROUP_ROLE_UNSPECIFIED, false, err
	}

	var target *idv1.Team
	for _, t := range resp.GetTeams() {
		if t.GetId() == teamID {
			target = t
			break
		}
	}
	if target == nil {
		return idv1.GroupRole_GROUP_ROLE_UNSPECIFIED, false, nil
	}

	userID := c.userIDFunc(token)
	if userID != "" {
		for _, m := range target.GetMembers() {
			if m.GetUserId() == userID {
				return m.GetRole(), true, nil
			}
		}
		if target.GetOwnerId() == userID {
			return idv1.GroupRole_GROUP_ROLE_OWNER, true, nil
		}
	} else if len(target.GetMembers()) == 1 {
		return target.GetMembers()[0].GetRole(), true, nil
	}

	return idv1.GroupRole_GROUP_ROLE_UNSPECIFIED, true, nil
}

func cloneGroupsResponse(resp *idv1.GetMyGroupsResponse) *idv1.GetMyGroupsResponse {
	if resp == nil {
		return &idv1.GetMyGroupsResponse{}
	}
	return proto.Clone(resp).(*idv1.GetMyGroupsResponse)
}

func defaultKeyFunc(token string) string {
	if sub := extractJWTSub(token); sub != "" {
		return sub
	}
	return token
}

func extractJWTSub(token string) string {
	tok := strings.TrimSpace(token)
	if len(tok) > 7 && strings.EqualFold(tok[:7], "Bearer ") {
		tok = strings.TrimSpace(tok[7:])
	}
	parts := strings.Split(tok, ".")
	if len(parts) != 3 {
		return ""
	}
	payload, err := base64.RawURLEncoding.DecodeString(parts[1])
	if err != nil {
		return ""
	}
	var claims struct {
		Sub string `json:"sub"`
	}
	if err := json.Unmarshal(payload, &claims); err != nil {
		return ""
	}
	return claims.Sub
}
