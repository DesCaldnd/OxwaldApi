package auth_test

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"

	"github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	oxwaldtesting "github.com/DesCaldnd/OxwaldApi/go/testing"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
	"google.golang.org/protobuf/types/known/timestamppb"
)

func TestTypesAndContextHelpers(t *testing.T) {
	if got := auth.ParseAppTier("APP_TIER_ECOSYSTEM"); got != auth.TierEcosystem {
		t.Fatalf("ParseAppTier(APP_TIER_ECOSYSTEM) = %q, want %q", got, auth.TierEcosystem)
	}
	if got := auth.ParseAppTier("external"); got != auth.TierExternal {
		t.Fatalf("ParseAppTier(external) = %q, want %q", got, auth.TierExternal)
	}
	if got := auth.ParseAppTier("unknown"); got != "" {
		t.Fatalf("ParseAppTier(unknown) = %q, want empty", got)
	}

	if got := auth.ParseRole("GROUP_ROLE_OWNER"); got != auth.RoleOwner {
		t.Fatalf("ParseRole(GROUP_ROLE_OWNER) = %q, want %q", got, auth.RoleOwner)
	}
	if got := auth.ParseRole("admin"); got != auth.RoleAdmin {
		t.Fatalf("ParseRole(admin) = %q, want %q", got, auth.RoleAdmin)
	}
	if got := auth.ParseRole("member"); got != auth.RoleMember {
		t.Fatalf("ParseRole(member) = %q, want %q", got, auth.RoleMember)
	}
	if got := auth.ParseRole("guest"); got != auth.RoleGuest {
		t.Fatalf("ParseRole(guest) = %q, want %q", got, auth.RoleGuest)
	}

	var nilP *auth.AuthPrincipal
	if nilP.HasScope("openid") || nilP.IsEcosystem() {
		t.Fatalf("nil principal should return false for HasScope/IsEcosystem")
	}
	if _, ok := nilP.TeamRole("team-1"); ok {
		t.Fatalf("nil principal should return ok=false for TeamRole")
	}

	p := oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithTier(auth.TierEcosystem),
		oxwaldtesting.WithTeam("team-alpha", auth.RoleAdmin),
		oxwaldtesting.WithScopes("openid", "food:write"),
	)
	if !p.IsEcosystem() {
		t.Fatalf("expected IsEcosystem=true")
	}
	if !p.HasScope("food:write") || p.HasScope("pulse:read") || p.HasScope("") {
		t.Fatalf("unexpected HasScope results")
	}
	role, ok := p.TeamRole("team-alpha")
	if !ok || role != auth.RoleAdmin {
		t.Fatalf("TeamRole(team-alpha) = (%q, %v), want (ADMIN, true)", role, ok)
	}
	if _, ok := p.TeamRole("missing"); ok {
		t.Fatalf("expected missing team to return false")
	}

	if _, ok := auth.FromContext(context.Background()); ok {
		t.Fatalf("expected no principal in empty context")
	}
	ctx := auth.WithPrincipal(context.Background(), p)
	got, ok := auth.FromContext(ctx)
	if !ok || got.UserID != p.UserID {
		t.Fatalf("FromContext returned (%v, %v), want UserID=%q", got, ok, p.UserID)
	}
}

