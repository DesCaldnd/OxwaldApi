import 'dart:convert';
import 'dart:typed_data';

import 'package:oxwald_vault/oxwald_vault.dart';
import 'package:test/test.dart';

void main() {
  group('VaultKeyManager', () {
    late VaultKeyManager keyManager;

    setUp(() {
      keyManager = VaultKeyManager();
    });

    test('PBKDF2 derives deterministic 256-bit master key from passphrase + salt', () async {
      final salt1 = keyManager.generateSalt();
      final salt2 = keyManager.generateSalt();
      expect(salt1.length, equals(VaultKeyManager.defaultSaltLength));

      // Use modest iteration count in unit tests for speed while testing full KDF.
      final keyA = await keyManager.deriveMasterKey(
        passphrase: 'correct-horse-battery-staple',
        kdfSalt: salt1,
        iterations: 1000,
      );
      final keyB = await keyManager.deriveMasterKey(
        passphrase: 'correct-horse-battery-staple',
        kdfSalt: salt1,
        iterations: 1000,
      );
      final keyDifferentPass = await keyManager.deriveMasterKey(
        passphrase: 'other-passphrase',
        kdfSalt: salt1,
        iterations: 1000,
      );
      final keyDifferentSalt = await keyManager.deriveMasterKey(
        passphrase: 'correct-horse-battery-staple',
        kdfSalt: salt2,
        iterations: 1000,
      );

      final bytesA = await keyA.extractBytes();
      final bytesB = await keyB.extractBytes();
      expect(bytesA.length, equals(32));
      expect(bytesA, equals(bytesB));
      expect(bytesA, isNot(equals(await keyDifferentPass.extractBytes())));
      expect(bytesA, isNot(equals(await keyDifferentSalt.extractBytes())));
    });

    test('validates PBKDF2 and salt arguments', () async {
      expect(
        () => keyManager.generateSalt(length: 8),
        throwsA(isA<VaultKeyException>()),
      );
      await expectLater(
        keyManager.deriveMasterKey(passphrase: '', kdfSalt: Uint8List(32)),
        throwsA(isA<VaultKeyException>()),
      );
      await expectLater(
        keyManager.deriveMasterKey(passphrase: 'pw', kdfSalt: Uint8List(8)),
        throwsA(isA<VaultKeyException>()),
      );
      await expectLater(
        keyManager.deriveMasterKey(
          passphrase: 'pw',
          kdfSalt: Uint8List(16),
          iterations: 0,
        ),
        throwsA(isA<VaultKeyException>()),
      );
    });

    test('wraps and unwraps master key via X25519 + AES-256-GCM', () async {
      final masterKey = keyManager.generateMasterKey();
      final recipientKeyPair = await keyManager.generateDeviceKeyPair();
      final recipientPub = await recipientKeyPair.extractPublicKey();
      final context = utf8.encode('device-pair-1');

      final wrapped = await keyManager.wrapMasterKeyForDevice(
        masterKey: masterKey,
        recipientPublicKey: recipientPub,
        context: context,
      );

      // JSON roundtrip for transport over device exchange channel.
      final decoded = WrappedVaultKey.fromJson(wrapped.toJson());
      final unwrapped = await keyManager.unwrapMasterKey(
        wrappedKey: decoded,
        recipientKeyPair: recipientKeyPair,
        context: context,
      );

      expect(
        await unwrapped.extractBytes(),
        equals(await masterKey.extractBytes()),
      );

      // Wrong recipient device fails authentication.
      final wrongDevice = await keyManager.generateDeviceKeyPair();
      await expectLater(
        keyManager.unwrapMasterKey(
          wrappedKey: decoded,
          recipientKeyPair: wrongDevice,
          context: context,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Mismatched context fails authentication.
      await expectLater(
        keyManager.unwrapMasterKey(
          wrappedKey: decoded,
          recipientKeyPair: recipientKeyPair,
          context: utf8.encode('wrong-context'),
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Tampered ciphertext fails authentication.
      final tamperedCt = Uint8List.fromList(decoded.ciphertext);
      tamperedCt[0] ^= 0xFF;
      await expectLater(
        keyManager.unwrapMasterKey(
          wrappedKey: WrappedVaultKey(
            ephemeralPublicKey: decoded.ephemeralPublicKey,
            nonce: decoded.nonce,
            ciphertext: tamperedCt,
          ),
          recipientKeyPair: recipientKeyPair,
          context: context,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );
    });

    test('rejects invalid master key length and malformed envelopes', () async {
      final recipientKeyPair = await keyManager.generateDeviceKeyPair();
      final recipientPub = await recipientKeyPair.extractPublicKey();

      await expectLater(
        keyManager.wrapMasterKeyForDevice(
          masterKey: SecretKey(Uint8List(16)),
          recipientPublicKey: recipientPub,
        ),
        throwsA(isA<VaultKeyException>()),
      );

      expect(
        () => WrappedVaultKey.fromJson(<String, dynamic>{'nonce': 'abc'}),
        throwsA(isA<VaultKeyException>()),
      );

      await expectLater(
        keyManager.unwrapMasterKey(
          wrappedKey: WrappedVaultKey(
            ephemeralPublicKey: Uint8List(32),
            nonce: Uint8List(4),
            ciphertext: Uint8List(4),
          ),
          recipientKeyPair: recipientKeyPair,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );
    });
  });
}
