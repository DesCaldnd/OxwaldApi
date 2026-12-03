/// Exceptions thrown by the `oxwald_pulse` SDK.
library;

/// Thrown when a [PulseEvent] fails client-side validation.
class PulseValidationException implements Exception {
  /// Human-readable validation error description.
  final String message;

  const PulseValidationException(this.message);

  @override
  String toString() => 'PulseValidationException: $message';
}

/// Thrown when a queue storage operation cannot be satisfied.
class PulseQueueException implements Exception {
  /// Human-readable storage error description.
  final String message;

  const PulseQueueException(this.message);

  @override
  String toString() => 'PulseQueueException: $message';
}
