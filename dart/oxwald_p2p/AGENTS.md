# `dart/oxwald_p2p` — Agent Guide

## 1. Purpose
Pure-Dart client for the Oxwald device registry, server-signed Ed25519/X25519 group key directory, and auto-reconnecting P2P peer discovery stream. Connect this package in ecosystem apps that perform peer-to-peer LAN/mesh communication or E2E key exchange across a user's devices, Family, or Teams.

## 2. Public API (`package:oxwald_p2p/oxwald_p2p.dart`)
- **Transport:**
  - `abstract interface class P2PTransport` (`registerDevice`, `updateDeviceHeartbeat`, `listMyDevices`, `revokeDevice`, `listGroupDeviceKeys`, `publishP2PEndpoint`, `watchGroupPeers`)
  - `class GrpcP2PTransport implements P2PTransport` (wraps `DevicesServiceClient` with optional `callOptionsProvider`)
- **Key Bundle Verification:**
  - `class GroupKeyBundleVerifier({Map<String, List<int>> trustedServerPublicKeys, List<int>? defaultServerPublicKey, DateTime Function()? clock, Duration clockSkew})`
    - `Future<VerifiedGroupKeys> verify(GroupDeviceKeysBundle bundle)`
    - `static Uint8List buildCanonicalPayload(GroupDeviceKeysBundle bundle)`
    - `static Future<GroupDeviceKeysBundle> signBundle(GroupDeviceKeysBundle bundle, SimpleKeyPair serverKeyPair, {String signingKeyId})`
  - `class VerifiedGroupKeys` (`groupType`, `groupId`, `peers`, `issuedAt`, `expiresAt`, `signingKeyId`, `peerByDeviceId`)
  - `class VerifiedPeerKey` (`deviceId`, `userId`, `name`, `platform`, `ed25519PublicKey`, `x25519PublicKey`, `capabilities`, `ed25519SimplePublicKey`, `x25519SimplePublicKey`)
- **Client:**
  - `class OxwaldP2PClient`:
    - `Future<Device> registerDevice({...})`
    - `void startHeartbeat({required String deviceId, Duration interval, ...})` / `void stopHeartbeat()` / `bool get isHeartbeatActive`
    - `Future<List<Device>> listMyDevices({bool includeRevoked = false})`
    - `Future<RevokeDeviceResponse> revokeDevice(String deviceId, {String reason = ''})`
    - `Future<VerifiedGroupKeys> getGroupDeviceKeys(GroupType groupType, String groupId, {bool forceRefresh = false, bool fallbackToCacheOnError = true})`
    - `Future<PeerEndpoint> publishEndpoint({...})`
    - `Stream<PeerEvent> watchGroupPeers(GroupType groupType, String groupId, {String appId = '', void Function(Object error, Duration nextRetryDelay)? onReconnect})`
    - `Future<void> dispose()`
- **Exceptions:** `OxwaldP2PException`, `InvalidKeyBundleException`, `ExpiredKeyBundleException`.

## 3. Minimal Integration Example
```dart
import 'package:oxwald_p2p/oxwald_p2p.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

Future<void> connectP2P(DevicesServiceClient stub, List<int> serverEd25519Pub) async {
  final client = OxwaldP2PClient(
    transport: GrpcP2PTransport(stub),
    keyVerifier: GroupKeyBundleVerifier(
      trustedServerPublicKeys: {'primary': serverEd25519Pub},
    ),
  );

  final keys = await client.getGroupDeviceKeys(GroupType.GROUP_TYPE_FAMILY, 'fam-1');
  print('Verified ${keys.peers.length} peer devices');

  final sub = client
      .watchGroupPeers(GroupType.GROUP_TYPE_FAMILY, 'fam-1', appId: 'oxwald.audio')
      .listen((event) => print('Peer ${event.peer.deviceId}: ${event.type}'));

  await sub.cancel();
  await client.dispose();
}
```

## 4. Invariants and Constraints
- **Pure Dart only:** Uses `package:cryptography` for Ed25519/X25519 verification with zero Flutter SDK dependency.
- **ECOSYSTEM tier only:** `DevicesService` RPCs require an `ECOSYSTEM`-tier Bearer token; `EXTERNAL` apps are rejected by the server.
- **Mandatory cryptographic verification:** `getGroupDeviceKeys()` never returns unverified peer keys. Any signature mismatch, field tampering, key-length mismatch, or expired `expires_at` throws `InvalidKeyBundleException` / `ExpiredKeyBundleException`.
- **Resilient streaming:** `watchGroupPeers()` automatically reconnects with exponential backoff (`initialReconnectDelay` up to `maxReconnectDelay`) and resets backoff upon receiving a live `PeerEvent`. Always call `dispose()` on shutdown to stop heartbeats and close active streams.

## 5. Extension & Configuration Points
- Implement `P2PTransport` to provide custom transports or deterministic test fakes without a running gRPC server.
- Pass `callOptionsProvider` to `GrpcP2PTransport` to inject rotating Bearer JWT headers.
- Configure `trustedServerPublicKeys` with multiple `signing_key_id` entries to support seamless server signing-key rotation.

## 6. Verification and Tests
Run static analysis and pure-Dart unit tests (covering real Ed25519 bundle signing/verification, tamper rejection, expiration, heartbeats, caching, and stream reconnect backoff):
```bash
cd dart/oxwald_p2p && dart pub get && dart analyze && dart test
```