func TestJWKSProviderFetchCacheFallbackRotationAndRateLimit(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS()
	defer fake.Close()

	now := time.Date(2026, 6, 1, 12, 0, 0, 0, time.UTC)
	var mu sync.Mutex
	clock := func() time.Time {
		mu.Lock()
		defer mu.Unlock()
		return now
	}
	advance := func(d time.Duration) {
		mu.Lock()
		now = now.Add(d)
		mu.Unlock()
	}

	provider := auth.NewJWKSProvider(
		fake.URL(),
		auth.WithRefreshInterval(0), // disable periodic loop for deterministic assertions
		auth.WithMinRefreshCooldown(10*time.Second),
		auth.WithClock(clock),
	)
	defer provider.Close()

	ctx := context.Background()
	if err := provider.Start(ctx); err != nil {
		t.Fatalf("Start failed: %v", err)
	}
	if got := fake.RequestCount(); got != 1 {
		t.Fatalf("RequestCount = %d, want 1", got)
	}

	// Cache hit should not hit the HTTP endpoint.
	kid1 := fake.ActiveKid()
	if _, err := provider.GetKey(ctx, kid1); err != nil {
		t.Fatalf("GetKey(%q) failed: %v", kid1, err)
	}
	// Empty kid should also resolve when single key is cached.
	if _, err := provider.GetKey(ctx, ""); err != nil {
		t.Fatalf("GetKey(\"\") failed: %v", err)
	}
	if got := fake.RequestCount(); got != 1 {
		t.Fatalf("RequestCount after cache hit = %d, want 1", got)
	}

	// Outage fallback: endpoint returns 503, cached key remains usable.
	fake.SetUnavailable(true)
	if err := provider.Refresh(ctx); err == nil {
		t.Fatalf("expected Refresh to fail when endpoint is 503")
	}
	if _, err := provider.GetKey(ctx, kid1); err != nil {
		t.Fatalf("cached key should still be available during outage: %v", err)
	}
	fake.SetUnavailable(false)

	// Key rotation + rate-limiting: within cooldown, miss does NOT trigger HTTP fetch.
	kid2 := fake.RotateKey()
	reqBefore := fake.RequestCount()
	if _, err := provider.GetKey(ctx, kid2); !errors.Is(err, auth.ErrKeyNotFound) {
		t.Fatalf("expected ErrKeyNotFound during cooldown, got %v", err)
	}
	if fake.RequestCount() != reqBefore {
		t.Fatalf("expected rate-limited miss not to hit HTTP endpoint")
	}

	// Advance clock past cooldown -> kid miss triggers refresh and finds new key.
	advance(11 * time.Second)
	if _, err := provider.GetKey(ctx, kid2); err != nil {
		t.Fatalf("GetKey(%q) after cooldown failed: %v", kid2, err)
	}
	if fake.RequestCount() != reqBefore+1 {
		t.Fatalf("expected exactly one refresh after cooldown, got %d", fake.RequestCount()-reqBefore)
	}
}

func TestJWKSProviderBackgroundRefresh(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS()
	defer fake.Close()

	provider := auth.NewJWKSProvider(
		fake.URL(),
		auth.WithRefreshInterval(25*time.Millisecond),
		auth.WithMinRefreshCooldown(time.Hour), // ensure only background loop refreshes
	)
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()

	if err := provider.Start(ctx); err != nil {
		t.Fatalf("Start failed: %v", err)
	}
	defer provider.Close()

	kid2 := fake.RotateKey()
	deadline := time.Now().Add(2 * time.Second)
	for time.Now().Before(deadline) {
		if _, err := provider.GetKey(ctx, kid2); err == nil {
			return
		}
		time.Sleep(15 * time.Millisecond)
	}
	t.Fatalf("background refresh did not load rotated key %q in time", kid2)
}

func TestVerifierAlgorithmsAndClaims(t *testing.T) {
	algs := []oxwaldtesting.KeyAlgorithm{
		oxwaldtesting.AlgEdDSA,
		oxwaldtesting.AlgRS256,
		oxwaldtesting.AlgES256,
	}

	for _, alg := range algs {
		t.Run(string(alg), func(t *testing.T) {
			fake := oxwaldtesting.NewFakeJWKS(oxwaldtesting.WithFakeAlgorithm(alg))
			defer fake.Close()

			provider := auth.NewJWKSProvider(fake.URL(), auth.WithRefreshInterval(0))
			if err := provider.Refresh(context.Background()); err != nil {
				t.Fatalf("Refresh failed: %v", err)
			}

			verifier := auth.NewVerifier(provider, auth.WithIssuer(fake.Issuer()))
			want := oxwaldtesting.NewTestPrincipal(
				oxwaldtesting.WithUserID("u-42"),
				oxwaldtesting.WithDeviceID("d-99"),
				oxwaldtesting.WithSessionID("s-77"),
				oxwaldtesting.WithAppID("oxwald.food"),
				oxwaldtesting.WithTier(auth.TierEcosystem),
				oxwaldtesting.WithEmail("chef@oxwald.ru"),
				oxwaldtesting.WithFamilyID("fam-1"),
				oxwaldtesting.WithTeam("team-1", auth.RoleOwner),
				oxwaldtesting.WithScopes("openid", "food:write", "pulse:write"),
			)

			tok, err := fake.SignToken(want, 15*time.Minute)
			if err != nil {
				t.Fatalf("SignToken failed: %v", err)
			}

			got, err := verifier.Verify(context.Background(), tok)
			if err != nil {
				t.Fatalf("Verify failed: %v", err)
			}
			if got.UserID != want.UserID || got.DeviceID != want.DeviceID || got.SessionID != want.SessionID {
				t.Fatalf("identity mismatch: got %+v, want %+v", got, want)
			}
			if got.AppID != want.AppID || got.AppTier != want.AppTier || got.Email != want.Email || got.FamilyID != want.FamilyID {
				t.Fatalf("claims mismatch: got %+v, want %+v", got, want)
			}
			if role, ok := got.TeamRole("team-1"); !ok || role != auth.RoleOwner {
				t.Fatalf("TeamRole(team-1) = (%q, %v), want (OWNER, true)", role, ok)
			}
			if !got.HasScope("food:write") || !got.HasScope("pulse:write") {
				t.Fatalf("missing expected scopes: %v", got.Scopes)
			}
		})
	}
}

