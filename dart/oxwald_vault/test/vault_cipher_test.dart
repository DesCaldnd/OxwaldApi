import 'dart:convert';
import 'dart:typed_data';

import 'package:oxwald_vault/oxwald_vault.dart';
import 'package:test/test.dart';

void main() {
  group('VaultCipher', () {
    late VaultKeyManager keyManager;
    late VaultCipher cipher;
    late SecretKey masterKey;

    setUp(() {
      keyManager = VaultKeyManager();
      cipher = VaultCipher();
      masterKey = keyManager.generateMasterKey();
    });

    test('encrypts and decrypts binary payloads with random 12-byte nonces', () async {
      final plaintext = Uint8List.fromList(List.generate(1024, (i) => i % 256));

      final enc1 = await cipher.encryptBytes(
        masterKey: masterKey,
        appId: 'oxwald.player',
        slotKey: 'db_backup',
        plaintext: plaintext,
      );
      final enc2 = await cipher.encryptBytes(
        masterKey: masterKey,
        appId: 'oxwald.player',
        slotKey: 'db_backup',
        plaintext: plaintext,
      );

      expect(enc1.nonce.length, equals(VaultCipher.nonceLength));
      expect(enc1.nonce, isNot(equals(enc2.nonce)));
      expect(enc1.ciphertext, isNot(equals(enc2.ciphertext)));

      final dec = await cipher.decryptBytes(
        masterKey: masterKey,
        appId: 'oxwald.player',
        slotKey: 'db_backup',
        ciphertext: enc1.ciphertext,
        nonce: enc1.nonce,
      );
      expect(dec, equals(plaintext));

      // Empty plaintext roundtrip.
      final emptyEnc = await cipher.encryptBytes(
        masterKey: masterKey,
        appId: 'oxwald.player',
        slotKey: 'empty',
        plaintext: const <int>[],
      );
      final emptyDec = await cipher.decryptBytes(
        masterKey: masterKey,
        appId: 'oxwald.player',
        slotKey: 'empty',
        ciphertext: emptyEnc.ciphertext,
        nonce: emptyEnc.nonce,
      );
      expect(emptyDec, isEmpty);
    });

    test('throws VaultDecryptionException on tampered ciphertext, key, or AAD', () async {
      final encrypted = await cipher.encryptJson(
        masterKey: masterKey,
        appId: 'oxwald.food',
        slotKey: 'settings',
        data: {'theme': 'dark', 'units': 'metric'},
      );

      // Flip a ciphertext byte.
      final tamperedCt = Uint8List.fromList(encrypted.ciphertext);
      tamperedCt[0] ^= 0x01;
      await expectLater(
        cipher.decryptJson(
          masterKey: masterKey,
          appId: 'oxwald.food',
          slotKey: 'settings',
          ciphertext: tamperedCt,
          nonce: encrypted.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Flip a MAC tag byte at the end.
      final tamperedTag = Uint8List.fromList(encrypted.ciphertext);
      tamperedTag[tamperedTag.length - 1] ^= 0x80;
      await expectLater(
        cipher.decryptBytes(
          masterKey: masterKey,
          appId: 'oxwald.food',
          slotKey: 'settings',
          ciphertext: tamperedTag,
          nonce: encrypted.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Wrong app_id (AAD mismatch).
      await expectLater(
        cipher.decryptJson(
          masterKey: masterKey,
          appId: 'oxwald.other',
          slotKey: 'settings',
          ciphertext: encrypted.ciphertext,
          nonce: encrypted.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Wrong slot_key (AAD mismatch).
      await expectLater(
        cipher.decryptJson(
          masterKey: masterKey,
          appId: 'oxwald.food',
          slotKey: 'other_slot',
          ciphertext: encrypted.ciphertext,
          nonce: encrypted.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Wrong master key.
      await expectLater(
        cipher.decryptJson(
          masterKey: keyManager.generateMasterKey(),
          appId: 'oxwald.food',
          slotKey: 'settings',
          ciphertext: encrypted.ciphertext,
          nonce: encrypted.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );

      // Invalid nonce length and truncated ciphertext.
      await expectLater(
        cipher.decryptBytes(
          masterKey: masterKey,
          appId: 'oxwald.food',
          slotKey: 'settings',
          ciphertext: encrypted.ciphertext,
          nonce: Uint8List(8),
        ),
        throwsA(isA<VaultDecryptionException>()),
      );
      await expectLater(
        cipher.decryptBytes(
          masterKey: masterKey,
          appId: 'oxwald.food',
          slotKey: 'settings',
          ciphertext: Uint8List(4),
          nonce: encrypted.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );
    });

    test('decryptJson rejects non-object JSON payloads', () async {
      final enc = await cipher.encryptBytes(
        masterKey: masterKey,
        appId: 'oxwald.food',
        slotKey: 'list',
        plaintext: utf8.encode('[1, 2, 3]'),
      );

      await expectLater(
        cipher.decryptJson(
          masterKey: masterKey,
          appId: 'oxwald.food',
          slotKey: 'list',
          ciphertext: enc.ciphertext,
          nonce: enc.nonce,
        ),
        throwsA(isA<VaultDecryptionException>()),
      );
    });
  });
}
