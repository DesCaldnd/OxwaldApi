import 'dart:async';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:oxwald_p2p/oxwald_p2p.dart';
import 'package:oxwald_proto/oxwald_proto.dart';
import 'package:test/test.dart';

class _FakeP2PTransport implements P2PTransport {
  final List<Device> devices = <Device>[];
  final List<UpdateDeviceHeartbeatRequest> heartbeats =
      <UpdateDeviceHeartbeatRequest>[];
  final List<PublishP2PEndpointRequest> publishedEndpoints =
      <PublishP2PEndpointRequest>[];
  final List<String> revokedIds = <String>[];

  GroupDeviceKeysBundle? nextBundle;
  bool failListGroupKeys = false;
  int listGroupKeysCalls = 0;

  final List<Stream<PeerEvent> Function(WatchGroupPeersRequest)> watchFactories =
      <Stream<PeerEvent> Function(WatchGroupPeersRequest)>[];
  int watchCalls = 0;

  @override
  Future<Device> registerDevice(RegisterDeviceRequest request) async {
    final device = Device(
      deviceId: 'dev-${devices.length + 1}',
      userId: 'user-1',
      name: request.name,
      platform: request.platform,
      ed25519Pub: request.ed25519Pub,
      x25519Pub: request.x25519Pub,
      capabilities: request.capabilities,
      lanEndpoints: request.lanEndpoints,
    );
    devices.add(device);
    return device;
  }

  @override
  Future<UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat(
    UpdateDeviceHeartbeatRequest request,
  ) async {
    heartbeats.add(request);
    return UpdateDeviceHeartbeatResponse(
      lastSeenAt: Timestamp.fromDateTime(DateTime.now().toUtc()),
    );
  }

  @override
  Future<List<Device>> listMyDevices({bool includeRevoked = false}) async {
    return List<Device>.unmodifiable(devices);
  }

  @override
  Future<RevokeDeviceResponse> revokeDevice(RevokeDeviceRequest request) async {
    revokedIds.add(request.deviceId);
    return RevokeDeviceResponse(
      revokedAt: Timestamp.fromDateTime(DateTime.now().toUtc()),
    );
  }

  @override
  Future<GroupDeviceKeysBundle> listGroupDeviceKeys(
    ListGroupDeviceKeysRequest request,
  ) async {
    listGroupKeysCalls++;
    if (failListGroupKeys) {
      throw const SocketException('Network unreachable');
    }
    return nextBundle!;
  }

  @override
  Future<PeerEndpoint> publishP2PEndpoint(
    PublishP2PEndpointRequest request,
  ) async {
    publishedEndpoints.add(request);
    final endpoint = PeerEndpoint(
      deviceId: request.deviceId,
      userId: 'user-1',
      appId: request.appId,
      addresses: request.addresses,
      capabilities: request.capabilities,
    );
    endpoint.metadata.addAll(request.metadata);
    return endpoint;
  }

  @override
  Stream<PeerEvent> watchGroupPeers(WatchGroupPeersRequest request) {
    final idx = watchCalls++;
    if (idx < watchFactories.length) {
      return watchFactories[idx](request);
    }
    return const Stream<PeerEvent>.empty();
  }
}

