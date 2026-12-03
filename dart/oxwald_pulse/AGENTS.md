# `dart/oxwald_pulse`

## 1. Purpose

Pure-Dart offline-first telemetry client for `OxwaldPulse`. Connect this package in any Dart or Flutter ecosystem app to buffer `PulseEvent` metrics on disk (up to 10 MB FIFO), auto-generate RFC 9562 UUIDv7 `event_id` values for idempotent retries, and flush batches of up to 500 events over gRPC when device/network preconditions allow.

## 2. Public API

Import: `package:oxwald_pulse/oxwald_pulse.dart` (re-exports `PulseEvent`, `MetricKind`, `IngestBatchRequest`, `IngestBatchResponse`, `PulseIngestServiceClient`, `Timestamp`).

- `UuidV7({int Function()? nowMillis, Random? random})`
  - `String generate()`
  - `static bool isValid(String value)`
  - `static DateTime? extractTimestamp(String value)`
- `abstract interface class PulseQueueStore`
  - `Future<void> enqueue(PulseEvent event)`
  - `Future<List<PulseEvent>> peekBatch(int maxCount)`
  - `Future<void> removeFirst(int count)`
  - `Future<int> get sizeBytes` / `Future<int> get length` / `Future<void> clear()`
- `FilePulseQueueStore(File file, {int maxSizeBytes = 10 * 1024 * 1024})` / `FilePulseQueueStore.fromPath(String path, ...)`
- `InMemoryPulseQueueStore({int maxSizeBytes = 10 * 1024 * 1024})`
- `abstract interface class PulseTransport`
  - `Future<IngestBatchResponse> ingestBatch(List<PulseEvent> events)`
- `GrpcPulseTransport(PulseIngestServiceClient client, {CallOptions? Function()? callOptionsProvider})`
- `FlushPolicy({int maxBatchSize = 500, Duration flushInterval = const Duration(seconds: 30), Duration initialBackoff = const Duration(seconds: 2), Duration maxBackoff = const Duration(minutes: 5), FlushCondition? isNetworkAvailable, FlushCondition? isWifiConnected, FlushCondition? isCharging, bool requireWifi = false, bool requireCharging = false})`
  - `Future<bool> canFlush()`
  - `Duration backoffForFailure(int failureCount)`
- `OxwaldPulseClient({required String appId, required String deviceId, required PulseQueueStore queueStore, required PulseTransport transport, FlushPolicy policy = const FlushPolicy(), UuidV7? uuidGenerator, DateTime Function()? clock, bool startBackgroundFlush = true})`
  - `Future<PulseEvent> record({required String metricKey, required MetricKind kind, double numValue = 0, String strValue = '', Map<String, String> tags = const {}, String? groupId, DateTime? occurredAt, String? eventId})`
  - `Future<PulseEvent> enqueue(PulseEvent event)`
  - `Future<FlushResult> flush({bool ignoreBackoff = false, bool ignorePolicy = false})`
  - `void start()` / `void stop()` / `Future<void> dispose()` / `Future<void> close()`
- Exceptions: `PulseValidationException`, `PulseQueueException`.

## 3. Minimal Integration Example

```dart
import 'package:grpc/grpc.dart';
import 'package:oxwald_pulse/oxwald_pulse.dart';

Future<void> main() async {
  final channel = ClientChannel('oxwald.ru', port: 443);
  final transport = GrpcPulseTransport(
    PulseIngestServiceClient(channel),
    callOptionsProvider: () => CallOptions(metadata: {'authorization': 'Bearer <token>'}),
  );

  final pulse = OxwaldPulseClient(
    appId: 'oxwald.player',
    deviceId: 'device-01',
    queueStore: FilePulseQueueStore.fromPath('/path/to/pulse_queue.jsonl'),
    transport: transport,
    policy: FlushPolicy(
      requireWifi: false,
      isNetworkAvailable: () => true,
    ),
  );

  await pulse.record(
    metricKey: 'playback.duration',
    kind: MetricKind.METRIC_KIND_DURATION_SEC,
    numValue: 180,
    tags: {'format': 'flac'},
  );

  await pulse.flush();
  await pulse.dispose();
  await channel.shutdown();
}
```

## 4. Invariants and Constraints

- **Pure Dart only:** no Flutter SDK dependency; platform connectivity/charging checks are injected via `FlushPolicy` callbacks.
- **Offline-safe:** `record()` and `enqueue()` write only to `PulseQueueStore` and never throw due to missing network.
- **Idempotency:** every event without an `event_id` receives a monotonic UUIDv7; failed flushes keep events queued with the same `event_id`.
- **Limits:** max 8 `tags` per event (`PulseValidationException`), max 500 events per batch, default 10 MiB FIFO disk cap.
- **Backoff:** transport failures trigger capped exponential backoff; server `retry_after_sec` delays subsequent automatic flushes.

## 5. Extension Points and Configuration

- Provide a custom `PulseQueueStore` (e.g., SQLite-backed) or use `FilePulseQueueStore` with a custom `maxSizeBytes`.
- Provide a custom `PulseTransport` for tests or alternative transports; attach Bearer tokens via `GrpcPulseTransport.callOptionsProvider`.
- Inject `isNetworkAvailable`, `isWifiConnected`, and `isCharging` predicates in `FlushPolicy` from platform plugins.

## 6. Verification and Tests

```bash
cd dart/oxwald_pulse && dart pub get && dart analyze && dart test
```
