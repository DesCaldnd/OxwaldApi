import 'dart:async';

import 'package:oxwald_proto/oxwald_proto.dart';

import 'flush_policy.dart';
import 'pulse_exceptions.dart';
import 'pulse_queue_store.dart';
import 'pulse_transport.dart';
import 'uuid_v7.dart';

/// Outcome of a single [OxwaldPulseClient.flush] attempt.
class FlushResult {
  /// Number of events transmitted to the transport.
  final int sent;

  /// Number of events newly accepted by the server.
  final int accepted;

  /// Number of events deduplicated by the server (matching `event_id`).
  final int deduplicated;

  /// Number of events rejected by the server.
  final int rejected;

  /// Whether the flush was skipped (empty queue, policy gate, backoff, or in-flight).
  final bool skipped;

  /// Backoff duration scheduled after a transport failure or server `retry_after_sec`.
  final Duration? nextBackoff;

  /// Non-null when the transport threw an error.
  final Object? error;

  const FlushResult({
    this.sent = 0,
    this.accepted = 0,
    this.deduplicated = 0,
    this.rejected = 0,
    this.skipped = false,
    this.nextBackoff,
    this.error,
  });

  /// Returns `true` if the flush encountered no transport error.
  bool get isSuccess => error == null;
}

/// Offline-first telemetry client for OxwaldPulse.
///
/// Events recorded via [record] or [enqueue] are validated, assigned a
/// monotonic RFC 9562 UUIDv7 `event_id` for idempotent retries, and persisted
/// locally to [queueStore] without ever throwing on offline state.
class OxwaldPulseClient {
  /// Maximum number of tag entries allowed on a single [PulseEvent].
  static const int maxTags = 8;

  /// Application identifier stamped onto events with an empty `app_id`.
  final String appId;

  /// Device identifier stamped onto events with an empty `device_id`.
  final String deviceId;

  /// Persistent or in-memory FIFO queue holding pending events.
  final PulseQueueStore queueStore;

  /// Network transport used to deliver batches.
  final PulseTransport transport;

  /// Policy controlling batch size, periodic timer, backoff, and preconditions.
  final FlushPolicy policy;

  final UuidV7 _uuid;
  final DateTime Function() _clock;

  Timer? _timer;
  bool _flushing = false;
  bool _disposed = false;
  int _consecutiveFailures = 0;
  DateTime? _nextAllowedFlushAt;

  /// Creates an [OxwaldPulseClient].
  ///
  /// When [startBackgroundFlush] is `true` (default), a periodic timer is
  /// started immediately using [FlushPolicy.flushInterval].
  OxwaldPulseClient({
    required this.appId,
    required this.deviceId,
    required this.queueStore,
    required this.transport,
    this.policy = const FlushPolicy(),
    UuidV7? uuidGenerator,
    DateTime Function()? clock,
    bool startBackgroundFlush = true,
  })  : _uuid = uuidGenerator ?? UuidV7(),
        _clock = clock ?? _defaultClock {
    if (policy.maxBatchSize < 1 ||
        policy.maxBatchSize > FlushPolicy.maxAllowedBatchSize) {
      throw ArgumentError.value(
        policy.maxBatchSize,
        'policy.maxBatchSize',
        'must be between 1 and ${FlushPolicy.maxAllowedBatchSize}',
      );
    }
    if (startBackgroundFlush) {
      start();
    }
  }

  static DateTime _defaultClock() => DateTime.now().toUtc();

  /// Number of consecutive transport failures since the last successful flush.
  int get consecutiveFailures => _consecutiveFailures;

  /// Earliest UTC timestamp when the next automatic flush is permitted, or
  /// `null` if no backoff or `retry_after_sec` window is active.
  DateTime? get nextAllowedFlushAt => _nextAllowedFlushAt;

  /// Whether [dispose] / [close] has been called.
  bool get isDisposed => _disposed;

  /// Whether the background flush timer is currently active.
  bool get isRunning => _timer?.isActive ?? false;

  /// Starts the periodic background flush timer if not already running.
  void start() {
    if (_disposed || (_timer?.isActive ?? false)) {
      return;
    }
    _timer = Timer.periodic(policy.flushInterval, (_) {
      unawaited(flush());
    });
  }

