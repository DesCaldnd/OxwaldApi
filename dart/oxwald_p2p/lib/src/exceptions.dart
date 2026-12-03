/// Base exception for all `oxwald_p2p` errors.
class OxwaldP2PException implements Exception {
  const OxwaldP2PException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => cause == null
      ? 'OxwaldP2PException: $message'
      : 'OxwaldP2PException: $message (cause: $cause)';
}

/// Thrown when a [GroupDeviceKeysBundle] fails Ed25519 signature verification,
/// key-length validation, or payload integrity checks.
class InvalidKeyBundleException extends OxwaldP2PException {
  const InvalidKeyBundleException(super.message, [super.cause]);
}

/// Thrown when a [GroupDeviceKeysBundle] has passed its `expires_at` timestamp.
class ExpiredKeyBundleException extends InvalidKeyBundleException {
  const ExpiredKeyBundleException(this.expiresAt)
      : super('GroupDeviceKeysBundle expired at $expiresAt');

  final DateTime expiresAt;
}
