/// Exceptions thrown by the `oxwald_vault` SDK.
library;

/// Base exception for all Vault SDK errors.
class VaultException implements Exception {
  /// Human-readable error description.
  final String message;

  const VaultException(this.message);

  @override
  String toString() => 'VaultException: $message';
}

/// Thrown when AES-256-GCM decryption or authentication fails (wrong key,
/// tampered ciphertext, mismatched AAD, or malformed payload).
class VaultDecryptionException extends VaultException {
  const VaultDecryptionException(super.message);

  @override
  String toString() => 'VaultDecryptionException: $message';
}

/// Thrown when key derivation, generation, or wrapping inputs are invalid.
class VaultKeyException extends VaultException {
  const VaultKeyException(super.message);

  @override
  String toString() => 'VaultKeyException: $message';
}

/// Thrown when a requested vault slot does not exist on the server.
class VaultNotFoundException extends VaultException {
  /// Missing slot key.
  final String slotKey;

  const VaultNotFoundException(this.slotKey)
      : super('Vault slot "$slotKey" not found');

  @override
  String toString() => 'VaultNotFoundException: $message';
}

/// Thrown when an optimistic-locking upload or delete fails because the server
/// version does not match [expectedVersion].
class VaultVersionConflictException extends VaultException {
  /// Optimistic locking version supplied by the caller.
  final int expectedVersion;

  /// Current server version if reported by the server, or `null` if unknown.
  final int? actualVersion;

  /// Slot key that experienced the conflict.
  final String slotKey;

  const VaultVersionConflictException({
    required this.expectedVersion,
    this.actualVersion,
    this.slotKey = '',
  }) : super(
          'Version conflict on slot "$slotKey": expected $expectedVersion, '
          'actual ${actualVersion ?? 'unknown'}',
        );

  @override
  String toString() => 'VaultVersionConflictException: $message';
}