func TestVerifierFailureCases(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS()
	defer fake.Close()

	provider := auth.NewJWKSProvider(fake.URL(), auth.WithRefreshInterval(0))
	if err := provider.Refresh(context.Background()); err != nil {
		t.Fatalf("Refresh failed: %v", err)
	}

	verifier := auth.NewVerifier(
		provider,
		auth.WithIssuer(fake.Issuer()),
		auth.WithAudience("oxwald.food"),
		auth.WithClockSkew(5*time.Second),
	)

	ctx := context.Background()
	now := time.Now()

	// Empty / malformed token.
	if _, err := verifier.Verify(ctx, ""); !errors.Is(err, auth.ErrMissingToken) {
		t.Fatalf("empty token: got %v, want ErrMissingToken", err)
	}
	if _, err := verifier.Verify(ctx, "not.a.valid.jwt.token"); !errors.Is(err, auth.ErrInvalidToken) {
		t.Fatalf("malformed token: got %v, want ErrInvalidToken", err)
	}

	// alg=none must be rejected.
	noneHdr := base64.RawURLEncoding.EncodeToString([]byte(`{"alg":"none","typ":"JWT"}`))
	nonePay := base64.RawURLEncoding.EncodeToString([]byte(`{"sub":"u1","exp":9999999999}`))
	if _, err := verifier.Verify(ctx, noneHdr+"."+nonePay+"."); !errors.Is(err, auth.ErrInvalidToken) {
		t.Fatalf("alg=none: got %v, want ErrInvalidToken", err)
	}

	// Expired token.
	expTok, _ := fake.SignTokenWithClaims(map[string]any{
		"iss": fake.Issuer(),
		"sub": "u-1",
		"aud": "oxwald.food",
		"exp": now.Add(-time.Minute).Unix(),
	})
	if _, err := verifier.Verify(ctx, expTok); !errors.Is(err, auth.ErrTokenExpired) {
		t.Fatalf("expired token: got %v, want ErrTokenExpired", err)
	}

	// Future nbf token.
	nbfTok, _ := fake.SignTokenWithClaims(map[string]any{
		"iss": fake.Issuer(),
		"sub": "u-1",
		"aud": "oxwald.food",
		"nbf": now.Add(time.Minute).Unix(),
		"exp": now.Add(10 * time.Minute).Unix(),
	})
	if _, err := verifier.Verify(ctx, nbfTok); !errors.Is(err, auth.ErrTokenNotYetValid) {
		t.Fatalf("nbf token: got %v, want ErrTokenNotYetValid", err)
	}

	// Bad issuer.
	badIssTok, _ := fake.SignTokenWithClaims(map[string]any{
		"iss": "https://evil.example.com",
		"sub": "u-1",
		"aud": "oxwald.food",
		"exp": now.Add(10 * time.Minute).Unix(),
	})
	if _, err := verifier.Verify(ctx, badIssTok); !errors.Is(err, auth.ErrInvalidIssuer) {
		t.Fatalf("bad issuer: got %v, want ErrInvalidIssuer", err)
	}

	// Bad audience.
	badAudTok, _ := fake.SignTokenWithClaims(map[string]any{
		"iss": fake.Issuer(),
		"sub": "u-1",
		"aud": []string{"oxwald.other"},
		"exp": now.Add(10 * time.Minute).Unix(),
	})
	if _, err := verifier.Verify(ctx, badAudTok); !errors.Is(err, auth.ErrInvalidAudience) {
		t.Fatalf("bad audience: got %v, want ErrInvalidAudience", err)
	}

	// Good audience array + tampered signature.
	goodTok, _ := fake.SignTokenWithClaims(map[string]any{
		"iss": fake.Issuer(),
		"sub": "u-1",
		"aud": []string{"oxwald.other", "oxwald.food"},
		"exp": now.Add(10 * time.Minute).Unix(),
	})
	if _, err := verifier.Verify(ctx, goodTok); err != nil {
		t.Fatalf("expected valid audience array token to succeed: %v", err)
	}
	parts := strings.Split(goodTok, ".")
	tampered := parts[0] + "." + parts[1] + "." + base64.RawURLEncoding.EncodeToString(make([]byte, 64))
	if _, err := verifier.Verify(ctx, tampered); !errors.Is(err, auth.ErrInvalidSignature) {
		t.Fatalf("tampered sig: got %v, want ErrInvalidSignature", err)
	}
}

