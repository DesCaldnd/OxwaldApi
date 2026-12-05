# OxwaldApi

Shared Protobuf v3 / gRPC contracts, Go backend SDK, and pure-Dart client SDK for the Oxwald ecosystem (`github.com/DesCaldnd/OxwaldApi`).

## Architecture Overview

`OxwaldApi` is the single contract and integration layer shared by Oxwald identity/hub services, Go backends, and Dart/Flutter applications:

1. **Protobuf Contracts (`proto/`):** Versioned `v1` gRPC schemas (`oxwald.id.v1`, `oxwald.pulse.v1`, `oxwald.ecosystem.v1`) linted and generated with [`buf`](https://buf.build).
2. **Go SDK (`go/`):** Lightweight backend libraries for JWT/JWKS verification with live revocation streaming, Family/Team membership caching, non-blocking telemetry batching, P2P device/key discovery, and notifications/activity/actions.
3. **Pure-Dart SDK (`dart/`):** Zero-Flutter-dependency client packages for 1-click SSO & offline authentication, offline-first telemetry, zero-knowledge E2E encrypted Vault sync, declarative file-handler/intent routing, and P2P peer discovery.

All ecosystem extensibility is declarative (driven by `AppManifest`, `PulseEvent`, `ActivityCard`, and `AutomationRule`) with strict separation between `ECOSYSTEM` and `EXTERNAL` OAuth/OIDC application tiers.

## Modules

### Protobuf Contracts
| Package | Description |
|---|---|
| `proto/oxwald/id/v1` | Auth (QR login, OfflinePassport, Revocations), User profile, Groups (Family/Teams), Devices & P2P key directory, App manifests & releases, E2E Vault |
| `proto/oxwald/pulse/v1` | Telemetry batch ingest (`PulseIngestService`) and analytics queries (`PulseQueryService`) |
| `proto/oxwald/ecosystem/v1` | Unified notifications (`NotifyService`), cross-device "Continue" cards (`ActivityService`), and `Event → Action` / file-handler resolution (`ActionService`) |

### Go SDK (`github.com/DesCaldnd/OxwaldApi/go`)
| Package | Description |
|---|---|
| `go/auth` | Pure-stdlib JWT/JWKS verifier (`EdDSA`, `RS256`, `ES256`), gRPC/HTTP middleware, `ECOSYSTEM`/`EXTERNAL` tier & scope enforcement, real-time revocation cache |
| `go/groups` | Thread-safe in-memory TTL cache over `GroupsServiceClient` (`IsInFamily`, `TeamRole`) |
| `go/pulse` | Non-blocking ring-buffer telemetry batcher with RFC 9562 UUIDv7 idempotency and exponential backoff |
| `go/p2p` | Device registration, periodic heartbeats, Ed25519-verified group key bundles, auto-reconnecting peer stream |
| `go/notify` | Unified client for notifications (with cursor-resuming stream), Activity Cards, Event → Action bus, and file-handler lookup |
| `go/testing` | In-process test doubles (`FakeJWKS`, `FakeAuthContext`, `NewTestPrincipal`, `FakeRevocationStream`) |
| `go/gen` | Generated Go Protobuf and gRPC stubs |

### Pure-Dart SDK (`dart/`)

To regenerate the Dart contracts, install `protoc_plugin` 25.1.0 (dart pub global activate protoc_plugin 25.1.0) and put `protoc-gen-dart` on PATH before running `buf generate`.
| Package | Description |
|---|---|
| `dart/oxwald_auth` | 1-click Android/Desktop SSO, RFC 8252 loopback OAuth, PKCE S256, Ed25519 device-bound refresh sessions, QR login, 30-day `OfflinePassport` + `testing.dart` fakes |
| `dart/oxwald_pulse` | Offline-first disk-backed FIFO telemetry queue (10 MiB cap), UUIDv7 generator, policy-aware gRPC flusher |
| `dart/oxwald_vault` | Zero-knowledge E2E Vault sync using PBKDF2-HMAC-SHA256, ephemeral X25519 key wrapping, AES-256-GCM with AAD binding, and optimistic locking |
| `dart/oxwald_intents` | Declarative `AppManifest` file-handler matching, Share Sheet / Dropzone routing, and `Event → Action` dispatch |
| `dart/oxwald_p2p` | Device registry, Ed25519/X25519 server-signed key bundle verification, and auto-reconnecting P2P peer discovery |
| `dart/oxwald_proto` | Generated Dart Protobuf and gRPC stubs |

## Installation & Quickstart

### Go

```bash
go get github.com/DesCaldnd/OxwaldApi/go@latest
```

```go
package main

import (
	"context"
	"net/http"

	"github.com/DesCaldnd/OxwaldApi/go/auth"
)

func main() {
	ctx := context.Background()
	jwks := auth.NewJWKSProvider(auth.DefaultJWKSURL)
	_ = jwks.Start(ctx)
	defer jwks.Close()

	verifier := auth.NewVerifier(jwks)
	handler := auth.HTTPMiddleware(
		verifier,
		auth.RequireTier(auth.TierEcosystem),
	)(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		principal, _ := auth.FromContext(r.Context())
		_, _ = w.Write([]byte("hello " + principal.UserID))
	}))

	_ = http.ListenAndServe(":8080", handler)
}
```

### Dart / Flutter

Add the required package(s) from this repository in `pubspec.yaml` (using a `git` or local `path` dependency):

```yaml
dependencies:
  oxwald_auth:
    git:
      url: https://github.com/DesCaldnd/OxwaldApi.git
      path: dart/oxwald_auth
```

```dart
import 'dart:typed_data';
import 'package:oxwald_auth/oxwald_auth.dart';

Future<OxwaldAuthClient> initAuth(
  SecureStorage storage,
  Uint8List serverPassportEd25519PubKey,
  BrowserLauncher openBrowser,
) async {
  final issuer = Uri.parse('https://oxwald.ru/pass');
  final client = OxwaldAuthClient(
    config: OxwaldAuthConfig(
      issuerUri: issuer,
      clientId: 'oxwald.example',
      appId: 'oxwald.example',
    ),
    storage: storage,
    tokenClient: HttpOxwaldTokenClient(issuerUri: issuer),
    passportVerifier: OfflinePassportVerifier(
      defaultPublicKey: serverPassportEd25519PubKey,
    ),
    desktopSsoBroker: UnixSocketSsoBroker(),
    loopbackFallback: LoopbackOAuthFallback(
      authorizationEndpoint: issuer.replace(path: '${issuer.path}/authorize'),
      browserLauncher: openBrowser,
    ),
  );
  await client.restoreSession();
  return client;
}
```

## Development & Verification

Common tasks are defined in the root `Makefile`:

```bash
make gen        # Regenerate Go and Dart stubs from proto/ via buf
make lint       # Run buf lint on proto/
make breaking   # Check Protobuf breaking changes against main
make test-go    # Run Go unit tests with -race and coverage
make test-dart  # Run Dart unit tests across all packages
make test       # Run both Go and Dart test suites
make coverage   # Generate Go and Dart test coverage reports
make clean      # Remove coverage and build artifacts
```

## For AI Coding Agents

This repository maintains a hierarchical set of concise `AGENTS.md` guides covering exact public APIs, minimal copy-paste examples, invariants, extension points, and test commands:

- Start at the root [`AGENTS.md`](AGENTS.md) for the complete module map and package selection guide.
- Read only the local `AGENTS.md` inside the specific package you are integrating (for example [`go/auth/AGENTS.md`](go/auth/AGENTS.md) or [`dart/oxwald_vault/AGENTS.md`](dart/oxwald_vault/AGENTS.md)).
