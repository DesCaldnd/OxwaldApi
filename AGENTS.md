# `OxwaldApi` — Root Agent Guide

## 1. Purpose
`github.com/DesCaldnd/OxwaldApi` is the shared contract and SDK repository for the Oxwald ecosystem. It provides versioned Protobuf v3 / gRPC contracts (`proto/`), a Go backend SDK (`go/`), and a pure-Dart client SDK (`dart/`).

**How to use this repository as an agent:** Do not scan the entire codebase. Identify the module you need in the map below and read only its local `AGENTS.md` (60–110 lines each).

## 2. Choosing Go vs. Dart Packages
- **Building a Go backend or worker service?** Use `github.com/DesCaldnd/OxwaldApi/go/...`:
  - Verify user/service JWTs & enforce `ECOSYSTEM`/`EXTERNAL` tiers or scopes → `go/auth`
  - Check Family or Team membership with TTL caching → `go/groups`
  - Send non-blocking backend telemetry batches → `go/pulse`
  - Register devices/workers, verify signed peer key bundles, or watch P2P peers → `go/p2p`
  - Push notifications, manage "Continue" `ActivityCard`s, or emit `Event -> Action` events → `go/notify`
- **Building a Flutter or pure-Dart client app (Android, Linux, Windows, macOS, CLI)?** Use `dart/oxwald_*`:
  - 1-click SSO, loopback OAuth, PKCE, QR login, and 30-day `OfflinePassport` → `dart/oxwald_auth`
  - Offline-first telemetry queue with UUIDv7 idempotency → `dart/oxwald_pulse`
  - Zero-knowledge E2E encrypted settings & backup sync (AES-256-GCM + X25519) → `dart/oxwald_vault`
  - Declarative file-handler routing, Share Sheet / Dropzone, and `Event -> Action` dispatch → `dart/oxwald_intents`
  - Device registration, signed group key verification, and P2P peer discovery → `dart/oxwald_p2p`

## 3. Repository & Module Map

| Path | Role | Agent Guide |
|---|---|---|
| `proto/` | Protobuf v3 contracts (`oxwald.id.v1`, `oxwald.pulse.v1`, `oxwald.ecosystem.v1`) | [`proto/AGENTS.md`](proto/AGENTS.md) |
| `go/auth/` | JWT/JWKS verification, gRPC/HTTP middleware, tier/scope checks, revocation stream | [`go/auth/AGENTS.md`](go/auth/AGENTS.md) |
| `go/groups/` | Thread-safe TTL cache for Family & Team membership | [`go/groups/AGENTS.md`](go/groups/AGENTS.md) |
| `go/pulse/` | Non-blocking ring-buffer telemetry batch sender with UUIDv7 | [`go/pulse/AGENTS.md`](go/pulse/AGENTS.md) |
| `go/p2p/` | Device registry, heartbeats, Ed25519/X25519 key bundle verification, peer stream | [`go/p2p/AGENTS.md`](go/p2p/AGENTS.md) |
| `go/notify/` | Notifications, Activity Cards, Event → Action bus, file handler lookup | [`go/notify/AGENTS.md`](go/notify/AGENTS.md) |
| `go/testing/` | Downstream test fakes (`FakeJWKS`, `FakeAuthContext`, `FakeRevocationStream`) | See [`go/auth/AGENTS.md`](go/auth/AGENTS.md) |
| `go/gen/` | Generated Go Protobuf/gRPC stubs (**do not edit manually**) | See [`proto/AGENTS.md`](proto/AGENTS.md) |
| `dart/oxwald_auth/` | 1-click Android/Desktop SSO, loopback OAuth, QR login, `OfflinePassport` | [`dart/oxwald_auth/AGENTS.md`](dart/oxwald_auth/AGENTS.md) |
| `dart/oxwald_pulse/` | Offline-first disk-backed FIFO telemetry queue & gRPC flusher | [`dart/oxwald_pulse/AGENTS.md`](dart/oxwald_pulse/AGENTS.md) |
| `dart/oxwald_vault/` | E2E encrypted Vault sync (PBKDF2, X25519, AES-256-GCM, optimistic locking) | [`dart/oxwald_vault/AGENTS.md`](dart/oxwald_vault/AGENTS.md) |
| `dart/oxwald_intents/` | Declarative `AppManifest` file-handler routing, Dropzone & action dispatch | [`dart/oxwald_intents/AGENTS.md`](dart/oxwald_intents/AGENTS.md) |
| `dart/oxwald_p2p/` | Device registry, server-signed group key verification & P2P peer stream | [`dart/oxwald_p2p/AGENTS.md`](dart/oxwald_p2p/AGENTS.md) |
| `dart/oxwald_proto/` | Generated Dart Protobuf/gRPC stubs (**do not edit manually**) | See [`proto/AGENTS.md`](proto/AGENTS.md) |

## 4. Protobuf Generation & Linting
All code generation is managed by `buf` (`buf.yaml`, `buf.gen.yaml`) and exposed via `Makefile`:

```bash
make lint       # Validate Buf STANDARD lint rules on proto/
make breaking   # Check FILE-level backwards compatibility against main
make gen        # Regenerate go/gen/ and dart/oxwald_proto/lib/src/generated/
```

## 5. Testing & Mock Entry Points
Run the full test suite from the repository root (no external server or network required):

```bash
make test       # Runs make test-go and make test-dart
make test-go    # cd go && go test -race -cover ./...
make test-dart  # Runs `dart test` in each dart/oxwald_* package with tests
make coverage   # Generates Go and Dart coverage reports
```

Downstream services and apps should test against the provided in-process fakes:
- **Go:** `github.com/DesCaldnd/OxwaldApi/go/testing` (`oxwaldtesting.NewFakeJWKS`, `FakeAuthContext`, `NewTestPrincipal`, `NewFakeRevocationStream`).
- **Dart:** `package:oxwald_auth/testing.dart` (`FakeOxwaldAuth`, `FakeOfflinePassportSigner`, `InMemorySecureStorage`) and transport/platform interfaces in each Dart package (`PulseTransport`, `VaultTransport`, `P2PTransport`, `InMemoryInstalledAppChecker`, `MockIntentLauncher`).

## 6. Invariants & Public-Repository Rules
- **Public repository:** Never commit internal server hostnames, private infrastructure topology, hardware details, secrets, or private service lists to code, comments, tests, or documentation.
- **Pure Dart SDK:** Every package under `dart/` must remain pure Dart with zero dependency on the Flutter SDK; platform integrations (Android Intent/Keystore, FileProvider, system browser, Named Pipes) are injected through interfaces.
- **Never edit generated files:** Modify `proto/` contracts and re-run `make gen` instead of editing `go/gen/` or `dart/oxwald_proto/lib/src/generated/`.
- **Declarative extensibility:** Never hardcode application-specific business logic in contracts or SDKs; express app capabilities via `AppManifest`, `PulseEvent`, `ActivityCard`, and `AutomationRule`.
- **Tier isolation:** Respect `ECOSYSTEM` vs. `EXTERNAL` access boundaries; internal ecosystem APIs (Groups, P2P, Pulse, Vault, Notify/Actions) are restricted to `ECOSYSTEM`-tier tokens.
- **Keep modular `AGENTS.md` current:** Whenever a package's public API, invariants, or test command changes, update its local `AGENTS.md` (keep each file concise, 50–150 lines, with all 6 standard sections).