func TestRevocationCacheAndStreamReconnect(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS()
	defer fake.Close()

	provider := auth.NewJWKSProvider(fake.URL(), auth.WithRefreshInterval(0))
	if err := provider.Refresh(context.Background()); err != nil {
		t.Fatalf("Refresh failed: %v", err)
	}

	var groupEvents atomic.Int32
	cache := auth.NewRevocationCache(
		auth.WithRevocationTTL(5*time.Minute),
		auth.WithOnRevocation(func(ev *idv1.RevocationEvent) {
			if ev.GetKind() == idv1.RevocationKind_REVOCATION_KIND_GROUP_MEMBERSHIP {
				groupEvents.Add(1)
			}
		}),
	)
	verifier := auth.NewVerifier(provider, auth.WithRevocationCache(cache))

	stream := oxwaldtesting.NewFakeRevocationStream()
	defer stream.Close()

	watchCtx, cancelWatch := context.WithCancel(context.Background())
	watchDone := make(chan error, 1)
	go func() {
		watchDone <- cache.WatchRevocations(
			watchCtx,
			stream,
			auth.WithWatchAppID("oxwald.food"),
			auth.WithWatchBackoff(10*time.Millisecond, 40*time.Millisecond),
			auth.WithWatchCleanupInterval(50*time.Millisecond),
		)
	}()

	waitCtx, cancelWait := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancelWait()
	if err := stream.WaitConnected(waitCtx, 1); err != nil {
		t.Fatalf("WaitConnected(1) failed: %v", err)
	}

	// Token initially valid.
	p1 := oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-1"),
		oxwaldtesting.WithDeviceID("dev-1"),
		oxwaldtesting.WithSessionID("sess-1"),
	)
	tok1, _ := fake.SignToken(p1, 15*time.Minute)
	if _, err := verifier.Verify(context.Background(), tok1); err != nil {
		t.Fatalf("tok1 should be valid before revocation: %v", err)
	}

	// Push device revocation and verify immediate rejection (< 2s).
	stream.Send(&idv1.RevocationEvent{
		EventId:   "ev-1",
		Kind:      idv1.RevocationKind_REVOCATION_KIND_DEVICE,
		DeviceId:  "dev-1",
		RevokedAt: timestamppb.Now(),
	})

	deadline := time.Now().Add(time.Second)
	for {
		_, err := verifier.Verify(context.Background(), tok1)
		if errors.Is(err, auth.ErrRevoked) {
			break
		}
		if time.Now().After(deadline) {
			t.Fatalf("tok1 was not revoked in time; last err=%v", err)
		}
		time.Sleep(10 * time.Millisecond)
	}

	// Simulate stream disconnect -> verify automatic reconnect.
	stream.DropStream(io.EOF)
	if err := stream.WaitConnected(waitCtx, 2); err != nil {
		t.Fatalf("WaitConnected(2) after drop failed: %v", err)
	}

	// Push session revocation and group membership event on reconnected stream.
	p2 := oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-2"),
		oxwaldtesting.WithDeviceID("dev-2"),
		oxwaldtesting.WithSessionID("sess-2"),
	)
	tok2, _ := fake.SignToken(p2, 15*time.Minute)
	stream.Send(&idv1.RevocationEvent{
		EventId:   "ev-2",
		Kind:      idv1.RevocationKind_REVOCATION_KIND_SESSION,
		SessionId: "sess-2",
		RevokedAt: timestamppb.Now(),
	})
	stream.Send(&idv1.RevocationEvent{
		EventId:   "ev-3",
		Kind:      idv1.RevocationKind_REVOCATION_KIND_GROUP_MEMBERSHIP,
		UserId:    "u-2",
		GroupId:   "team-9",
		RevokedAt: timestamppb.Now(),
	})

	deadline = time.Now().Add(time.Second)
	for {
		_, err := verifier.Verify(context.Background(), tok2)
		if errors.Is(err, auth.ErrRevoked) && groupEvents.Load() == 1 {
			break
		}
		if time.Now().After(deadline) {
			t.Fatalf("reconnected stream events not applied in time; err=%v groupEvents=%d", err, groupEvents.Load())
		}
		time.Sleep(10 * time.Millisecond)
	}

	cancelWatch()
	if err := <-watchDone; !errors.Is(err, context.Canceled) {
		t.Fatalf("WatchRevocations returned %v, want context.Canceled", err)
	}
}

