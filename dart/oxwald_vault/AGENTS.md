# `dart/oxwald_vault`

## 1. Purpose

Pure-Dart end-to-end encrypted synchronization SDK for Oxwald Vault. Connect this package in any Dart or Flutter ecosystem app to derive or exchange a 256-bit local master key, encrypt JSON settings or large binary backups (e.g., SQLite dumps) with AES-256-GCM, stream chunked blobs over gRPC, and resolve version conflicts via optimistic locking.

## 2. Public API

Import: `package:oxwald_vault/oxwald_vault.dart` (re-exports `SecretKey`, `SimpleKeyPair`, `SimplePublicKey`, `VaultBlobMeta`, `VaultBlobChunk`, `VaultServiceClient`, and request/response protobuf types).

- `VaultKeyManager({Random? random})`
  - `Uint8List generateSalt({int length = 32})`
  - `SecretKey generateMasterKey()`
  - `Future<SecretKey> deriveMasterKey({required String passphrase, required List<int> kdfSalt, int iterations = 100000})`
  - `Future<SimpleKeyPair> generateDeviceKeyPair()`
  - `Future<WrappedVaultKey> wrapMasterKeyForDevice({required SecretKey masterKey, required SimplePublicKey recipientPublicKey, List<int>? context})`
  - `Future<SecretKey> unwrapMasterKey({required WrappedVaultKey wrappedKey, required SimpleKeyPair recipientKeyPair, List<int>? context})`
- `VaultCipher({Random? random})`
  - `Future<EncryptedPayload> encryptBytes({required SecretKey masterKey, required String appId, required String slotKey, required List<int> plaintext, List<int>? nonce})`
  - `Future<Uint8List> decryptBytes({required SecretKey masterKey, required String appId, required String slotKey, required List<int> ciphertext, required List<int> nonce})`
  - `Future<EncryptedPayload> encryptJson(...)` / `Future<Map<String, dynamic>> decryptJson(...)`
- `abstract interface class VaultTransport` / `GrpcVaultTransport(VaultServiceClient client, {CallOptions? Function()? callOptionsProvider})`
- `OxwaldVaultClient({required String appId, required SecretKey masterKey, required VaultTransport transport, List<int>? kdfSalt, VaultCipher? cipher, int chunkSize = 65536})`
  - `Future<VaultBlobMeta> putJson(String slotKey, Map<String, dynamic> data, {int expectedVersion = 0})`
  - `Future<VaultJsonResult> getJson(String slotKey)`
  - `Future<VaultBlobMeta> putBytes(String slotKey, List<int> bytes, {int expectedVersion = 0})`
  - `Future<VaultBytesResult> getBytes(String slotKey)`
  - `Future<VaultBlobMeta?> getMeta(String slotKey)` / `Future<List<VaultBlobMeta>> listMeta()`
  - `Future<bool> delete(String slotKey, {required int expectedVersion})`
  - `Future<VaultBlobMeta> updateWithRetry(String slotKey, FutureOr<Map<String, dynamic>> Function(Map<String, dynamic>? current) updater, {int maxRetries = 3})`
- Exceptions: `VaultException`, `VaultDecryptionException`, `VaultKeyException`, `VaultNotFoundException`, `VaultVersionConflictException`.

## 3. Minimal Integration Example

```dart
import 'package:grpc/grpc.dart';
import 'package:oxwald_vault/oxwald_vault.dart';

Future<void> main() async {
  final keyManager = VaultKeyManager();
  final salt = keyManager.generateSalt();
  final masterKey = await keyManager.deriveMasterKey(
    passphrase: 'user-secret-passphrase',
    kdfSalt: salt,
  );

  final channel = ClientChannel('oxwald.ru', port: 443);
  final vault = OxwaldVaultClient(
    appId: 'oxwald.player',
    masterKey: masterKey,
    kdfSalt: salt,
    transport: GrpcVaultTransport(
      VaultServiceClient(channel),
      callOptionsProvider: () => CallOptions(metadata: {'authorization': 'Bearer <token>'}),
    ),
  );

  await vault.updateWithRetry('settings', (current) {
    return {...?current, 'theme': 'dark', 'playback_speed': 1.25};
  });

  final settings = await vault.getJson('settings');
  print('v${settings.version}: ${settings.data}');
  await channel.shutdown();
}
```

## 4. Invariants and Constraints

- **Pure Dart only:** no Flutter SDK dependency; secure key storage is handled by the host app.
- **Zero-knowledge server:** `masterKey` never leaves the device; device-to-device sharing uses ephemeral X25519 + HKDF-SHA256 + AES-256-GCM (`WrappedVaultKey`).
- **AAD binding:** every blob is encrypted with AES-256-GCM using a fresh 12-byte random nonce and AAD `app_id:slot_key`. Tampering or cross-slot substitution throws `VaultDecryptionException`.
- **Optimistic locking:** writes and deletes require `expectedVersion`; conflicts throw `VaultVersionConflictException(expectedVersion, actualVersion)`.

## 5. Extension Points and Configuration

- Tune `chunkSize` (default 64 KiB) in `OxwaldVaultClient` for large binary backups.
- Supply a custom `VaultTransport` implementation for offline mocks or unit tests.
- Attach Bearer tokens and per-RPC deadlines via `GrpcVaultTransport.callOptionsProvider`.

## 6. Verification and Tests

```bash
cd dart/oxwald_vault && dart pub get && dart analyze && dart test
```