void main() {
  late SimpleKeyPair serverKeyPair;
  late SimplePublicKey serverPublicKey;
  late List<int> peerEdPub;
  late List<int> peerXPub;

  setUp(() async {
    serverKeyPair = await Ed25519().newKeyPair();
    serverPublicKey = await serverKeyPair.extractPublicKey();

    final peerEd = await Ed25519().newKeyPair();
    peerEdPub = (await peerEd.extractPublicKey()).bytes;

    final peerX = await X25519().newKeyPair();
    peerXPub = (await peerX.extractPublicKey()).bytes;
  });

  GroupDeviceKeysBundle buildUnsignedBundle({
    DateTime? issuedAt,
    DateTime? expiresAt,
  }) {
    final now = DateTime.utc(2026, 5, 1, 12, 0, 0);
    return GroupDeviceKeysBundle(
      groupType: GroupType.GROUP_TYPE_FAMILY,
      groupId: 'fam-1',
      devices: <DeviceKeyEntry>[
        DeviceKeyEntry(
          deviceId: 'dev-1',
          userId: 'user-1',
          name: 'Living Room Node',
          platform: DevicePlatform.DEVICE_PLATFORM_LINUX,
          ed25519Pub: peerEdPub,
          x25519Pub: peerXPub,
          capabilities: <String>['audio:sink'],
        ),
      ],
      issuedAt: Timestamp.fromDateTime(issuedAt ?? now),
      expiresAt: Timestamp.fromDateTime(
        expiresAt ?? now.add(const Duration(hours: 1)),
      ),
    );
  }

  group('GroupKeyBundleVerifier', () {
    test('verifies a validly Ed25519-signed GroupDeviceKeysBundle', () async {
      final now = DateTime.utc(2026, 5, 1, 12, 10, 0);
      final signed = await GroupKeyBundleVerifier.signBundle(
        buildUnsignedBundle(),
        serverKeyPair,
        signingKeyId: 'srv-key-1',
      );

      final verifier = GroupKeyBundleVerifier(
        trustedServerPublicKeys: <String, List<int>>{
          'srv-key-1': serverPublicKey.bytes,
        },
        clock: () => now,
      );

      final verified = await verifier.verify(signed);
      expect(verified.groupType, equals(GroupType.GROUP_TYPE_FAMILY));
      expect(verified.groupId, equals('fam-1'));
      expect(verified.signingKeyId, equals('srv-key-1'));
      expect(verified.peers.length, equals(1));
      expect(verified.peerByDeviceId('dev-1')?.ed25519PublicKey, equals(peerEdPub));
      expect(verified.peerByDeviceId('dev-1')?.x25519PublicKey, equals(peerXPub));
    });

    test('rejects tampered bundle fields or tampered signature', () async {
      final now = DateTime.utc(2026, 5, 1, 12, 10, 0);
      final signed = await GroupKeyBundleVerifier.signBundle(
        buildUnsignedBundle(),
        serverKeyPair,
        signingKeyId: 'srv-key-1',
      );

      final verifier = GroupKeyBundleVerifier(
        trustedServerPublicKeys: <String, List<int>>{
          'srv-key-1': serverPublicKey.bytes,
        },
        clock: () => now,
      );

      // 1. Tamper with peer X25519 key in outer bundle message.
      final tamperedFieldBundle = GroupDeviceKeysBundle.fromBuffer(
        signed.writeToBuffer(),
      );
      final badKey = List<int>.from(peerXPub);
      badKey[0] ^= 0xff;
      tamperedFieldBundle.devices.first.x25519Pub = badKey;

      await expectLater(
        () => verifier.verify(tamperedFieldBundle),
        throwsA(isA<InvalidKeyBundleException>()),
      );

      // 2. Tamper with raw signature byte.
      final tamperedSigBundle = GroupDeviceKeysBundle.fromBuffer(
        signed.writeToBuffer(),
      );
      final badSig = List<int>.from(tamperedSigBundle.serverSignatureEd25519);
      badSig[0] ^= 0x01;
      tamperedSigBundle.serverSignatureEd25519 = badSig;

      await expectLater(
        () => verifier.verify(tamperedSigBundle),
        throwsA(isA<InvalidKeyBundleException>()),
      );

      // 3. Reject unknown signing_key_id.
      final unknownKeyBundle = GroupDeviceKeysBundle.fromBuffer(
        signed.writeToBuffer(),
      )..signingKeyId = 'unknown-key';

      await expectLater(
        () => verifier.verify(unknownKeyBundle),
        throwsA(isA<InvalidKeyBundleException>()),
      );
    });

    test('rejects expired bundles', () async {
      final signed = await GroupKeyBundleVerifier.signBundle(
        buildUnsignedBundle(
          issuedAt: DateTime.utc(2026, 5, 1, 10, 0, 0),
          expiresAt: DateTime.utc(2026, 5, 1, 11, 0, 0),
        ),
        serverKeyPair,
        signingKeyId: 'srv-key-1',
      );

      final verifier = GroupKeyBundleVerifier(
        trustedServerPublicKeys: <String, List<int>>{
          'srv-key-1': serverPublicKey.bytes,
        },
        clock: () => DateTime.utc(2026, 5, 1, 11, 5, 0),
      );

      await expectLater(
        () => verifier.verify(signed),
        throwsA(isA<ExpiredKeyBundleException>()),
      );
    });
  });

  group('OxwaldP2PClient', () {
    late _FakeP2PTransport transport;
    late DateTime fakeNow;
    late OxwaldP2PClient client;

    setUp(() {
      transport = _FakeP2PTransport();
      fakeNow = DateTime.utc(2026, 5, 1, 12, 10, 0);
      client = OxwaldP2PClient(
        transport: transport,
        keyVerifier: GroupKeyBundleVerifier(
          trustedServerPublicKeys: <String, List<int>>{
            'srv-key-1': serverPublicKey.bytes,
          },
          clock: () => fakeNow,
        ),
        initialReconnectDelay: const Duration(milliseconds: 20),
        maxReconnectDelay: const Duration(milliseconds: 80),
        reconnectBackoffFactor: 2.0,
        keyCacheTtl: const Duration(minutes: 5),
        clock: () => fakeNow,
      );
    });

    tearDown(() async {
      await client.dispose();
    });

    test('registerDevice, listMyDevices, revokeDevice, and publishEndpoint', () async {
      final registered = await client.registerDevice(
        name: 'Workstation',
        platform: DevicePlatform.DEVICE_PLATFORM_LINUX,
        ed25519PublicKey: peerEdPub,
        x25519PublicKey: peerXPub,
        capabilities: const <String>['storage:raid'],
        lanEndpoints: const <String>['192.168.1.20:4242'],
      );
      expect(registered.deviceId, equals('dev-1'));

      final list = await client.listMyDevices();
      expect(list.length, equals(1));

      final endpoint = await client.publishEndpoint(
        deviceId: registered.deviceId,
        appId: 'oxwald.audio',
        addresses: const <String>['192.168.1.20:5000'],
        metadata: const <String, String>{'codec': 'opus'},
      );
      expect(endpoint.appId, equals('oxwald.audio'));
      expect(endpoint.metadata['codec'], equals('opus'));

      await client.revokeDevice(registered.deviceId, reason: 'lost');
      expect(transport.revokedIds, contains('dev-1'));
    });

    test('startHeartbeat sends periodic heartbeats and stopHeartbeat halts them', () async {
      client.startHeartbeat(
        deviceId: 'dev-1',
        interval: const Duration(milliseconds: 25),
        capabilitiesProvider: () => const <String>['audio:sink'],
      );
      expect(client.isHeartbeatActive, isTrue);

      await Future<void>.delayed(const Duration(milliseconds: 70));
      client.stopHeartbeat();
      expect(client.isHeartbeatActive, isFalse);

      final countAfterStop = transport.heartbeats.length;
      expect(countAfterStop, greaterThanOrEqualTo(2));

      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(transport.heartbeats.length, equals(countAfterStop));
    });

    test('getGroupDeviceKeys verifies, caches, and falls back to valid cache on error', () async {
      transport.nextBundle = await GroupKeyBundleVerifier.signBundle(
        buildUnsignedBundle(),
        serverKeyPair,
        signingKeyId: 'srv-key-1',
      );

      final first = await client.getGroupDeviceKeys(
        GroupType.GROUP_TYPE_FAMILY,
        'fam-1',
      );
      expect(first.peers.length, equals(1));
      expect(transport.listGroupKeysCalls, equals(1));

      // Within cache TTL -> returns cached without RPC.
      final second = await client.getGroupDeviceKeys(
        GroupType.GROUP_TYPE_FAMILY,
        'fam-1',
      );
      expect(second.peers.length, equals(1));
      expect(transport.listGroupKeysCalls, equals(1));

      // Advance past cache TTL (but before bundle expiresAt), simulate network outage -> fallback.
      fakeNow = fakeNow.add(const Duration(minutes: 10));
      transport.failListGroupKeys = true;

      final fallback = await client.getGroupDeviceKeys(
        GroupType.GROUP_TYPE_FAMILY,
        'fam-1',
      );
      expect(fallback.peers.length, equals(1));
      expect(transport.listGroupKeysCalls, equals(2));
    });

    test('watchGroupPeers automatically reconnects with exponential backoff', () async {
      final reconnectDelays = <Duration>[];

      // Attempt 0: fails immediately.
      transport.watchFactories.add(
        (_) => Stream<PeerEvent>.error(const SocketException('Disconnected 1')),
      );
      // Attempt 1: fails immediately (backoff doubles).
      transport.watchFactories.add(
        (_) => Stream<PeerEvent>.error(const SocketException('Disconnected 2')),
      );
      // Attempt 2: emits an online peer event and stays open until cancelled.
      final thirdController = StreamController<PeerEvent>();
      transport.watchFactories.add((_) {
        Future<void>.microtask(() {
          if (!thirdController.isClosed) {
            thirdController.add(
              PeerEvent(
                type: PeerEventType.PEER_EVENT_TYPE_ONLINE,
                peer: PeerEndpoint(
                  deviceId: 'dev-peer-2',
                  appId: 'oxwald.audio',
                  addresses: <String>['10.0.0.5:9000'],
                ),
              ),
            );
          }
        });
        return thirdController.stream;
      });

      final received = <PeerEvent>[];
      final completer = Completer<void>();

      final sub = client
          .watchGroupPeers(
            GroupType.GROUP_TYPE_FAMILY,
            'fam-1',
            appId: 'oxwald.audio',
            onReconnect: (_, delay) => reconnectDelays.add(delay),
          )
          .listen((event) {
        received.add(event);
        if (!completer.isCompleted) {
          completer.complete();
        }
      });

      await completer.future.timeout(const Duration(seconds: 2));
      await sub.cancel();
      await thirdController.close();

      expect(received.length, equals(1));
      expect(received.single.peer.deviceId, equals('dev-peer-2'));
      expect(reconnectDelays, equals(<Duration>[
        const Duration(milliseconds: 20),
        const Duration(milliseconds: 40),
      ]));
      expect(transport.watchCalls, equals(3));
    });
  });
}