  /// Stops the periodic background flush timer without disposing the client.
  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Convenience helper that constructs a [PulseEvent] and persists it via [enqueue].
  Future<PulseEvent> record({
    required String metricKey,
    required MetricKind kind,
    double numValue = 0,
    String strValue = '',
    Map<String, String> tags = const {},
    String? groupId,
    DateTime? occurredAt,
    String? eventId,
  }) {
    final event = PulseEvent(
      eventId: eventId,
      appId: appId,
      deviceId: deviceId,
      groupId: groupId,
      metricKey: metricKey,
      kind: kind,
      numValue: numValue,
      strValue: strValue,
      tags: tags.entries,
      occurredAt: occurredAt != null
          ? Timestamp.fromDateTime(occurredAt.toUtc())
          : null,
    );
    return enqueue(event);
  }

  /// Validates [event], fills default metadata (`event_id`, `app_id`,
  /// `device_id`, `occurred_at`), and persists it to [queueStore].
  ///
  /// Throws [PulseValidationException] if `metricKey` is empty or `tags`
  /// contains more than [maxTags] (8) keys. Never performs network I/O and
  /// never fails due to offline state.
  Future<PulseEvent> enqueue(PulseEvent event) async {
    if (_disposed) {
      throw StateError('OxwaldPulseClient has been disposed');
    }
    if (event.metricKey.trim().isEmpty) {
      throw const PulseValidationException('metricKey must not be empty');
    }
    if (event.tags.length > maxTags) {
      throw PulseValidationException(
        'PulseEvent has ${event.tags.length} tags; maximum allowed is $maxTags',
      );
    }

    final normalized = PulseEvent.fromBuffer(event.writeToBuffer());
    if (normalized.eventId.isEmpty) {
      normalized.eventId = _uuid.generate();
    }
    if (normalized.appId.isEmpty) {
      normalized.appId = appId;
    }
    if (normalized.deviceId.isEmpty) {
      normalized.deviceId = deviceId;
    }
    if (!normalized.hasOccurredAt()) {
      normalized.occurredAt = Timestamp.fromDateTime(_clock().toUtc());
    }

    await queueStore.enqueue(normalized);
    return normalized;
  }

  /// Attempts to flush up to [FlushPolicy.maxBatchSize] (max 500) queued events.
  ///
  /// Respects [FlushPolicy.canFlush] and any active exponential backoff or
  /// server `retry_after_sec` window unless [ignorePolicy] / [ignoreBackoff]
  /// are explicitly set to `true`.
  Future<FlushResult> flush({
    bool ignoreBackoff = false,
    bool ignorePolicy = false,
  }) async {
    if (_disposed || _flushing) {
      return const FlushResult(skipped: true);
    }

    final now = _clock().toUtc();
    if (!ignoreBackoff &&
        _nextAllowedFlushAt != null &&
        now.isBefore(_nextAllowedFlushAt!)) {
      return FlushResult(
        skipped: true,
        nextBackoff: _nextAllowedFlushAt!.difference(now),
      );
    }

    if (!ignorePolicy && !await policy.canFlush()) {
      return const FlushResult(skipped: true);
    }

    _flushing = true;
    try {
      final batch = await queueStore.peekBatch(policy.maxBatchSize);
      if (batch.isEmpty) {
        return const FlushResult(skipped: true);
      }

      final response = await transport.ingestBatch(batch);
      await queueStore.removeFirst(batch.length);

      _consecutiveFailures = 0;
      Duration? retryDelay;
      if (response.retryAfterSec > 0) {
        retryDelay = Duration(seconds: response.retryAfterSec);
        _nextAllowedFlushAt = _clock().toUtc().add(retryDelay);
      } else {
        _nextAllowedFlushAt = null;
      }

      return FlushResult(
        sent: batch.length,
        accepted: response.accepted,
        deduplicated: response.deduplicated,
        rejected: response.rejected,
        nextBackoff: retryDelay,
      );
    } catch (error) {
      _consecutiveFailures += 1;
      final backoff = policy.backoffForFailure(_consecutiveFailures);
      _nextAllowedFlushAt = _clock().toUtc().add(backoff);
      return FlushResult(
        nextBackoff: backoff,
        error: error,
      );
    } finally {
      _flushing = false;
    }
  }

  /// Stops the background timer and marks the client as disposed.
  Future<void> dispose() async {
    _disposed = true;
    stop();
  }

  /// Alias for [dispose].
  Future<void> close() => dispose();
}
