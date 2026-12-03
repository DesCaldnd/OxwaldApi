import 'dart:async';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:fixnum/fixnum.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

import 'vault_cipher.dart';
import 'vault_exceptions.dart';
import 'vault_transport.dart';

/// Decrypted binary blob and its server-side versioning metadata.
class VaultBytesResult {
  /// Decrypted plaintext bytes.
  final Uint8List bytes;

  /// Current server version of the slot.
  final int version;

  /// KDF salt stored alongside the ciphertext (empty if key was exchanged via X25519).
  final Uint8List kdfSalt;

  /// Server update timestamp in UTC, if present.
  final DateTime? updatedAt;

  const VaultBytesResult({
    required this.bytes,
    required this.version,
    required this.kdfSalt,
    this.updatedAt,
  });
}

/// Decrypted JSON object and its server-side versioning metadata.
class VaultJsonResult {
  /// Decrypted JSON map.
  final Map<String, dynamic> data;

  /// Current server version of the slot.
  final int version;

  /// KDF salt stored alongside the ciphertext.
  final Uint8List kdfSalt;

  /// Server update timestamp in UTC, if present.
  final DateTime? updatedAt;

  const VaultJsonResult({
    required this.data,
    required this.version,
    required this.kdfSalt,
    this.updatedAt,
  });
}

/// High-level client for end-to-end encrypted synchronization with Oxwald Vault.
///
/// All payloads are encrypted locally with AES-256-GCM (AAD = `appId:slotKey`)
/// before being streamed in chunks of [chunkSize] bytes to the server.
class OxwaldVaultClient {
  /// Default chunk size for streaming uploads: 64 KiB.
  static const int defaultChunkSize = 64 * 1024;

  /// Application identifier isolating this client's vault namespace.
  final String appId;

  /// 256-bit local master key (never transmitted to the server).
  final SecretKey masterKey;

  /// Transport delivering RPCs to `oxwald.id.v1.VaultService`.
  final VaultTransport transport;

  /// Optional KDF salt persisted in slot metadata for passphrase-derived keys.
  final Uint8List kdfSalt;

  /// Chunk size in bytes used when streaming encrypted blobs.
  final int chunkSize;

  final VaultCipher _cipher;

  /// Creates an [OxwaldVaultClient].
  OxwaldVaultClient({
    required this.appId,
    required this.masterKey,
    required this.transport,
    List<int>? kdfSalt,
    VaultCipher? cipher,
    this.chunkSize = defaultChunkSize,
  })  : kdfSalt = Uint8List.fromList(kdfSalt ?? const <int>[]),
        _cipher = cipher ?? VaultCipher() {
    if (appId.trim().isEmpty) {
      throw ArgumentError.value(appId, 'appId', 'must not be empty');
    }
    if (chunkSize <= 0) {
      throw ArgumentError.value(chunkSize, 'chunkSize', 'must be positive');
    }
  }

  /// Encrypts [bytes] and uploads them in chunks to [slotKey] using optimistic
  /// locking against [expectedVersion] (`0` when creating a new slot).
  ///
  /// Throws [VaultVersionConflictException] if the server version does not match.
  Future<VaultBlobMeta> putBytes(
    String slotKey,
    List<int> bytes, {
    int expectedVersion = 0,
  }) async {
    _validateSlotKey(slotKey);

    final encrypted = await _cipher.encryptBytes(
      masterKey: masterKey,
      appId: appId,
      slotKey: slotKey,
      plaintext: bytes,
    );

    return _uploadEncryptedPayload(
      slotKey: slotKey,
      encrypted: encrypted,
      expectedVersion: expectedVersion,
    );
  }

  /// Downloads all chunks for [slotKey], reassembles the ciphertext, and
  /// decrypts the binary payload locally.
  ///
  /// Throws [VaultNotFoundException] if the slot does not exist, or
  /// [VaultDecryptionException] if authentication fails.
  Future<VaultBytesResult> getBytes(String slotKey) async {
    _validateSlotKey(slotKey);

    final downloaded = await _downloadEncryptedPayload(slotKey);
    final plaintext = await _cipher.decryptBytes(
      masterKey: masterKey,
      appId: appId,
      slotKey: slotKey,
      ciphertext: downloaded.ciphertext,
      nonce: downloaded.nonce,
    );

    return VaultBytesResult(
      bytes: plaintext,
      version: downloaded.version,
      kdfSalt: downloaded.kdfSalt,
      updatedAt: downloaded.updatedAt,
    );
  }

  /// Encrypts a JSON map [data] and uploads it to [slotKey].
  Future<VaultBlobMeta> putJson(
    String slotKey,
    Map<String, dynamic> data, {
    int expectedVersion = 0,
  }) async {
    _validateSlotKey(slotKey);

    final encrypted = await _cipher.encryptJson(
      masterKey: masterKey,
      appId: appId,
      slotKey: slotKey,
      data: data,
    );

    return _uploadEncryptedPayload(
      slotKey: slotKey,
      encrypted: encrypted,
      expectedVersion: expectedVersion,
    );
  }

  /// Downloads and decrypts a JSON map from [slotKey].
  Future<VaultJsonResult> getJson(String slotKey) async {
    _validateSlotKey(slotKey);

    final downloaded = await _downloadEncryptedPayload(slotKey);
    final data = await _cipher.decryptJson(
      masterKey: masterKey,
      appId: appId,
      slotKey: slotKey,
      ciphertext: downloaded.ciphertext,
      nonce: downloaded.nonce,
    );

    return VaultJsonResult(
      data: data,
      version: downloaded.version,
      kdfSalt: downloaded.kdfSalt,
      updatedAt: downloaded.updatedAt,
    );
  }

