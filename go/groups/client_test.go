package groups

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"errors"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/metadata"
)

type fakeGroupsServiceClient struct {
	idv1.GroupsServiceClient
	mu       sync.Mutex
	calls    atomic.Int32
	lastAuth string
	resp     *idv1.GetMyGroupsResponse
	err      error
}

func (f *fakeGroupsServiceClient) GetMyGroups(ctx context.Context, _ *idv1.GetMyGroupsRequest, _ ...grpc.CallOption) (*idv1.GetMyGroupsResponse, error) {
	f.calls.Add(1)
	if md, ok := metadata.FromOutgoingContext(ctx); ok {
		if vals := md.Get("authorization"); len(vals) > 0 {
			f.mu.Lock()
			f.lastAuth = vals[0]
			f.mu.Unlock()
		}
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.err != nil {
		return nil, f.err
	}
	return f.resp, nil
}

func makeFakeJWT(sub string) string {
	header := base64.RawURLEncoding.EncodeToString([]byte(`{"alg":"EdDSA","typ":"JWT"}`))
	b, _ := json.Marshal(map[string]string{"sub": sub})
	payload := base64.RawURLEncoding.EncodeToString(b)
	return header + "." + payload + ".sig"
}

func TestWithBearerToken(t *testing.T) {
	ctx := WithBearerToken(context.Background(), "my-token")
	md, ok := metadata.FromOutgoingContext(ctx)
	if !ok {
		t.Fatal("expected outgoing metadata")
	}
	if got := md.Get("authorization"); len(got) != 1 || got[0] != "Bearer my-token" {
		t.Fatalf("unexpected authorization header: %v", got)
	}

	// Already prefixed with Bearer should not double-prefix.
	ctx2 := WithBearerToken(context.Background(), "Bearer already-prefixed")
	md2, _ := metadata.FromOutgoingContext(ctx2)
	if got := md2.Get("authorization"); len(got) != 1 || got[0] != "Bearer already-prefixed" {
		t.Fatalf("unexpected authorization header for prefixed token: %v", got)
	}

	// Empty token returns unchanged context.
	ctx3 := WithBearerToken(context.Background(), "   ")
	if _, ok := metadata.FromOutgoingContext(ctx3); ok {
		t.Fatal("expected no metadata for empty token")
	}
}

func TestGetMyGroupsCachingAndExpiration(t *testing.T) {
	now := time.Date(2026, 1, 1, 12, 0, 0, 0, time.UTC)
	fake := &fakeGroupsServiceClient{
		resp: &idv1.GetMyGroupsResponse{
			Family: &idv1.Family{Id: "fam-1", Name: "Smiths"},
			Teams: []*idv1.Team{
				{Id: "team-1", Name: "Core"},
			},
		},
	}

	client := NewClient(fake,
		WithTTL(30*time.Second),
		WithClock(func() time.Time { return now }),
	)

	tok := makeFakeJWT("user-1")

	resp1, err := client.GetMyGroups(context.Background(), tok)
	if err != nil {
		t.Fatalf("GetMyGroups failed: %v", err)
	}
	if resp1.GetFamily().GetId() != "fam-1" {
		t.Fatalf("expected fam-1, got %q", resp1.GetFamily().GetId())
	}
	if fake.calls.Load() != 1 {
		t.Fatalf("expected 1 RPC call, got %d", fake.calls.Load())
	}
	if fake.lastAuth != "Bearer "+tok {
		t.Fatalf("expected bearer token propagation, got %q", fake.lastAuth)
	}

	// Mutating returned response must not corrupt cache.
	resp1.Family.Id = "mutated"

	// Within TTL: served from cache.
	now = now.Add(29 * time.Second)
	resp2, err := client.GetMyGroups(context.Background(), tok)
	if err != nil {
		t.Fatalf("second GetMyGroups failed: %v", err)
	}
	if fake.calls.Load() != 1 {
		t.Fatalf("expected cache hit (1 RPC call), got %d", fake.calls.Load())
	}
	if resp2.GetFamily().GetId() != "fam-1" {
		t.Fatalf("cache was mutated: got %q", resp2.GetFamily().GetId())
	}

	// Past TTL: re-fetches from RPC.
	now = now.Add(2 * time.Second)
	if _, err := client.GetMyGroups(context.Background(), tok); err != nil {
		t.Fatalf("third GetMyGroups failed: %v", err)
	}
	if fake.calls.Load() != 2 {
		t.Fatalf("expected 2 RPC calls after TTL expiry, got %d", fake.calls.Load())
	}
}

func TestInvalidateAndInvalidateAll(t *testing.T) {
	fake := &fakeGroupsServiceClient{
		resp: &idv1.GetMyGroupsResponse{
			Family: &idv1.Family{Id: "fam-1"},
		},
	}
	client := NewClient(fake, WithTTL(time.Minute))

	tok1 := makeFakeJWT("user-1")
	tok2 := makeFakeJWT("user-2")

	_, _ = client.GetMyGroups(context.Background(), tok1)
	_, _ = client.GetMyGroups(context.Background(), tok2)
	if fake.calls.Load() != 2 {
		t.Fatalf("expected 2 calls, got %d", fake.calls.Load())
	}

	// Invalidate user-1 by sub claim.
	client.Invalidate("user-1")
	_, _ = client.GetMyGroups(context.Background(), tok1)
	_, _ = client.GetMyGroups(context.Background(), tok2)
	if fake.calls.Load() != 3 {
		t.Fatalf("expected 3 calls after invalidating user-1, got %d", fake.calls.Load())
	}

	// InvalidateAll clears remaining entries.
	client.InvalidateAll()
	_, _ = client.GetMyGroups(context.Background(), tok1)
	_, _ = client.GetMyGroups(context.Background(), tok2)
	if fake.calls.Load() != 5 {
		t.Fatalf("expected 5 calls after InvalidateAll, got %d", fake.calls.Load())
	}
}

func TestIsInFamilyAndTeamRole(t *testing.T) {
	fake := &fakeGroupsServiceClient{
		resp: &idv1.GetMyGroupsResponse{
			Family: &idv1.Family{Id: "fam-42", Name: "Home"},
			Teams: []*idv1.Team{
				{
					Id:      "team-eng",
					OwnerId: "user-owner",
					Members: []*idv1.GroupMember{
						{UserId: "user-owner", Role: idv1.GroupRole_GROUP_ROLE_OWNER},
						{UserId: "user-admin", Role: idv1.GroupRole_GROUP_ROLE_ADMIN},
					},
				},
				{
					Id:      "team-owner-only",
					OwnerId: "user-admin",
				},
			},
		},
	}
	client := NewClient(fake, WithTTL(time.Minute))
	tok := makeFakeJWT("user-admin")

	ok, err := client.IsInFamily(context.Background(), tok, "fam-42")
	if err != nil || !ok {
		t.Fatalf("expected IsInFamily=true, got ok=%v err=%v", ok, err)
	}
	ok, err = client.IsInFamily(context.Background(), tok, "fam-other")
	if err != nil || ok {
		t.Fatalf("expected IsInFamily=false, got ok=%v err=%v", ok, err)
	}
	ok, err = client.IsInFamily(context.Background(), tok, "")
	if err != nil || ok {
		t.Fatalf("expected IsInFamily=false for empty ID, got ok=%v err=%v", ok, err)
	}

	role, member, err := client.TeamRole(context.Background(), tok, "team-eng")
	if err != nil || !member || role != idv1.GroupRole_GROUP_ROLE_ADMIN {
		t.Fatalf("expected ADMIN, got role=%v member=%v err=%v", role, member, err)
	}

	role, member, err = client.TeamRole(context.Background(), tok, "team-owner-only")
	if err != nil || !member || role != idv1.GroupRole_GROUP_ROLE_OWNER {
		t.Fatalf("expected OWNER fallback, got role=%v member=%v err=%v", role, member, err)
	}

	role, member, err = client.TeamRole(context.Background(), tok, "team-missing")
	if err != nil || member || role != idv1.GroupRole_GROUP_ROLE_UNSPECIFIED {
		t.Fatalf("expected not member, got role=%v member=%v err=%v", role, member, err)
	}
}

func TestErrorAndNilClient(t *testing.T) {
	nilClient := NewClient(nil)
	if _, err := nilClient.GetMyGroups(context.Background(), "tok"); !errors.Is(err, ErrNilClient) {
		t.Fatalf("expected ErrNilClient, got %v", err)
	}

	wantErr := errors.New("rpc boom")
	fake := &fakeGroupsServiceClient{err: wantErr}
	client := NewClient(fake)
	if _, err := client.GetMyGroups(context.Background(), "tok"); !errors.Is(err, wantErr) {
		t.Fatalf("expected %v, got %v", wantErr, err)
	}
	if _, err := client.IsInFamily(context.Background(), "tok", "fam-1"); !errors.Is(err, wantErr) {
		t.Fatalf("expected %v, got %v", wantErr, err)
	}
	if _, _, err := client.TeamRole(context.Background(), "tok", "team-1"); !errors.Is(err, wantErr) {
		t.Fatalf("expected %v, got %v", wantErr, err)
	}
}

func TestConcurrentAccess(t *testing.T) {
	fake := &fakeGroupsServiceClient{
		resp: &idv1.GetMyGroupsResponse{
			Family: &idv1.Family{Id: "fam-1"},
			Teams: []*idv1.Team{
				{
					Id:      "team-1",
					Members: []*idv1.GroupMember{{UserId: "u1", Role: idv1.GroupRole_GROUP_ROLE_MEMBER}},
				},
			},
		},
	}
	client := NewClient(fake, WithTTL(time.Minute))
	tok := makeFakeJWT("u1")

	var wg sync.WaitGroup
	for i := 0; i < 16; i++ {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			for j := 0; j < 25; j++ {
				if _, err := client.IsInFamily(context.Background(), tok, "fam-1"); err != nil {
					t.Errorf("IsInFamily error: %v", err)
				}
				if _, _, err := client.TeamRole(context.Background(), tok, "team-1"); err != nil {
					t.Errorf("TeamRole error: %v", err)
				}
				if id%4 == 0 && j%10 == 0 {
					client.Invalidate("u1")
				}
			}
		}(i)
	}
	wg.Wait()
}
