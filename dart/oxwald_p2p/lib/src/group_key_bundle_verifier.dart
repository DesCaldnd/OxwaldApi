import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

import 'exceptions.dart';

/// Verified peer device entry extracted from a server-signed
/// [GroupDeviceKeysBundle].
class VerifiedPeerKey {
  VerifiedPeerKey({
    required this.deviceId,
    required this.userId,
    required this.name,
    required this.platform,
    required List<int> ed25519PublicKey,
    required List<int> x25519PublicKey,
    Iterable<String> capabilities = const [],
  })  : ed25519PublicKey = Uint8List.fromList(ed25519PublicKey),
        x25519PublicKey = Uint8List.fromList(x25519PublicKey),
        capabilities = List<String>.unmodifiable(capabilities);

  final String deviceId;
  final String userId;
  final String name;
  final DevicePlatform platform;
  final Uint8List ed25519PublicKey;
  final Uint8List x25519PublicKey;
  final List<String> capabilities;

  /// Convenience [SimplePublicKey] for Ed25519 signature verification.
  SimplePublicKey get ed25519SimplePublicKey =>
      SimplePublicKey(ed25519PublicKey, type: KeyPairType.ed25519);

  /// Convenience [SimplePublicKey] for X25519 key agreement.
  SimplePublicKey get x25519SimplePublicKey =>
      SimplePublicKey(x25519PublicKey, type: KeyPairType.x25519);
}

/// Verified result returned by [GroupKeyBundleVerifier.verify].
class VerifiedGroupKeys {
  VerifiedGroupKeys({
    required this.groupType,
    required this.groupId,
    required Iterable<VerifiedPeerKey> peers,
    this.issuedAt,
    this.expiresAt,
    this.signingKeyId = '',
  }) : peers = List<VerifiedPeerKey>.unmodifiable(peers);

  final GroupType groupType;
  final String groupId;
  final List<VerifiedPeerKey> peers;
  final DateTime? issuedAt;
  final DateTime? expiresAt;
  final String signingKeyId;

  /// Looks up a verified peer by [deviceId], or returns `null`.
  VerifiedPeerKey? peerByDeviceId(String deviceId) {
    for (final peer in peers) {
      if (peer.deviceId == deviceId) return peer;
    }
    return null;
  }
}

/// Verifies server Ed25519 signatures on [GroupDeviceKeysBundle] responses
/// using pure-Dart `package:cryptography`.
class GroupKeyBundleVerifier {
  GroupKeyBundleVerifier({
    Map<String, List<int>> trustedServerPublicKeys = const <String, List<int>>{},
    List<int>? defaultServerPublicKey,
    DateTime Function()? clock,
    this.clockSkew = const Duration(seconds: 30),
  })  : _trustedKeys = <String, Uint8List>{
          for (final entry in trustedServerPublicKeys.entries)
            entry.key: Uint8List.fromList(entry.value),
        },
        _defaultKey = defaultServerPublicKey == null
            ? null
            : Uint8List.fromList(defaultServerPublicKey),
        _clock = clock ?? _defaultClock;

  static DateTime _defaultClock() => DateTime.now().toUtc();

  static final Ed25519 _ed25519 = Ed25519();

  final Map<String, Uint8List> _trustedKeys;
  final Uint8List? _defaultKey;
  final DateTime Function() _clock;
  final Duration clockSkew;

  /// Builds canonical unsigned protobuf bytes covering `groupType`, `groupId`,
  /// `devices`, `issuedAt`, and `expiresAt`.
  static Uint8List buildCanonicalPayload(GroupDeviceKeysBundle bundle) {
    final unsigned = GroupDeviceKeysBundle(
      groupType: bundle.groupType,
      groupId: bundle.groupId,
      devices: bundle.devices,
    );
    if (bundle.hasIssuedAt()) {
      unsigned.issuedAt = bundle.issuedAt;
    }
    if (bundle.hasExpiresAt()) {
      unsigned.expiresAt = bundle.expiresAt;
    }
    return Uint8List.fromList(unsigned.writeToBuffer());
  }

  /// Signs [bundle] with [serverKeyPair] using Ed25519 and returns a new
  /// [GroupDeviceKeysBundle] populated with `payload`, `serverSignatureEd25519`,
  /// and `signingKeyId`.
  static Future<GroupDeviceKeysBundle> signBundle(
    GroupDeviceKeysBundle bundle,
    SimpleKeyPair serverKeyPair, {
    String signingKeyId = '',
  }) async {
    final payload = buildCanonicalPayload(bundle);
    final signature = await _ed25519.sign(payload, keyPair: serverKeyPair);
    final signed = GroupDeviceKeysBundle(
      groupType: bundle.groupType,
      groupId: bundle.groupId,
      devices: bundle.devices,
      payload: payload,
      serverSignatureEd25519: signature.bytes,
      signingKeyId: signingKeyId,
    );
    if (bundle.hasIssuedAt()) {
      signed.issuedAt = bundle.issuedAt;
    }
    if (bundle.hasExpiresAt()) {
      signed.expiresAt = bundle.expiresAt;
    }
    return signed;
  }

