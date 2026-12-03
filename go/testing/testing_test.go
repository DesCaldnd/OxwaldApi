package oxwaldtesting_test

import (
	"context"
	"testing"
	"time"

	"github.com/DesCaldnd/OxwaldApi/go/auth"
	idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
	oxwaldtesting "github.com/DesCaldnd/OxwaldApi/go/testing"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

func TestFakeJWKSAndBuilders(t *testing.T) {
	fake := oxwaldtesting.NewFakeJWKS(oxwaldtesting.WithFakeIssuer("https://test.oxwald.ru/pass"))
	defer fake.Close()

	if fake.URL() == "" || fake.Issuer() != "https://test.oxwald.ru/pass" {
		t.Fatalf("unexpected URL=%q Issuer=%q", fake.URL(), fake.Issuer())
	}

	principal := oxwaldtesting.NewTestPrincipal(
		oxwaldtesting.WithUserID("u-10"),
		oxwaldtesting.WithDeviceID("d-10"),
		oxwaldtesting.WithSessionID("s-10"),
		oxwaldtesting.WithAppID("oxwald.player"),
		oxwaldtesting.WithTier(auth.TierEcosystem),
		oxwaldtesting.WithEmail("u10@oxwald.ru"),
		oxwaldtesting.WithFamilyID("fam-10"),
		oxwaldtesting.WithTeam("team-10", auth.RoleMember),
		oxwaldtesting.WithScopes("openid", "pulse:write"),
	)

	ctx := oxwaldtesting.FakeAuthContext(context.Background(), principal)
	got, ok := auth.FromContext(ctx)
	if !ok || got.UserID != "u-10" || got.AppID != "oxwald.player" {
		t.Fatalf("FakeAuthContext returned (%+v, %v)", got, ok)
	}

	// Default principal when nil is passed to FakeAuthContext.
	defaultCtx := oxwaldtesting.FakeAuthContext(context.Background(), nil)
	if defP, ok := auth.FromContext(defaultCtx); !ok || defP.UserID == "" {
		t.Fatalf("expected default test principal, got (%+v, %v)", defP, ok)
	}

	// Verify token signing and key rotation.
	provider := auth.NewJWKSProvider(fake.URL(), auth.WithRefreshInterval(0), auth.WithMinRefreshCooldown(0))
	verifier := auth.NewVerifier(provider, auth.WithIssuer(fake.Issuer()))

	tok1, err := fake.SignToken(principal, 5*time.Minute)
	if err != nil {
		t.Fatalf("SignToken failed: %v", err)
	}
	if _, err := verifier.Verify(context.Background(), tok1); err != nil {
		t.Fatalf("Verify tok1 failed: %v", err)
	}

	oldKid := fake.ActiveKid()
	newKid := fake.RotateKey()
	if newKid == oldKid {
		t.Fatalf("RotateKey did not change kid: %q", newKid)
	}

	tok2, err := fake.SignToken(principal, 5*time.Minute)
	if err != nil {
		t.Fatalf("SignToken after rotation failed: %v", err)
	}
	if _, err := verifier.Verify(context.Background(), tok2); err != nil {
		t.Fatalf("Verify tok2 after rotation failed: %v", err)
	}
	if fake.RequestCount() < 2 {
		t.Fatalf("expected RequestCount >= 2, got %d", fake.RequestCount())
	}

	// SetUnavailable returns 503.
	fake.SetUnavailable(true)
	if err := provider.Refresh(context.Background()); err == nil {
		t.Fatalf("expected Refresh error when FakeJWKS is unavailable")
	}
	fake.SetUnavailable(false)

	// Exercise RS256 and ES256 key generation & signing.
	for _, alg := range []oxwaldtesting.KeyAlgorithm{oxwaldtesting.AlgRS256, oxwaldtesting.AlgES256} {
		fAlg := oxwaldtesting.NewFakeJWKS(oxwaldtesting.WithFakeAlgorithm(alg))
		tok, err := fAlg.SignToken(nil, time.Minute)
		if err != nil || tok == "" {
			fAlg.Close()
			t.Fatalf("SignToken(%s) failed: %v", alg, err)
		}
		fAlg.Close()
	}
}

func TestFakeRevocationStream(t *testing.T) {
	stream := oxwaldtesting.NewFakeRevocationStream()
	defer stream.Close()

	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()

	// Non-revocation RPCs return Unimplemented.
	if _, err := stream.StartQrLogin(ctx, &idv1.StartQrLoginRequest{}); status.Code(err) != codes.Unimplemented {
		t.Fatalf("StartQrLogin code = %v, want Unimplemented", status.Code(err))
	}
	if _, err := stream.PollQrLogin(ctx, &idv1.PollQrLoginRequest{}); status.Code(err) != codes.Unimplemented {
		t.Fatalf("PollQrLogin code = %v, want Unimplemented", status.Code(err))
	}
	if _, err := stream.ApproveQrLogin(ctx, &idv1.ApproveQrLoginRequest{}); status.Code(err) != codes.Unimplemented {
		t.Fatalf("ApproveQrLogin code = %v, want Unimplemented", status.Code(err))
	}
	if _, err := stream.IssueOfflinePassport(ctx, &idv1.IssueOfflinePassportRequest{}); status.Code(err) != codes.Unimplemented {
		t.Fatalf("IssueOfflinePassport code = %v, want Unimplemented", status.Code(err))
	}

	clientStream, err := stream.SubscribeRevocations(ctx, &idv1.SubscribeRevocationsRequest{AppId: "oxwald.test"})
	if err != nil {
		t.Fatalf("SubscribeRevocations failed: %v", err)
	}
	if err := stream.WaitConnected(ctx, 1); err != nil {
		t.Fatalf("WaitConnected failed: %v", err)
	}

	stream.Send(&idv1.RevocationEvent{
		EventId:  "rev-1",
		Kind:     idv1.RevocationKind_REVOCATION_KIND_DEVICE,
		DeviceId: "dev-99",
	})
	resp, err := clientStream.Recv()
	if err != nil {
		t.Fatalf("Recv failed: %v", err)
	}
	if resp.GetEvent().GetDeviceId() != "dev-99" {
		t.Fatalf("unexpected event: %+v", resp.GetEvent())
	}

	stream.DropStream(nil)
	if _, err := clientStream.Recv(); err == nil {
		t.Fatalf("expected error after DropStream")
	}
}
