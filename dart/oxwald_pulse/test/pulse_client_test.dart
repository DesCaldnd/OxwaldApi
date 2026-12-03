import 'dart:async';

import 'package:grpc/grpc.dart' as grpc;
import 'package:oxwald_proto/oxwald_proto.dart';
import 'package:oxwald_pulse/oxwald_pulse.dart';
import 'package:test/test.dart';

class _FakePulseTransport implements PulseTransport {
  final List<List<PulseEvent>> batches = [];
  Future<IngestBatchResponse> Function(List<PulseEvent> events)? onIngest;

  @override
  Future<IngestBatchResponse> ingestBatch(List<PulseEvent> events) async {
    batches.add(List<PulseEvent>.from(events));
    if (onIngest != null) {
      return onIngest!(events);
    }
    return IngestBatchResponse(accepted: events.length);
  }
}

class _TestPulseIngestService extends PulseIngestServiceBase {
  final List<PulseEvent> received = [];

  @override
  Future<IngestBatchResponse> ingestBatch(
    grpc.ServiceCall call,
    IngestBatchRequest request,
  ) async {
    received.addAll(request.events);
    return IngestBatchResponse(
      accepted: request.events.length,
      deduplicated: 0,
      rejected: 0,
    );
  }
}

void main() {
  group('OxwaldPulseClient', () {
    test('record assigns UUIDv7, defaults, and validates tags/metricKey', () async {
      final store = InMemoryPulseQueueStore();
      final transport = _FakePulseTransport();
      final fixedTime = DateTime.utc(2026, 6, 15, 12, 30);

      final client = OxwaldPulseClient(
        appId: 'oxwald.food',
        deviceId: 'device-42',
        queueStore: store,
        transport: transport,
        clock: () => fixedTime,
        startBackgroundFlush: false,
      );

      final recorded = await client.record(
        metricKey: 'scan.receipt',
        kind: MetricKind.METRIC_KIND_COUNT,
        numValue: 1,
        tags: {
          'k1': 'v1',
          'k2': 'v2',
          'k3': 'v3',
          'k4': 'v4',
          'k5': 'v5',
          'k6': 'v6',
          'k7': 'v7',
          'k8': 'v8',
        },
        groupId: 'fam-1',
      );

      expect(UuidV7.isValid(recorded.eventId), isTrue);
      expect(recorded.appId, equals('oxwald.food'));
      expect(recorded.deviceId, equals('device-42'));
      expect(recorded.groupId, equals('fam-1'));
      expect(recorded.occurredAt.toDateTime(), equals(fixedTime));
      expect(await store.length, equals(1));

      // 9 tags must fail validation.
      await expectLater(
        client.record(
          metricKey: 'scan.receipt',
          kind: MetricKind.METRIC_KIND_COUNT,
          tags: {for (var i = 0; i < 9; i++) 'k$i': 'v$i'},
        ),
        throwsA(isA<PulseValidationException>()),
      );

      // Empty metricKey must fail validation.
      await expectLater(
        client.record(
          metricKey: '   ',
          kind: MetricKind.METRIC_KIND_COUNT,
        ),
        throwsA(isA<PulseValidationException>()),
      );

      await client.close();
      expect(client.isDisposed, isTrue);

      await expectLater(
        client.record(
          metricKey: 'after.dispose',
          kind: MetricKind.METRIC_KIND_COUNT,
        ),
        throwsStateError,
      );
    });

    test('batches up to 500 events per flush', () async {
      final store = InMemoryPulseQueueStore();
      final transport = _FakePulseTransport();

      final client = OxwaldPulseClient(
        appId: 'oxwald.audio',
        deviceId: 'dev-1',
        queueStore: store,
        transport: transport,
        startBackgroundFlush: false,
      );

      for (var i = 0; i < 650; i++) {
        await client.record(
          metricKey: 'stream.bytes',
          kind: MetricKind.METRIC_KIND_BYTES,
          numValue: i.toDouble(),
        );
      }
      expect(await store.length, equals(650));

      final first = await client.flush();
      expect(first.isSuccess, isTrue);
      expect(first.sent, equals(500));
      expect(first.accepted, equals(500));
      expect(await store.length, equals(150));

      final second = await client.flush();
      expect(second.isSuccess, isTrue);
      expect(second.sent, equals(150));
      expect(await store.length, equals(0));

      final third = await client.flush();
      expect(third.skipped, isTrue);
      expect(third.sent, equals(0));

      expect(transport.batches.map((b) => b.length), equals([500, 150]));
      await client.dispose();
    });

    test('respects FlushPolicy network, Wi-Fi, and charging gates', () async {
      var network = false;
      var wifi = false;
      var charging = false;

      final store = InMemoryPulseQueueStore();
      final transport = _FakePulseTransport();

      final client = OxwaldPulseClient(
        appId: 'oxwald.player',
        deviceId: 'dev-1',
        queueStore: store,
        transport: transport,
        policy: FlushPolicy(
          isNetworkAvailable: () => network,
          isWifiConnected: () async => wifi,
          isCharging: () => charging,
          requireWifi: true,
          requireCharging: true,
        ),
        startBackgroundFlush: false,
      );

      // Recording offline must never throw.
      await client.record(
        metricKey: 'track.played',
        kind: MetricKind.METRIC_KIND_COUNT,
        numValue: 1,
      );

      // Offline -> skipped
      expect((await client.flush()).skipped, isTrue);
      expect(transport.batches, isEmpty);

      // Network on, Wi-Fi off -> skipped
      network = true;
      expect((await client.flush()).skipped, isTrue);

      // Wi-Fi on, charging off -> skipped
      wifi = true;
      expect((await client.flush()).skipped, isTrue);

      // All conditions satisfied -> flushes!
      charging = true;
      final res = await client.flush();
      expect(res.skipped, isFalse);
      expect(res.sent, equals(1));
      expect(await store.length, equals(0));

      await client.dispose();
    });

    test('applies exponential backoff on failure and respects retry_after_sec', () async {
      var now = DateTime.utc(2026, 6, 15, 12, 0, 0);
      var shouldFail = true;
      var retryAfterSec = 0;

      final store = InMemoryPulseQueueStore();
      final transport = _FakePulseTransport()
        ..onIngest = (events) async {
          if (shouldFail) {
            throw StateError('server unreachable');
          }
          return IngestBatchResponse(
            accepted: events.length,
            retryAfterSec: retryAfterSec,
          );
        };

      final client = OxwaldPulseClient(
        appId: 'oxwald.torrent',
        deviceId: 'dev-1',
        queueStore: store,
        transport: transport,
        policy: const FlushPolicy(
          initialBackoff: Duration(seconds: 2),
          maxBackoff: Duration(seconds: 5),
        ),
        clock: () => now,
        startBackgroundFlush: false,
      );

      final event = await client.record(
        metricKey: 'dl.bytes',
        kind: MetricKind.METRIC_KIND_BYTES,
        numValue: 1024,
      );

      // 1st failure -> 2s backoff, event kept in queue.
      final f1 = await client.flush();
      expect(f1.isSuccess, isFalse);
      expect(f1.nextBackoff, equals(const Duration(seconds: 2)));
      expect(client.consecutiveFailures, equals(1));
      expect(await store.length, equals(1));

      // Within backoff window -> skipped.
      now = now.add(const Duration(seconds: 1));
      final skipped = await client.flush();
      expect(skipped.skipped, isTrue);
      expect(skipped.nextBackoff, equals(const Duration(seconds: 1)));

      // After 2s -> 2nd failure -> 4s backoff.
      now = now.add(const Duration(seconds: 1));
      final f2 = await client.flush();
      expect(f2.isSuccess, isFalse);
      expect(f2.nextBackoff, equals(const Duration(seconds: 4)));
      expect(client.consecutiveFailures, equals(2));

      // After 4s -> 3rd failure -> capped at maxBackoff (5s).
      now = now.add(const Duration(seconds: 4));
      final f3 = await client.flush();
      expect(f3.isSuccess, isFalse);
      expect(f3.nextBackoff, equals(const Duration(seconds: 5)));
      expect(client.consecutiveFailures, equals(3));

      // Server recovers and returns retry_after_sec = 45.
      shouldFail = false;
      retryAfterSec = 45;
      now = now.add(const Duration(seconds: 5));
      final ok = await client.flush();
      expect(ok.isSuccess, isTrue);
      expect(ok.sent, equals(1));
      expect(ok.nextBackoff, equals(const Duration(seconds: 45)));
      expect(client.consecutiveFailures, equals(0));
      expect(
        client.nextAllowedFlushAt,
        equals(now.add(const Duration(seconds: 45))),
      );

      // Same event_id was retried across all attempts for idempotency.
      expect(
        transport.batches.every((b) => b.single.eventId == event.eventId),
        isTrue,
      );

      // Next event is gated by retry_after_sec until 45s pass.
      await client.record(
        metricKey: 'dl.bytes',
        kind: MetricKind.METRIC_KIND_BYTES,
        numValue: 2048,
      );
      expect((await client.flush()).skipped, isTrue);

      now = now.add(const Duration(seconds: 45));
      retryAfterSec = 0;
      final ok2 = await client.flush();
      expect(ok2.isSuccess, isTrue);
      expect(ok2.sent, equals(1));
      expect(client.nextAllowedFlushAt, isNull);

      await client.dispose();
    });

    test('schedules periodic background flushes and stops cleanly', () async {
      final store = InMemoryPulseQueueStore();
      final flushed = Completer<void>();
      final transport = _FakePulseTransport()
        ..onIngest = (events) async {
          if (!flushed.isCompleted) {
            flushed.complete();
          }
          return IngestBatchResponse(accepted: events.length);
        };

      final client = OxwaldPulseClient(
        appId: 'oxwald.ibook',
        deviceId: 'dev-1',
        queueStore: store,
        transport: transport,
        policy: const FlushPolicy(flushInterval: Duration(milliseconds: 25)),
        startBackgroundFlush: true,
      );

      expect(client.isRunning, isTrue);
      await client.record(
        metricKey: 'pages.read',
        kind: MetricKind.METRIC_KIND_COUNT,
        numValue: 5,
      );

      await flushed.future.timeout(const Duration(seconds: 2));
      // Allow flush() to finish removeFirst() after transport.ingestBatch returns.
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(await store.length, equals(0));

      client.stop();
      expect(client.isRunning, isFalse);
      await client.dispose();
    });

    test('GrpcPulseTransport delivers batches over loopback gRPC', () async {
      final service = _TestPulseIngestService();
      final server = grpc.Server.create(services: [service]);
      await server.serve(address: '127.0.0.1', port: 0);

      final channel = grpc.ClientChannel(
        '127.0.0.1',
        port: server.port!,
        options: const grpc.ChannelOptions(
          credentials: grpc.ChannelCredentials.insecure(),
        ),
      );

      try {
        final stub = PulseIngestServiceClient(channel);
        final transport = GrpcPulseTransport(
          stub,
          callOptionsProvider: () => grpc.CallOptions(
            metadata: {'authorization': 'Bearer test-token'},
          ),
        );

        final client = OxwaldPulseClient(
          appId: 'oxwald.chat',
          deviceId: 'dev-grpc',
          queueStore: InMemoryPulseQueueStore(),
          transport: transport,
          startBackgroundFlush: false,
        );

        await client.record(
          metricKey: 'messages.sent',
          kind: MetricKind.METRIC_KIND_COUNT,
          numValue: 3,
        );

        final res = await client.flush();
        expect(res.isSuccess, isTrue);
        expect(res.accepted, equals(1));
        expect(service.received.length, equals(1));
        expect(service.received.single.metricKey, equals('messages.sent'));

        await client.dispose();
      } finally {
        await channel.shutdown();
        await server.shutdown();
      }
    });
  });
}
