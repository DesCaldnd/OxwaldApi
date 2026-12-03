import 'dart:async';

/// Asynchronous or synchronous predicate evaluated before flushing queued events.
typedef FlushCondition = FutureOr<bool> Function();

/// Controls batching, periodic scheduling, backoff, and device/network
/// preconditions for [OxwaldPulseClient.flush].
class FlushPolicy {
  /// Protocol maximum number of events accepted in a single `IngestBatch` RPC.
  static const int maxAllowedBatchSize = 500;

  /// Maximum number of events sent per batch (`1..500`, default `500`).
  final int maxBatchSize;

  /// Interval between automatic background flushes (default 30 seconds).
  final Duration flushInterval;

  /// Initial delay for exponential backoff after a transport error.
  final Duration initialBackoff;

  /// Upper bound for exponential backoff after repeated transport errors.
  final Duration maxBackoff;

  /// Optional predicate returning `true` when network connectivity is available.
  final FlushCondition? isNetworkAvailable;

  /// Optional predicate returning `true` when Wi-Fi is connected.
  final FlushCondition? isWifiConnected;

  /// Optional predicate returning `true` when the device is charging.
  final FlushCondition? isCharging;

  /// When `true`, flushes are skipped unless [isWifiConnected] returns `true`.
  final bool requireWifi;

  /// When `true`, flushes are skipped unless [isCharging] returns `true`.
  final bool requireCharging;

  /// Creates a flush policy with configurable batching and gating predicates.
  const FlushPolicy({
    this.maxBatchSize = maxAllowedBatchSize,
    this.flushInterval = const Duration(seconds: 30),
    this.initialBackoff = const Duration(seconds: 2),
    this.maxBackoff = const Duration(minutes: 5),
    this.isNetworkAvailable,
    this.isWifiConnected,
    this.isCharging,
    this.requireWifi = false,
    this.requireCharging = false,
  })  : assert(
          maxBatchSize >= 1 && maxBatchSize <= maxAllowedBatchSize,
          'maxBatchSize must be between 1 and $maxAllowedBatchSize',
        );

  /// Evaluates all configured network, Wi-Fi, and charging preconditions.
  ///
  /// Returns `true` only if every active condition permits flushing.
  Future<bool> canFlush() async {
    if (isNetworkAvailable != null && !await isNetworkAvailable!()) {
      return false;
    }
    if (requireWifi) {
      if (isWifiConnected == null || !await isWifiConnected!()) {
        return false;
      }
    }
    if (requireCharging) {
      if (isCharging == null || !await isCharging!()) {
        return false;
      }
    }
    return true;
  }

  /// Computes exponential backoff for a 1-based [failureCount].
  Duration backoffForFailure(int failureCount) {
    if (failureCount <= 0) {
      return Duration.zero;
    }
    // Cap shift exponent to avoid 64-bit integer overflow.
    final shift = (failureCount - 1).clamp(0, 30);
    final multiplier = 1 << shift;
    final candidateMs = initialBackoff.inMilliseconds * multiplier;
    final maxMs = maxBackoff.inMilliseconds;
    return Duration(milliseconds: candidateMs > maxMs ? maxMs : candidateMs);
  }
}