  /// Fetches metadata for a single [slotKey], returning `null` if not found.
  Future<VaultBlobMeta?> getMeta(String slotKey) async {
    _validateSlotKey(slotKey);
    try {
      final metas = await transport.getVaultMeta(
        appId: appId,
        slotKey: slotKey,
      );
      for (final meta in metas) {
        if (meta.slotKey == slotKey) {
          return meta;
        }
      }
      return null;
    } on VaultNotFoundException {
      return null;
    }
  }

  /// Lists metadata for all slots belonging to [appId].
  Future<List<VaultBlobMeta>> listMeta() {
    return transport.getVaultMeta(appId: appId);
  }

  /// Deletes [slotKey] guarded by optimistic locking [expectedVersion].
  Future<bool> delete(
    String slotKey, {
    required int expectedVersion,
  }) {
    _validateSlotKey(slotKey);
    return transport.deleteBlob(
      appId: appId,
      slotKey: slotKey,
      expectedVersion: expectedVersion,
    );
  }

  /// Performs a read-modify-write update on a JSON slot with automatic
  /// optimistic-locking conflict resolution.
  ///
  /// [updater] receives the current decrypted JSON map (or `null` if the slot
  /// does not yet exist) and returns the next state to persist. On
  /// [VaultVersionConflictException], the latest server version is fetched and
  /// [updater] is re-invoked up to [maxRetries] times.
  Future<VaultBlobMeta> updateWithRetry(
    String slotKey,
    FutureOr<Map<String, dynamic>> Function(Map<String, dynamic>? current)
        updater, {
    int maxRetries = 3,
  }) async {
    _validateSlotKey(slotKey);
    if (maxRetries < 0) {
      throw ArgumentError.value(maxRetries, 'maxRetries', 'must be >= 0');
    }

    var attempt = 0;
    while (true) {
      Map<String, dynamic>? current;
      var expectedVersion = 0;

      try {
        final existing = await getJson(slotKey);
        current = existing.data;
        expectedVersion = existing.version;
      } on VaultNotFoundException {
        current = null;
        expectedVersion = 0;
      }

      final updated = await updater(current);
      try {
        return await putJson(
          slotKey,
          updated,
          expectedVersion: expectedVersion,
        );
      } on VaultVersionConflictException {
        if (attempt >= maxRetries) {
          rethrow;
        }
        attempt += 1;
      }
    }
  }

  Future<VaultBlobMeta> _uploadEncryptedPayload({
    required String slotKey,
    required EncryptedPayload encrypted,
    required int expectedVersion,
  }) {
    final stream = _buildUploadStream(
      slotKey: slotKey,
      encrypted: encrypted,
      expectedVersion: expectedVersion,
    );
    return transport.uploadBlob(stream);
  }

  Stream<UploadBlobRequest> _buildUploadStream({
    required String slotKey,
    required EncryptedPayload encrypted,
    required int expectedVersion,
  }) async* {
    final totalSize = encrypted.ciphertext.length;
    var offset = 0;
    var chunkIndex = 0;

    do {
      final end = (offset + chunkSize) < totalSize ? offset + chunkSize : totalSize;
      final slice = encrypted.ciphertext.sublist(offset, end);
      final isFinal = end >= totalSize;

      yield UploadBlobRequest(
        chunk: VaultBlobChunk(
          appId: appId,
          slotKey: slotKey,
          expectedVersion: Int64(expectedVersion),
          chunkIndex: Int64(chunkIndex),
          isFinal: isFinal,
          ciphertext: slice,
          nonce: chunkIndex == 0 ? encrypted.nonce : const <int>[],
          kdfSalt: chunkIndex == 0 ? kdfSalt : const <int>[],
          sizeBytes: Int64(totalSize),
        ),
      );

      offset = end;
      chunkIndex += 1;
    } while (offset < totalSize);
  }

  Future<
      ({
        Uint8List ciphertext,
        Uint8List nonce,
        Uint8List kdfSalt,
        int version,
        DateTime? updatedAt,
      })> _downloadEncryptedPayload(String slotKey) async {
    final chunks = <VaultBlobChunk>[];
    await for (final response in transport.downloadBlob(
      appId: appId,
      slotKey: slotKey,
    )) {
      if (response.hasChunk()) {
        chunks.add(response.chunk);
      }
    }

    if (chunks.isEmpty) {
      throw VaultNotFoundException(slotKey);
    }

    chunks.sort((a, b) => a.chunkIndex.compareTo(b.chunkIndex));

    final ciphertextBuilder = BytesBuilder(copy: false);
    Uint8List? nonce;
    Uint8List? salt;
    var version = 0;
    DateTime? updatedAt;

    for (final chunk in chunks) {
      ciphertextBuilder.add(chunk.ciphertext);
      if (nonce == null && chunk.nonce.isNotEmpty) {
        nonce = Uint8List.fromList(chunk.nonce);
      }
      if (salt == null && chunk.kdfSalt.isNotEmpty) {
        salt = Uint8List.fromList(chunk.kdfSalt);
      }
      if (chunk.version != Int64.ZERO) {
        version = chunk.version.toInt();
      }
      if (updatedAt == null && chunk.hasUpdatedAt()) {
        updatedAt = chunk.updatedAt.toDateTime();
      }
    }

    if (nonce == null) {
      throw const VaultDecryptionException(
        'Downloaded vault blob is missing AES-GCM nonce',
      );
    }

    return (
      ciphertext: ciphertextBuilder.takeBytes(),
      nonce: nonce,
      kdfSalt: salt ?? Uint8List(0),
      version: version,
      updatedAt: updatedAt,
    );
  }

  static void _validateSlotKey(String slotKey) {
    if (slotKey.trim().isEmpty) {
      throw ArgumentError.value(slotKey, 'slotKey', 'must not be empty');
    }
  }
}
