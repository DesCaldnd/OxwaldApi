import 'dart:convert';
import 'dart:typed_data';

import 'package:oxwald_auth/oxwald_auth.dart';
import 'package:oxwald_auth/testing.dart';
import 'package:test/test.dart';

void main() {
  group('DeviceKeyManager', () {
    test('generates, persists, signs, and verifies Ed25519 keys', () async {
      final storage = InMemorySecureStorage();
      final manager1 = DeviceKeyManager(storage: storage);

      final deviceId1 = await manager1.getOrCreateDeviceId();
      final pubKey1 = await manager1.getPublicKeyBytes();
      expect(deviceId1, isNotEmpty);
      expect(pubKey1.length, equals(32));

      // Re-instantiating against the same SecureStorage restores identical keys.
      final manager2 = DeviceKeyManager(storage: storage);
      expect(await manager2.getOrCreateDeviceId(), equals(deviceId1));
      expect(await manager2.getPublicKeyBytes(), equals(pubKey1));

      final msg = DeviceKeyManager.buildProofMessage(
        action: 'refresh',
        deviceId: deviceId1,
        clientId: 'oxwald.player',
        bindingValue: 'refresh-tok-1',
      );
      final sig = await manager2.sign(msg);
      expect(sig.length, equals(64));

      expect(
        await manager1.verify(
          message: msg,
          signature: sig,
          publicKeyBytes: pubKey1,
        ),
        isTrue,
      );

      // Tampered message fails verification.
      expect(
        await manager1.verify(
          message: utf8.encode('tampered'),
          signature: sig,
          publicKeyBytes: pubKey1,
        ),
        isFalse,
      );

      // Invalid key/signature lengths return false cleanly.
      expect(
        await manager1.verify(
          message: msg,
          signature: <int>[1, 2, 3],
          publicKeyBytes: pubKey1,
        ),
        isFalse,
      );

      await manager1.clear();
      final newDeviceId = await manager1.getOrCreateDeviceId();
      expect(newDeviceId, isNot(equals(deviceId1)));
    });
  });

  group('OfflinePassportVerifier', () {
    late FakeOfflinePassportSigner signer;
    late OfflinePassportVerifier verifier;
    final baseTime = DateTime.utc(2026, 6, 1, 12, 0, 0);

    setUp(() async {
      signer = FakeOfflinePassportSigner(signingKeyId: 'server-key-2026');
      verifier = await signer.createVerifier();
    });

    test('accepts valid Ed25519-signed passport within 30-day TTL', () async {
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        familyId: 'fam-1',
        teamIds: const <String>['team-b', 'team-a'],
        issuedAt: baseTime,
      );

      final result = await verifier.verify(
        passport,
        now: baseTime.add(const Duration(days: 29, hours: 23)),
        expectedDeviceId: 'device-1',
      );
      expect(result.isValid, isTrue);
      expect(result.errorCode, isNull);
    });

    test('rejects expired passport (past 30-day TTL)', () async {
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        issuedAt: baseTime,
      );

      final result = await verifier.verify(
        passport,
        now: baseTime.add(const Duration(days: 30)),
        expectedDeviceId: 'device-1',
      );
      expect(result.isValid, isFalse);
      expect(result.errorCode, equals(AuthErrorCode.expiredPassport));
    });

    test('rejects passport with tampered signature', () async {
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        issuedAt: baseTime,
      );

      final tamperedSig = Uint8List.fromList(passport.signature);
      tamperedSig[0] ^= 0xff;
      final tampered = OfflinePassportData(
        passportId: passport.passportId,
        userId: passport.userId,
        deviceId: passport.deviceId,
        email: passport.email,
        displayName: passport.displayName,
        familyId: passport.familyId,
        teamIds: passport.teamIds,
        appId: passport.appId,
        appTier: passport.appTier,
        scopes: passport.scopes,
        issuedAt: passport.issuedAt,
        expiresAt: passport.expiresAt,
        payload: passport.payload,
        signature: tamperedSig,
        signingKeyId: passport.signingKeyId,
      );

      final result = await verifier.verify(tampered, now: baseTime);
      expect(result.isValid, isFalse);
      expect(result.errorCode, equals(AuthErrorCode.invalidPassport));
    });

    test('rejects passport with tampered claims not matching signed payload',
        () async {
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        issuedAt: baseTime,
      );

      final spoofed = OfflinePassportData(
        passportId: passport.passportId,
        userId: 'admin-999',
        deviceId: passport.deviceId,
        email: passport.email,
        displayName: passport.displayName,
        familyId: passport.familyId,
        teamIds: passport.teamIds,
        appId: passport.appId,
        appTier: passport.appTier,
        scopes: passport.scopes,
        issuedAt: passport.issuedAt,
        expiresAt: passport.expiresAt,
        payload: passport.payload,
        signature: passport.signature,
        signingKeyId: passport.signingKeyId,
      );

      final result = await verifier.verify(spoofed, now: baseTime);
      expect(result.isValid, isFalse);
      expect(result.errorCode, equals(AuthErrorCode.invalidPassport));
    });

    test('rejects passport bound to a different device', () async {
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        issuedAt: baseTime,
      );

      final result = await verifier.verify(
        passport,
        now: baseTime,
        expectedDeviceId: 'device-other',
      );
      expect(result.isValid, isFalse);
      expect(result.errorCode, equals(AuthErrorCode.invalidPassport));
    });

    test('rejects passport issued far in the future', () async {
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        issuedAt: baseTime.add(const Duration(hours: 2)),
      );

      final result = await verifier.verify(passport, now: baseTime);
      expect(result.isValid, isFalse);
      expect(result.errorCode, equals(AuthErrorCode.invalidPassport));
    });

    test('rejects passport signed by unknown key when no default key is set',
        () async {
      final strictVerifier = OfflinePassportVerifier(
        trustedPublicKeysById: const <String, Uint8List>{},
      );
      final passport = await signer.signPassport(
        userId: 'user-1',
        deviceId: 'device-1',
        issuedAt: baseTime,
      );

      final result = await strictVerifier.verify(passport, now: baseTime);
      expect(result.isValid, isFalse);
      expect(result.errorCode, equals(AuthErrorCode.invalidPassport));
    });
  });
}
