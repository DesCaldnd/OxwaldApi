import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:meta/meta.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;

import 'models.dart';

/// Deterministic canonical payload encoder for [OfflinePassportData] signing and verification.
class OfflinePassportCodec {
  const OfflinePassportCodec._();

  /// Encodes passport claims into canonical UTF-8 JSON bytes signed by the identity server.
  static Uint8List encodeCanonicalPayload({
    required String passportId,
    required String userId,
    required String deviceId,
    required String email,
    required String displayName,
    required String? familyId,
    required List<String> teamIds,
    required proto.AppTier appTier,
    required Set<String> scopes,
    required DateTime issuedAt,
    required DateTime expiresAt,
  }) {
    final sortedTeams = List<String>.from(teamIds)..sort();
    final sortedScopes = scopes.toList()..sort();
    final canonicalMap = <String, Object?>{
      'v': 1,
      'passport_id': passportId,
      'user_id': userId,
      'device_id': deviceId,
      'email': email,
      'display_name': displayName,
      'family_id': familyId ?? '',
      'team_ids': sortedTeams,
      'app_tier': appTier.value,
      'scopes': sortedScopes,
      'issued_at': issuedAt.toUtc().millisecondsSinceEpoch ~/ 1000,
      'expires_at': expiresAt.toUtc().millisecondsSinceEpoch ~/ 1000,
    };
    return Uint8List.fromList(utf8.encode(jsonEncode(canonicalMap)));
  }

  /// Encodes the canonical payload directly from an [OfflinePassportData] instance.
  static Uint8List encodeFromPassport(OfflinePassportData passport) =>
      encodeCanonicalPayload(
        passportId: passport.passportId,
        userId: passport.userId,
        deviceId: passport.deviceId,
        email: passport.email,
        displayName: passport.displayName,
        familyId: passport.familyId,
        teamIds: passport.teamIds,
        appTier: passport.appTier,
        scopes: passport.scopes,
        issuedAt: passport.issuedAt,
        expiresAt: passport.expiresAt,
      );
}

/// Outcome of verifying an [OfflinePassportData].
@immutable
class OfflinePassportVerificationResult {
  const OfflinePassportVerificationResult._({
    required this.isValid,
    this.errorCode,
    this.reason,
  });

  const OfflinePassportVerificationResult.valid()
      : this._(isValid: true);

  const OfflinePassportVerificationResult.invalid(
    AuthErrorCode errorCode,
    String reason,
  ) : this._(isValid: false, errorCode: errorCode, reason: reason);

  final bool isValid;
  final AuthErrorCode? errorCode;
  final String? reason;
}

/// Verifies server Ed25519 signatures and TTL validity of [OfflinePassportData].
class OfflinePassportVerifier {
  OfflinePassportVerifier({
    Map<String, Uint8List> trustedPublicKeysById = const <String, Uint8List>{},
    Uint8List? defaultPublicKey,
    Duration maxClockSkew = const Duration(minutes: 5),
    Ed25519? algorithm,
  })  : _trustedPublicKeysById = Map<String, Uint8List>.unmodifiable(
          trustedPublicKeysById,
        ),
        _defaultPublicKey = defaultPublicKey,
        _maxClockSkew = maxClockSkew,
        _algorithm = algorithm ?? Ed25519();

  final Map<String, Uint8List> _trustedPublicKeysById;
  final Uint8List? _defaultPublicKey;
  final Duration _maxClockSkew;
  final Ed25519 _algorithm;

  /// Verifies expiration, optional device binding, canonical payload integrity,
  /// and the server Ed25519 signature.
  Future<OfflinePassportVerificationResult> verify(
    OfflinePassportData passport, {
    DateTime? now,
    String? expectedDeviceId,
  }) async {
    final current = (now ?? DateTime.now()).toUtc();
    if (!current.isBefore(passport.expiresAt.toUtc())) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.expiredPassport,
        'Offline passport has expired',
      );
    }
    if (passport.issuedAt.toUtc().isAfter(current.add(_maxClockSkew))) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.invalidPassport,
        'Offline passport issued_at is in the future',
      );
    }
    if (expectedDeviceId != null &&
        expectedDeviceId.isNotEmpty &&
        passport.deviceId != expectedDeviceId) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.invalidPassport,
        'Offline passport device_id does not match current device',
      );
    }
    final expectedPayload = OfflinePassportCodec.encodeFromPassport(passport);
    if (!_bytesEqual(passport.payload, expectedPayload)) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.invalidPassport,
        'Offline passport payload does not match passport claims',
      );
    }

    final publicKey = _resolvePublicKey(passport.signingKeyId);
    if (publicKey == null || publicKey.length != 32) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.invalidPassport,
        'No trusted Ed25519 public key available for signing_key_id',
      );
    }
    if (passport.signature.length != 64) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.invalidPassport,
        'Invalid Ed25519 signature length',
      );
    }

    final validSignature = await _algorithm.verify(
      passport.payload,
      signature: Signature(
        passport.signature,
        publicKey: SimplePublicKey(publicKey, type: KeyPairType.ed25519),
      ),
    );
    if (!validSignature) {
      return const OfflinePassportVerificationResult.invalid(
        AuthErrorCode.invalidPassport,
        'Offline passport Ed25519 signature verification failed',
      );
    }
    return const OfflinePassportVerificationResult.valid();
  }

  Uint8List? _resolvePublicKey(String keyId) {
    if (keyId.isNotEmpty && _trustedPublicKeysById.containsKey(keyId)) {
      return _trustedPublicKeysById[keyId];
    }
    return _defaultPublicKey;
  }

  static bool _bytesEqual(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
