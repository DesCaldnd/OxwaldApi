import 'dart:io';

import 'package:oxwald_pulse/oxwald_pulse.dart';
import 'package:test/test.dart';

PulseEvent _sampleEvent(int index, {String payload = ''}) {
  return PulseEvent(
    eventId: '01900000-0000-7000-8000-${index.toString().padLeft(12, '0')}',
    appId: 'oxwald.player',
    deviceId: 'dev-1',
    metricKey: 'playback.seconds',
    kind: MetricKind.METRIC_KIND_DURATION_SEC,
    numValue: index.toDouble(),
    strValue: payload,
    tags: [MapEntry('idx', '$index')],
    occurredAt: Timestamp.fromDateTime(
      DateTime.utc(2026, 1, 1, 0, 0, index % 60),
    ),
  );
}

void main() {
  group('FilePulseQueueStore', () {
    late Directory tempDir;
    late File queueFile;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('oxwald_pulse_test_');
      queueFile = File('${tempDir.path}/nested/pulse_queue.jsonl');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('persists events across store restarts and removes FIFO', () async {
      final store1 = FilePulseQueueStore(queueFile);
      expect(await store1.length, equals(0));
      expect(await store1.sizeBytes, equals(0));
      expect(await store1.peekBatch(10), isEmpty);

      await store1.enqueue(_sampleEvent(1));
      await store1.enqueue(_sampleEvent(2));
      await store1.enqueue(_sampleEvent(3));

      expect(await store1.length, equals(3));
      expect(await store1.sizeBytes, greaterThan(0));

      // Re-open with a fresh store instance pointing to the same file.
      final store2 = FilePulseQueueStore.fromPath(queueFile.path);
      expect(await store2.length, equals(3));

      final batch = await store2.peekBatch(2);
      expect(batch.map((e) => e.numValue), equals([1.0, 2.0]));
      expect(batch.first.tags['idx'], equals('1'));

      await store2.removeFirst(2);
      expect(await store2.length, equals(1));

      final remaining = await store2.peekBatch(10);
      expect(remaining.length, equals(1));
      expect(remaining.single.numValue, equals(3.0));

      await store2.removeFirst(5); // Removing more than available clears file.
      expect(await store2.length, equals(0));
      expect(await store2.sizeBytes, equals(0));
    });

    test('evicts oldest entries FIFO when maxSizeBytes is exceeded', () async {
      // Measure a single event size first to pick a tight deterministic quota.
      final probe = FilePulseQueueStore(File('${tempDir.path}/probe.jsonl'));
      await probe.enqueue(_sampleEvent(1, payload: 'x' * 80));
      final singleLineSize = await probe.sizeBytes;
      await probe.clear();

      // Allow roughly 3 events in the file.
      final quota = singleLineSize * 3 + 16;
      final store = FilePulseQueueStore(queueFile, maxSizeBytes: quota);

      for (var i = 1; i <= 7; i++) {
        await store.enqueue(_sampleEvent(i, payload: 'x' * 80));
        expect(
          await store.sizeBytes,
          lessThanOrEqualTo(quota),
          reason: 'Quota exceeded after enqueue #$i',
        );
      }

      final retained = await store.peekBatch(10);
      expect(retained.length, lessThanOrEqualTo(3));
      // Most recent event must be retained and oldest evicted FIFO.
      expect(retained.last.numValue, equals(7.0));
      expect(retained.first.numValue, greaterThanOrEqualTo(5.0));
    });

    test('throws PulseQueueException if single event exceeds maxSizeBytes', () async {
      final store = FilePulseQueueStore(queueFile, maxSizeBytes: 32);
      await expectLater(
        store.enqueue(_sampleEvent(1, payload: 'a' * 100)),
        throwsA(isA<PulseQueueException>()),
      );
    });

    test('validates constructor maxSizeBytes and handles clear/corrupted lines', () async {
      expect(
        () => FilePulseQueueStore(queueFile, maxSizeBytes: 0),
        throwsArgumentError,
      );

      final store = FilePulseQueueStore(queueFile);
      await store.enqueue(_sampleEvent(10));
      await queueFile.writeAsString(
        'not-valid-json\n{"p":""}\n',
        mode: FileMode.append,
      );
      await store.enqueue(_sampleEvent(20));

      final events = await store.peekBatch(10);
      expect(events.map((e) => e.numValue), equals([10.0, 20.0]));

      expect(await store.peekBatch(0), isEmpty);
      await store.removeFirst(0);
      await store.clear();
      expect(await store.length, equals(0));
    });
  });

  group('InMemoryPulseQueueStore', () {
    test('supports FIFO enqueue, eviction, peek, removeFirst, clear', () async {
      expect(() => InMemoryPulseQueueStore(maxSizeBytes: 0), throwsArgumentError);

      final probe = InMemoryPulseQueueStore();
      await probe.enqueue(_sampleEvent(1, payload: 'y' * 40));
      final singleSize = await probe.sizeBytes;

      final store = InMemoryPulseQueueStore(maxSizeBytes: singleSize * 2 + 4);
      for (var i = 1; i <= 4; i++) {
        await store.enqueue(_sampleEvent(i, payload: 'y' * 40));
      }

      expect(await store.sizeBytes, lessThanOrEqualTo(singleSize * 2 + 4));
      final batch = await store.peekBatch(10);
      expect(batch.length, equals(2));
      expect(batch.map((e) => e.numValue), equals([3.0, 4.0]));

      await store.removeFirst(1);
      expect(await store.length, equals(1));
      await store.clear();
      expect(await store.length, equals(0));
      expect(await store.sizeBytes, equals(0));

      final tiny = InMemoryPulseQueueStore(maxSizeBytes: 8);
      await expectLater(
        tiny.enqueue(_sampleEvent(1)),
        throwsA(isA<PulseQueueException>()),
      );
    });
  });
}