  /// Verifies the server Ed25519 signature, payload integrity, expiration, and
  /// peer key lengths of [bundle].
  ///
  /// Throws [InvalidKeyBundleException] or [ExpiredKeyBundleException] on any
  /// verification failure.
  Future<VerifiedGroupKeys> verify(GroupDeviceKeysBundle bundle) async {
    final sigBytes = bundle.serverSignatureEd25519;
    if (sigBytes.length != 64) {
      throw InvalidKeyBundleException(
        'Expected 64-byte Ed25519 signature, got ${sigBytes.length} bytes',
      );
    }

    final pubKeyBytes = _resolveTrustedKey(bundle.signingKeyId);
    if (pubKeyBytes == null) {
      throw InvalidKeyBundleException(
        'No trusted server public key configured for signing_key_id "${bundle.signingKeyId}"',
      );
    }
    if (pubKeyBytes.length != 32) {
      throw InvalidKeyBundleException(
        'Trusted server Ed25519 public key must be 32 bytes, got ${pubKeyBytes.length}',
      );
    }

    final Uint8List signedBytes;
    GroupDeviceKeysBundle effectiveBundle = bundle;

    if (bundle.payload.isNotEmpty) {
      signedBytes = Uint8List.fromList(bundle.payload);
      if (bundle.devices.isNotEmpty) {
        final expectedCanonical = buildCanonicalPayload(bundle);
        if (!_bytesEqual(signedBytes, expectedCanonical)) {
          throw const InvalidKeyBundleException(
            'Bundle fields do not match signed canonical payload',
          );
        }
      } else {
        try {
          effectiveBundle = GroupDeviceKeysBundle.fromBuffer(signedBytes);
        } catch (e) {
          throw InvalidKeyBundleException(
            'Failed to decode GroupDeviceKeysBundle payload',
            e,
          );
        }
      }
    } else {
      signedBytes = buildCanonicalPayload(bundle);
    }

    final serverPublicKey =
        SimplePublicKey(pubKeyBytes, type: KeyPairType.ed25519);
    final signature = Signature(sigBytes, publicKey: serverPublicKey);
    final isValid = await _ed25519.verify(signedBytes, signature: signature);
    if (!isValid) {
      throw const InvalidKeyBundleException(
        'Invalid Ed25519 server signature on GroupDeviceKeysBundle',
      );
    }

    final issuedAt = effectiveBundle.hasIssuedAt()
        ? effectiveBundle.issuedAt.toDateTime(toLocal: false)
        : null;
    final expiresAt = effectiveBundle.hasExpiresAt()
        ? effectiveBundle.expiresAt.toDateTime(toLocal: false)
        : null;

    if (expiresAt != null) {
      final now = _clock().toUtc();
      if (now.isAfter(expiresAt.add(clockSkew))) {
        throw ExpiredKeyBundleException(expiresAt);
      }
    }

    final verifiedPeers = <VerifiedPeerKey>[];
    for (final entry in effectiveBundle.devices) {
      if (entry.ed25519Pub.length != 32) {
        throw InvalidKeyBundleException(
          'Device "${entry.deviceId}" has invalid Ed25519 key length ${entry.ed25519Pub.length}',
        );
      }
      if (entry.x25519Pub.length != 32) {
        throw InvalidKeyBundleException(
          'Device "${entry.deviceId}" has invalid X25519 key length ${entry.x25519Pub.length}',
        );
      }
      verifiedPeers.add(
        VerifiedPeerKey(
          deviceId: entry.deviceId,
          userId: entry.userId,
          name: entry.name,
          platform: entry.platform,
          ed25519PublicKey: entry.ed25519Pub,
          x25519PublicKey: entry.x25519Pub,
          capabilities: entry.capabilities,
        ),
      );
    }

    return VerifiedGroupKeys(
      groupType: effectiveBundle.groupType,
      groupId: effectiveBundle.groupId,
      peers: verifiedPeers,
      issuedAt: issuedAt,
      expiresAt: expiresAt,
      signingKeyId: bundle.signingKeyId,
    );
  }

  Uint8List? _resolveTrustedKey(String keyId) {
    if (keyId.isNotEmpty && _trustedKeys.containsKey(keyId)) {
      return _trustedKeys[keyId];
    }
    if (keyId.isEmpty && _defaultKey != null) {
      return _defaultKey;
    }
    if (_trustedKeys.isEmpty && _defaultKey != null) {
      return _defaultKey;
    }
    return null;
  }

  static bool _bytesEqual(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
