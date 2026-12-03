/// Base exception for all `oxwald_intents` errors.
class OxwaldIntentsException implements Exception {
  const OxwaldIntentsException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => cause == null
      ? 'OxwaldIntentsException: $message'
      : 'OxwaldIntentsException: $message (cause: $cause)';
}

/// Thrown when no installed ecosystem application can handle the requested file.
class NoFileHandlerException extends OxwaldIntentsException {
  const NoFileHandlerException(this.path, {this.mimeType})
      : super(
          mimeType == null
              ? 'No installed handler found for "$path"'
              : 'No installed handler found for "$path" (mimeType: $mimeType)',
        );

  final String path;
  final String? mimeType;
}

/// Thrown when dispatching an action fails via both gRPC and deep-link fallback.
class ActionDispatchException extends OxwaldIntentsException {
  const ActionDispatchException(
    this.targetAppId,
    this.actionId,
    String message, [
    Object? cause,
  ]) : super('Failed to dispatch "$actionId" to "$targetAppId": $message', cause);

  final String targetAppId;
  final String actionId;
}