func TestRevocationCacheExpiryAndCleanup(t *testing.T) {
	now := time.Date(2026, 6, 1, 12, 0, 0, 0, time.UTC)
	cache := auth.NewRevocationCache(
		auth.WithRevocationTTL(5*time.Minute),
		auth.WithRevocationClock(func() time.Time { return now }),
	)

	cache.RevokeUser("u-1")
	cache.RevokeDevice("d-1")
	cache.RevokeSession("s-1")

	if !cache.IsRevoked("u-1", "", "") || !cache.IsRevoked("", "d-1", "") || !cache.IsRevoked("", "", "s-1") {
		t.Fatalf("expected user/device/session to be revoked")
	}

	now = now.Add(6 * time.Minute)
	if cache.IsRevoked("u-1", "d-1", "s-1") {
		t.Fatalf("expected entries to be expired")
	}
	cache.Cleanup()
}

func TestGRPCUnaryAndStreamInterceptors(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS()
	defer fake.Close()

	provider := auth.NewJWKSProvider(fake.URL(), auth.WithRefreshInterval(0))
	if err := provider.Refresh(context.Background()); err != nil {
		t.Fatalf("Refresh failed: %v", err)
	}
	verifier := auth.NewVerifier(provider)

	ecoToken, _ := fake.SignToken(oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-eco"),
		oxwaldtesting.WithTier(auth.TierEcosystem),
		oxwaldtesting.WithScopes("openid", "food:write"),
	), 10*time.Minute)

	extToken, _ := fake.SignToken(oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-ext"),
		oxwaldtesting.WithTier(auth.TierExternal),
		oxwaldtesting.WithScopes("openid", "food:write"),
	), 10*time.Minute)

	noScopeToken, _ := fake.SignToken(oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-noscope"),
		oxwaldtesting.WithTier(auth.TierEcosystem),
		oxwaldtesting.WithScopes("openid"),
	), 10*time.Minute)

	unary := auth.UnaryServerInterceptor(
		verifier,
		auth.RequireTier(auth.TierEcosystem),
		auth.RequireScope("food:write"),
		auth.SkipMethods("/grpc.health.v1.Health/Check"),
	)

	// 1. Skipped method bypasses auth.
	resp, err := unary(context.Background(), "req", &grpc.UnaryServerInfo{FullMethod: "/grpc.health.v1.Health/Check"}, func(ctx context.Context, req any) (any, error) {
		return "ok", nil
	})
	if err != nil || resp != "ok" {
		t.Fatalf("skipped method failed: resp=%v err=%v", resp, err)
	}

	// 2. Missing token -> Unauthenticated.
	_, err = unary(context.Background(), "req", &grpc.UnaryServerInfo{FullMethod: "/oxwald.food.v1.FoodService/Add"}, func(ctx context.Context, req any) (any, error) {
		return "ok", nil
	})
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("missing token code = %v, want Unauthenticated", status.Code(err))
	}

	// 3. External tier -> PermissionDenied.
	extCtx := metadata.NewIncomingContext(context.Background(), metadata.Pairs("authorization", "Bearer "+extToken))
	_, err = unary(extCtx, "req", &grpc.UnaryServerInfo{FullMethod: "/oxwald.food.v1.FoodService/Add"}, func(ctx context.Context, req any) (any, error) {
		return "ok", nil
	})
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("external tier code = %v, want PermissionDenied", status.Code(err))
	}

	// 4. Missing scope -> PermissionDenied.
	noScopeCtx := metadata.NewIncomingContext(context.Background(), metadata.Pairs("authorization", "Bearer "+noScopeToken))
	_, err = unary(noScopeCtx, "req", &grpc.UnaryServerInfo{FullMethod: "/oxwald.food.v1.FoodService/Add"}, func(ctx context.Context, req any) (any, error) {
		return "ok", nil
	})
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("missing scope code = %v, want PermissionDenied", status.Code(err))
	}

	// 5. Valid ecosystem token with scope -> succeeds with principal in context.
	ecoCtx := metadata.NewIncomingContext(context.Background(), metadata.Pairs("authorization", "Bearer "+ecoToken))
	_, err = unary(ecoCtx, "req", &grpc.UnaryServerInfo{FullMethod: "/oxwald.food.v1.FoodService/Add"}, func(ctx context.Context, req any) (any, error) {
		p, ok := auth.FromContext(ctx)
		if !ok || p.UserID != "u-eco" {
			t.Fatalf("unexpected principal in handler: %+v (ok=%v)", p, ok)
		}
		return "ok", nil
	})
	if err != nil {
		t.Fatalf("valid unary call failed: %v", err)
	}

	// 6. AllowAnonymous allows missing token, rejects invalid token.
	anonUnary := auth.UnaryServerInterceptor(verifier, auth.AllowAnonymous())
	_, err = anonUnary(context.Background(), "req", &grpc.UnaryServerInfo{FullMethod: "/public"}, func(ctx context.Context, req any) (any, error) {
		if _, ok := auth.FromContext(ctx); ok {
			t.Fatalf("expected no principal for anonymous request")
		}
		return "ok", nil
	})
	if err != nil {
		t.Fatalf("anonymous unary call failed: %v", err)
	}
	badCtx := metadata.NewIncomingContext(context.Background(), metadata.Pairs("authorization", "Bearer bad.jwt.token"))
	_, err = anonUnary(badCtx, "req", &grpc.UnaryServerInfo{FullMethod: "/public"}, func(ctx context.Context, req any) (any, error) {
		return "ok", nil
	})
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("invalid token with AllowAnonymous code = %v, want Unauthenticated", status.Code(err))
	}

	// 7. StreamServerInterceptor.
	streamInt := auth.StreamServerInterceptor(
		verifier,
		auth.RequireTier(auth.TierEcosystem),
		auth.RequireScope("food:write"),
		auth.SkipMethods("/skip/Stream"),
	)
	err = streamInt(nil, &mockServerStream{ctx: context.Background()}, &grpc.StreamServerInfo{FullMethod: "/skip/Stream"}, func(srv any, ss grpc.ServerStream) error {
		return nil
	})
	if err != nil {
		t.Fatalf("skipped stream failed: %v", err)
	}
	err = streamInt(nil, &mockServerStream{ctx: context.Background()}, &grpc.StreamServerInfo{FullMethod: "/watch"}, func(srv any, ss grpc.ServerStream) error {
		return nil
	})
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("unauthenticated stream code = %v, want Unauthenticated", status.Code(err))
	}
	err = streamInt(nil, &mockServerStream{ctx: extCtx}, &grpc.StreamServerInfo{FullMethod: "/watch"}, func(srv any, ss grpc.ServerStream) error {
		return nil
	})
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("external tier stream code = %v, want PermissionDenied", status.Code(err))
	}
	err = streamInt(nil, &mockServerStream{ctx: ecoCtx}, &grpc.StreamServerInfo{FullMethod: "/watch"}, func(srv any, ss grpc.ServerStream) error {
		p, ok := auth.FromContext(ss.Context())
		if !ok || p.UserID != "u-eco" {
			t.Fatalf("stream handler missing principal: %+v (ok=%v)", p, ok)
		}
		return nil
	})
	if err != nil {
		t.Fatalf("valid stream call failed: %v", err)
	}
}

