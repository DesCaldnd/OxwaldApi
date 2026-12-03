# `proto/` — Oxwald Ecosystem Protobuf Contracts

## 1. Purpose
Single source of truth for all gRPC and Protobuf v3 contracts shared between Oxwald identity/hub services, Go backends, and Dart/Flutter clients. Edit files here whenever adding or evolving RPCs, then regenerate Go (`go/gen/`) and Dart (`dart/oxwald_proto/`) stubs with `make gen`.

## 2. Public API
Three versioned Protobuf packages across 11 contract files:

- **`oxwald.id.v1`** (`proto/oxwald/id/v1/`):
  - `auth.proto` — `AuthService`: `StartQrLogin`, `PollQrLogin` (stream), `ApproveQrLogin`, `IssueOfflinePassport`, `SubscribeRevocations` (stream). Enums: `AppTier`, `QrLoginState`, `RevocationKind`.
  - `user.proto` — `UserService`: `GetMyProfile`, `UpdateMyProfile`. Messages: `UserProfile`, `UserThemePreferences`.
  - `groups.proto` — `GroupsService`: `GetMyGroups`, `CreateFamily`, `CreateTeam`, `CreateInvite`, `AcceptInvite`, `UpdateMemberRole`, `RemoveMember`, `LeaveGroup`. Enums: `GroupType`, `GroupRole`.
  - `devices.proto` — `DevicesService`: `RegisterDevice`, `UpdateDeviceHeartbeat`, `ListMyDevices`, `RevokeDevice`, `ListGroupDeviceKeys`, `PublishP2PEndpoint`, `WatchGroupPeers` (stream). Enum: `DevicePlatform`.
  - `apps.proto` — `AppsService`: `ListApps`, `GetAppManifest`, `CheckUpdates`, `PublishRelease`. Messages: `AppManifest`, `AppRelease`, `FileHandler`, `PulseViewSpec`.
  - `vault.proto` — `VaultService`: `GetVaultMeta`, `UploadBlob` (client stream), `DownloadBlob` (server stream), `DeleteBlob`.
- **`oxwald.pulse.v1`** (`proto/oxwald/pulse/v1/`):
  - `ingest.proto` — `PulseIngestService`: `IngestBatch`. Message: `PulseEvent`; Enum: `MetricKind`.
  - `query.proto` — `PulseQueryService`: `QuerySummary`, `QueryTimeSeries`, `QueryAppBreakdown`, `QueryWrapped`, `GetStorageUsage`.
- **`oxwald.ecosystem.v1`** (`proto/oxwald/ecosystem/v1/`):
  - `notify.proto` — `NotifyService`: `PushNotification`, `SubscribeNotifications` (stream), `MarkRead`, `ExecuteNotificationAction`.
  - `activity.proto` — `ActivityService`: `UpsertActivityCard`, `ClearActivityCard`, `ListActiveCards`.
  - `actions.proto` — `ActionService`: `EmitEvent`, `ListMyRules`, `UpsertRule`, `ResolveFileHandler`.

## 3. Minimal Integration Example
Import the generated stubs in Go or Dart after running `make gen`:

```go
import (
    idv1 "github.com/DesCaldnd/OxwaldApi/go/gen/oxwald/id/v1"
    "google.golang.org/grpc"
)

func newAuthClient(conn *grpc.ClientConn) idv1.AuthServiceClient {
    return idv1.NewAuthServiceClient(conn)
}
```

```dart
import 'package:oxwald_proto/oxwald_proto.dart';

final event = PulseEvent(
  eventId: '01950000-0000-7000-8000-000000000001',
  appId: 'oxwald.player',
  metricKey: 'playback.duration',
  kind: MetricKind.METRIC_KIND_DURATION_SEC,
  numValue: 180.0,
);
```

## 4. Invariants and Constraints
- **Buf `STANDARD` lint rules** are enforced: every RPC must use dedicated `<Method>Request` and `<Method>Response` messages; every enum must start with `<ENUM_NAME>_UNSPECIFIED = 0`.
- **Breaking-change protection (`FILE`)**: never renumber, delete, or change the wire type of existing fields in `v1` packages; mark retired field numbers/names `reserved`.
- **No app-specific hardcoding**: express app capabilities declaratively via `AppManifest`, `PulseEvent`, `ActivityCard`, and `AutomationRule` rather than adding app-specific RPCs.
- **Never edit generated code** in `go/gen/` or `dart/oxwald_proto/lib/src/generated/` by hand; always regenerate via `make gen`.
- **Pure contracts**: keep `proto/` free of runtime dependencies or platform-specific options outside `buf.gen.yaml` managed mode.

## 5. Extension Points and Configuration
- **Adding a field**: append a new field number to an existing `v1` message with backwards-compatible default semantics.
- **Adding a new service or major version**: create `proto/oxwald/<domain>/v2/*.proto` when incompatible changes are unavoidable, and re-export new Dart files from `dart/oxwald_proto/lib/oxwald_proto.dart`.
- **Code generation targets**: configured in `buf.gen.yaml` (Go `paths=source_relative` under `go/gen`, Dart gRPC with well-known types under `dart/oxwald_proto/lib/src/generated`).

## 6. Verification and Tests
Validate lint rules, breaking changes, and code generation from the repository root:

```bash
make lint && make breaking && make gen
```
