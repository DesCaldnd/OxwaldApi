import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'vault_exceptions.dart';

/// Result of an AES-256-GCM encryption operation.
class EncryptedPayload {
  /// Ciphertext concatenated with the 16-byte GCM authentication tag.
  final Uint8List ciphertext;

  /// 12-byte AES-GCM nonce used during encryption.
  final Uint8List nonce;

  const EncryptedPayload({
    required this.ciphertext,
    required this.nonce,
  });
}

/// Pure-Dart AES-256-GCM cipher binding Associated Authenticated Data (AAD)
/// to `app_id:slot_key`.
class VaultCipher {
  /// Standard 96-bit AES-GCM nonce length in bytes.
  static const int nonceLength = 12;

  /// Standard 128-bit AES-GCM authentication tag length in bytes.
  static const int macLength = 16;

  final AesGcm _aesGcm;
  final Random _random;

  /// Creates a [VaultCipher].
  VaultCipher({Random? random})
      : _aesGcm = AesGcm.with256bits(),
        _random = random ?? Random.secure();

  /// Builds the canonical AAD byte sequence bound to `app_id:slot_key`.
  static Uint8List buildAad(String appId, String slotKey) {
    return Uint8List.fromList(utf8.encode('$appId:$slotKey'));
  }

  /// Encrypts raw [plaintext] bytes using AES-256-GCM with a random 12-byte
  /// nonce (unless explicitly supplied) and AAD bound to `appId:slotKey`.
  Future<EncryptedPayload> encryptBytes({
    required SecretKey masterKey,
    required String appId,
    required String slotKey,
    required List<int> plaintext,
    List<int>? nonce,
  }) async {
    final effectiveNonce =
        nonce != null ? Uint8List.fromList(nonce) : _generateNonce();
    if (effectiveNonce.length != nonceLength) {
      throw VaultDecryptionException(
        'AES-GCM nonce must be $nonceLength bytes, got ${effectiveNonce.length}',
      );
    }

    final box = await _aesGcm.encrypt(
      plaintext,
      secretKey: masterKey,
      nonce: effectiveNonce,
      aad: buildAad(appId, slotKey),
    );

    final combined = Uint8List(box.cipherText.length + box.mac.bytes.length)
      ..setAll(0, box.cipherText)
      ..setAll(box.cipherText.length, box.mac.bytes);

    return EncryptedPayload(
      ciphertext: combined,
      nonce: effectiveNonce,
    );
  }

  /// Decrypts [ciphertext] (which includes the trailing 16-byte GCM tag) with
  /// [nonce] and AAD bound to `appId:slotKey`.
  ///
  /// Throws [VaultDecryptionException] if the ciphertext, tag, nonce, key, or
  /// AAD (`appId:slotKey`) do not authenticate.
  Future<Uint8List> decryptBytes({
    required SecretKey masterKey,
    required String appId,
    required String slotKey,
    required List<int> ciphertext,
    required List<int> nonce,
  }) async {
    if (nonce.length != nonceLength) {
      throw VaultDecryptionException(
        'Invalid AES-GCM nonce length: expected $nonceLength, got ${nonce.length}',
      );
    }
    if (ciphertext.length < macLength) {
      throw const VaultDecryptionException(
        'Ciphertext too short to contain GCM authentication tag',
      );
    }

    final ctLen = ciphertext.length - macLength;
    final box = SecretBox(
      ciphertext.sublist(0, ctLen),
      nonce: nonce,
      mac: Mac(ciphertext.sublist(ctLen)),
    );

    try {
      final plaintext = await _aesGcm.decrypt(
        box,
        secretKey: masterKey,
        aad: buildAad(appId, slotKey),
      );
      return Uint8List.fromList(plaintext);
    } on SecretBoxAuthenticationError {
      throw const VaultDecryptionException(
        'AES-256-GCM authentication failed (tampered ciphertext, wrong key, or AAD mismatch)',
      );
    }
  }

  /// Serializes [data] to UTF-8 JSON and encrypts it with [encryptBytes].
  Future<EncryptedPayload> encryptJson({
    required SecretKey masterKey,
    required String appId,
    required String slotKey,
    required Map<String, dynamic> data,
    List<int>? nonce,
  }) {
    final plaintext = utf8.encode(jsonEncode(data));
    return encryptBytes(
      masterKey: masterKey,
      appId: appId,
      slotKey: slotKey,
      plaintext: plaintext,
      nonce: nonce,
    );
  }

  /// Decrypts [ciphertext] with [decryptBytes] and decodes the UTF-8 JSON map.
  ///
  /// Throws [VaultDecryptionException] if decryption fails or the decrypted
  /// payload is not a valid JSON object.
  Future<Map<String, dynamic>> decryptJson({
    required SecretKey masterKey,
    required String appId,
    required String slotKey,
    required List<int> ciphertext,
    required List<int> nonce,
  }) async {
    final plaintext = await decryptBytes(
      masterKey: masterKey,
      appId: appId,
      slotKey: slotKey,
      ciphertext: ciphertext,
      nonce: nonce,
    );
    try {
      final decoded = jsonDecode(utf8.decode(plaintext));
      if (decoded is! Map<String, dynamic>) {
        throw const VaultDecryptionException(
          'Decrypted vault payload is not a JSON object',
        );
      }
      return decoded;
    } on VaultDecryptionException {
      rethrow;
    } catch (error) {
      throw VaultDecryptionException('Invalid UTF-8 JSON payload: $error');
    }
  }

  Uint8List _generateNonce() {
    final out = Uint8List(nonceLength);
    for (var i = 0; i < nonceLength; i++) {
      out[i] = _random.nextInt(256);
    }
    return out;
  }
}