type mockServerStream struct {
	grpc.ServerStream
	ctx context.Context
}

func (m *mockServerStream) Context() context.Context { return m.ctx }

func TestHTTPMiddleware(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS()
	defer fake.Close()

	provider := auth.NewJWKSProvider(fake.URL(), auth.WithRefreshInterval(0))
	if err := provider.Refresh(context.Background()); err != nil {
		t.Fatalf("Refresh failed: %v", err)
	}
	verifier := auth.NewVerifier(provider)

	ecoToken, _ := fake.SignToken(oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-http"),
		oxwaldtesting.WithTier(auth.TierEcosystem),
		oxwaldtesting.WithScopes("openid", "food:write"),
	), 10*time.Minute)

	extToken, _ := fake.SignToken(oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-ext"),
		oxwaldtesting.WithTier(auth.TierExternal),
		oxwaldtesting.WithScopes("openid", "food:write"),
	), 10*time.Minute)

	mw := auth.HTTPMiddleware(
		verifier,
		auth.RequireTier(auth.TierEcosystem),
		auth.RequireScope("food:write"),
		auth.SkipMethods("/healthz"),
	)

	handler := mw(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		p, ok := auth.FromContext(r.Context())
		if ok {
			w.Header().Set("X-User-ID", p.UserID)
		}
		w.WriteHeader(http.StatusOK)
	}))

	// 1. Skipped path.
	rec := httptest.NewRecorder()
	handler.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/healthz", nil))
	if rec.Code != http.StatusOK {
		t.Fatalf("/healthz status = %d, want 200", rec.Code)
	}

	// 2. Missing token -> 401 JSON.
	rec = httptest.NewRecorder()
	handler.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/items", nil))
	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("missing token status = %d, want 401", rec.Code)
	}
	var errBody map[string]string
	if err := json.Unmarshal(rec.Body.Bytes(), &errBody); err != nil || errBody["code"] != "unauthenticated" {
		t.Fatalf("unexpected 401 JSON body: %s", rec.Body.String())
	}

	// 3. External tier -> 403 JSON.
	req := httptest.NewRequest(http.MethodGet, "/api/items", nil)
	req.Header.Set("Authorization", "Bearer "+extToken)
	rec = httptest.NewRecorder()
	handler.ServeHTTP(rec, req)
	if rec.Code != http.StatusForbidden {
		t.Fatalf("external tier status = %d, want 403", rec.Code)
	}
	if err := json.Unmarshal(rec.Body.Bytes(), &errBody); err != nil || errBody["code"] != "permission_denied" {
		t.Fatalf("unexpected 403 JSON body: %s", rec.Body.String())
	}

	// 4. Valid token -> 200 with principal in context.
	req = httptest.NewRequest(http.MethodGet, "/api/items", nil)
	req.Header.Set("Authorization", "Bearer "+ecoToken)
	rec = httptest.NewRecorder()
	handler.ServeHTTP(rec, req)
	if rec.Code != http.StatusOK || rec.Header().Get("X-User-ID") != "u-http" {
		t.Fatalf("valid HTTP request failed: code=%d user=%q", rec.Code, rec.Header().Get("X-User-ID"))
	}

	// 5. AllowAnonymous HTTP middleware.
	anonHandler := auth.HTTPMiddleware(verifier, auth.AllowAnonymous())(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.WriteHeader(http.StatusOK)
	}))
	rec = httptest.NewRecorder()
	anonHandler.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/public", nil))
	if rec.Code != http.StatusOK {
		t.Fatalf("anonymous HTTP request status = %d, want 200", rec.Code)
	}
}
