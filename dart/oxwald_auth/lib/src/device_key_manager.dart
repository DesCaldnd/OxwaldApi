import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'secure_storage.dart';

/// Manages the device-bound Ed25519 keypair and stable device identifier in [SecureStorage].
class DeviceKeyManager {
  DeviceKeyManager({
    required SecureStorage storage,
    String keyPrefix = 'oxwald.auth.device',
    Ed25519? algorithm,
  })  : _storage = storage,
        _seedStorageKey = '$keyPrefix.ed25519_seed',
        _deviceIdStorageKey = '$keyPrefix.id',
        _algorithm = algorithm ?? Ed25519();

  final SecureStorage _storage;
  final String _seedStorageKey;
  final String _deviceIdStorageKey;
  final Ed25519 _algorithm;

  SimpleKeyPair? _cachedKeyPair;
  String? _cachedDeviceId;

  /// Returns the persisted device identifier or generates a new random UUID-like ID.
  Future<String> getOrCreateDeviceId() async {
    if (_cachedDeviceId != null) return _cachedDeviceId!;
    final existing = await _storage.read(_deviceIdStorageKey);
    if (existing != null && existing.isNotEmpty) {
      _cachedDeviceId = existing;
      return existing;
    }
    final generated = _generateDeviceId();
    await _storage.write(_deviceIdStorageKey, generated);
    _cachedDeviceId = generated;
    return generated;
  }

  /// Returns the persisted Ed25519 keypair or generates and stores a new one.
  Future<SimpleKeyPair> getOrCreateKeyPair() async {
    if (_cachedKeyPair != null) return _cachedKeyPair!;
    final encodedSeed = await _storage.read(_seedStorageKey);
    if (encodedSeed != null && encodedSeed.isNotEmpty) {
      final seed = base64Decode(encodedSeed);
      final pair = await _algorithm.newKeyPairFromSeed(seed);
      _cachedKeyPair = pair;
      return pair;
    }
    final pair = await _algorithm.newKeyPair();
    final privateBytes = await pair.extractPrivateKeyBytes();
    await _storage.write(_seedStorageKey, base64Encode(privateBytes));
    _cachedKeyPair = pair;
    return pair;
  }

  /// Returns the raw 32-byte Ed25519 public key for this device.
  Future<Uint8List> getPublicKeyBytes() async {
    final pair = await getOrCreateKeyPair();
    final pub = await pair.extractPublicKey();
    return Uint8List.fromList(pub.bytes);
  }

  /// Signs [message] with the device's Ed25519 private key.
  Future<Uint8List> sign(List<int> message) async {
    final pair = await getOrCreateKeyPair();
    final signature = await _algorithm.sign(message, keyPair: pair);
    return Uint8List.fromList(signature.bytes);
  }

  /// Verifies an Ed25519 [signature] over [message] using [publicKeyBytes].
  Future<bool> verify({
    required List<int> message,
    required List<int> signature,
    required List<int> publicKeyBytes,
  }) async {
    if (publicKeyBytes.length != 32 || signature.length != 64) {
      return false;
    }
    return _algorithm.verify(
      message,
      signature: Signature(
        signature,
        publicKey: SimplePublicKey(publicKeyBytes, type: KeyPairType.ed25519),
      ),
    );
  }

  /// Builds canonical bytes for device-bound token exchange / refresh proof.
  static Uint8List buildProofMessage({
    required String action,
    required String deviceId,
    required String clientId,
    required String bindingValue,
  }) =>
      Uint8List.fromList(
        utf8.encode('oxwald-device-proof:v1:$action:$deviceId:$clientId:$bindingValue'),
      );

  /// Clears cached and persisted device keys.
  Future<void> clear() async {
    _cachedKeyPair = null;
    _cachedDeviceId = null;
    await _storage.delete(_seedStorageKey);
    await _storage.delete(_deviceIdStorageKey);
  }

  static String _generateDeviceId() {
    final rng = Random.secure();
    final bytes = Uint8List(16);
    for (var i = 0; i < bytes.length; i++) {
      bytes[i] = rng.nextInt(256);
    }
    // RFC 4122 version 4 UUID layout.
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    String hex(int b) => b.toRadixString(16).padLeft(2, '0');
    return '${hex(bytes[0])}${hex(bytes[1])}${hex(bytes[2])}${hex(bytes[3])}-'
        '${hex(bytes[4])}${hex(bytes[5])}-'
        '${hex(bytes[6])}${hex(bytes[7])}-'
        '${hex(bytes[8])}${hex(bytes[9])}-'
        '${hex(bytes[10])}${hex(bytes[11])}${hex(bytes[12])}${hex(bytes[13])}${hex(bytes[14])}${hex(bytes[15])}';
  }
}
