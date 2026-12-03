import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:oxwald_proto/oxwald_proto.dart';
import 'package:oxwald_vault/oxwald_vault.dart';
import 'package:test/test.dart';

class _StoredBlob {
  final String appId;
  final String slotKey;
  final int version;
  final Uint8List ciphertext;
  final Uint8List nonce;
  final Uint8List kdfSalt;
  final Timestamp updatedAt;

  _StoredBlob({
    required this.appId,
    required this.slotKey,
    required this.version,
    required this.ciphertext,
    required this.nonce,
    required this.kdfSalt,
    required this.updatedAt,
  });

  VaultBlobMeta toMeta() => VaultBlobMeta(
        appId: appId,
        slotKey: slotKey,
        version: Int64(version),
        nonce: nonce,
        kdfSalt: kdfSalt,
        sizeBytes: Int64(ciphertext.length),
        updatedAt: updatedAt,
      );
}

class _InMemoryVaultTransport implements VaultTransport {
  final Map<String, _StoredBlob> _store = {};
  final int downloadChunkSize;
  int lastUploadedChunkCount = 0;

  /// Optional hook invoked right before upload commits (to inject conflicts).
  Future<void> Function(String key, int expectedVersion)? beforeUpload;

  _InMemoryVaultTransport({this.downloadChunkSize = 16 * 1024});

  String _key(String appId, String slotKey) => '$appId::$slotKey';

  @override
  Future<List<VaultBlobMeta>> getVaultMeta({
    required String appId,
    String slotKey = '',
  }) async {
    if (slotKey.isNotEmpty) {
      final blob = _store[_key(appId, slotKey)];
      if (blob == null) {
        throw VaultNotFoundException(slotKey);
      }
      return [blob.toMeta()];
    }
    return [
      for (final blob in _store.values)
        if (blob.appId == appId) blob.toMeta(),
    ];
  }

  @override
  Future<VaultBlobMeta> uploadBlob(Stream<UploadBlobRequest> chunks) async {
    final received = <VaultBlobChunk>[];
    await for (final req in chunks) {
      received.add(req.chunk);
    }
    lastUploadedChunkCount = received.length;

    final first = received.first;
    final key = _key(first.appId, first.slotKey);
    final expected = first.expectedVersion.toInt();

    if (beforeUpload != null) {
      await beforeUpload!(key, expected);
    }

    final existing = _store[key];
    final actual = existing?.version ?? 0;
    if (actual != expected) {
      throw VaultVersionConflictException(
        expectedVersion: expected,
        actualVersion: actual,
        slotKey: first.slotKey,
      );
    }

    final builder = BytesBuilder(copy: false);
    for (final c in received) {
      builder.add(c.ciphertext);
    }

    final saved = _StoredBlob(
      appId: first.appId,
      slotKey: first.slotKey,
      version: actual + 1,
      ciphertext: builder.takeBytes(),
      nonce: Uint8List.fromList(first.nonce),
      kdfSalt: Uint8List.fromList(first.kdfSalt),
      updatedAt: Timestamp.fromDateTime(DateTime.now().toUtc()),
    );
    _store[key] = saved;
    return saved.toMeta();
  }

  @override
  Stream<DownloadBlobResponse> downloadBlob({
    required String appId,
    required String slotKey,
    int ifVersionNe = 0,
  }) async* {
    final blob = _store[_key(appId, slotKey)];
    if (blob == null) {
      throw VaultNotFoundException(slotKey);
    }

    final total = blob.ciphertext.length;
    var offset = 0;
    var index = 0;
    do {
      final end = (offset + downloadChunkSize) < total
          ? offset + downloadChunkSize
          : total;
      yield DownloadBlobResponse(
        chunk: VaultBlobChunk(
          appId: blob.appId,
          slotKey: blob.slotKey,
          version: Int64(blob.version),
          chunkIndex: Int64(index),
          isFinal: end >= total,
          ciphertext: blob.ciphertext.sublist(offset, end),
          nonce: index == 0 ? blob.nonce : const <int>[],
          kdfSalt: index == 0 ? blob.kdfSalt : const <int>[],
          sizeBytes: Int64(total),
          updatedAt: blob.updatedAt,
        ),
      );
      offset = end;
      index += 1;
    } while (offset < total);
  }

  @override
  Future<bool> deleteBlob({
    required String appId,
    required String slotKey,
    required int expectedVersion,
  }) async {
    final key = _key(appId, slotKey);
    final existing = _store[key];
    if (existing == null) {
      throw VaultNotFoundException(slotKey);
    }
    if (existing.version != expectedVersion) {
      throw VaultVersionConflictException(
        expectedVersion: expectedVersion,
        actualVersion: existing.version,
        slotKey: slotKey,
      );
    }
    _store.remove(key);
    return true;
  }
}

class _TestGrpcVaultService extends VaultServiceBase {
  final _InMemoryVaultTransport backing = _InMemoryVaultTransport();

  @override
  Future<GetVaultMetaResponse> getVaultMeta(
    grpc.ServiceCall call,
    GetVaultMetaRequest request,
  ) async {
    try {
      final metas = await backing.getVaultMeta(
        appId: request.appId,
        slotKey: request.slotKey,
      );
      return GetVaultMetaResponse(blobs: metas);
    } on VaultNotFoundException catch (e) {
      throw grpc.GrpcError.notFound(e.message);
    }
  }

  @override
  Future<UploadBlobResponse> uploadBlob(
    grpc.ServiceCall call,
    Stream<UploadBlobRequest> request,
  ) async {
    try {
      final meta = await backing.uploadBlob(request);
      return UploadBlobResponse(meta: meta);
    } on VaultVersionConflictException catch (e) {
      throw grpc.GrpcError.aborted(
        'version conflict actual_version=${e.actualVersion}',
      );
    }
  }

  @override
  Stream<DownloadBlobResponse> downloadBlob(
    grpc.ServiceCall call,
    DownloadBlobRequest request,
  ) async* {
    try {
      await for (final chunk in backing.downloadBlob(
        appId: request.appId,
        slotKey: request.slotKey,
        ifVersionNe: request.ifVersionNe.toInt(),
      )) {
        yield chunk;
      }
    } on VaultNotFoundException catch (e) {
      throw grpc.GrpcError.notFound(e.message);
    }
  }

  @override
  Future<DeleteBlobResponse> deleteBlob(
    grpc.ServiceCall call,
    DeleteBlobRequest request,
  ) async {
    try {
      final deleted = await backing.deleteBlob(
        appId: request.appId,
        slotKey: request.slotKey,
        expectedVersion: request.expectedVersion.toInt(),
      );
      return DeleteBlobResponse(deleted: deleted);
    } on VaultNotFoundException catch (e) {
      throw grpc.GrpcError.notFound(e.message);
    } on VaultVersionConflictException catch (e) {
      throw grpc.GrpcError.aborted(
        'version conflict actual_version=${e.actualVersion}',
      );
    }
  }
}

void main() {
  group('OxwaldVaultClient', () {
    late VaultKeyManager keyManager;
    late SecretKey masterKey;
    late Uint8List kdfSalt;
    late _InMemoryVaultTransport transport;
    late OxwaldVaultClient client;

    setUp(() {
      keyManager = VaultKeyManager();
      masterKey = keyManager.generateMasterKey();
      kdfSalt = keyManager.generateSalt();
      transport = _InMemoryVaultTransport(downloadChunkSize: 16 * 1024);
      client = OxwaldVaultClient(
        appId: 'oxwald.player',
        masterKey: masterKey,
        transport: transport,
        kdfSalt: kdfSalt,
        chunkSize: 32 * 1024,
      );
    });

    test('JSON settings roundtrip, metadata listing, and delete', () async {
      expect(await client.getMeta('settings'), isNull);

      final created = await client.putJson('settings', {
        'volume': 0.8,
        'equalizer': [1, 2, 3],
      });
      expect(created.version.toInt(), equals(1));

      final fetched = await client.getJson('settings');
      expect(fetched.version, equals(1));
      expect(fetched.data['volume'], equals(0.8));
      expect(fetched.data['equalizer'], equals([1, 2, 3]));
      expect(fetched.kdfSalt, equals(kdfSalt));
      expect(fetched.updatedAt, isNotNull);

      final meta = await client.getMeta('settings');
      expect(meta, isNotNull);
      expect(meta!.version.toInt(), equals(1));

      final allMeta = await client.listMeta();
      expect(allMeta.length, equals(1));

      // Stale delete fails with VaultVersionConflictException.
      await expectLater(
        client.delete('settings', expectedVersion: 0),
        throwsA(
          isA<VaultVersionConflictException>()
              .having((e) => e.expectedVersion, 'expectedVersion', 0)
              .having((e) => e.actualVersion, 'actualVersion', 1),
        ),
      );

      expect(await client.delete('settings', expectedVersion: 1), isTrue);
      expect(await client.getMeta('settings'), isNull);
      await expectLater(
        client.getJson('settings'),
        throwsA(isA<VaultNotFoundException>()),
      );
    });

    test('streams multi-chunk binary payload upload and download', () async {
      // 180 KiB payload -> 6 upload chunks at 32 KiB, 12 download chunks at 16 KiB.
      final backupBytes = Uint8List.fromList(
        List<int>.generate(180 * 1024, (i) => (i * 31 + 7) & 0xFF),
      );

      final meta = await client.putBytes('player_db_backup', backupBytes);
      expect(meta.version.toInt(), equals(1));
      expect(transport.lastUploadedChunkCount, greaterThan(1));

      final downloaded = await client.getBytes('player_db_backup');
      expect(downloaded.version, equals(1));
      expect(downloaded.bytes, equals(backupBytes));
    });

    test('optimistic locking throws conflict and updateWithRetry resolves it', () async {
      await client.putJson('prefs', {'counter': 1, 'fromPeer': false});

      // Direct stale write throws VaultVersionConflictException.
      await expectLater(
        client.putJson('prefs', {'counter': 99}, expectedVersion: 0),
        throwsA(
          isA<VaultVersionConflictException>()
              .having((e) => e.expectedVersion, 'expectedVersion', 0)
              .having((e) => e.actualVersion, 'actualVersion', 1),
        ),
      );

      // Simulate a concurrent peer writing version 2 right before our first attempt.
      var injectedConflict = false;
      transport.beforeUpload = (key, expected) async {
        if (!injectedConflict && expected == 1) {
          injectedConflict = true;
          transport.beforeUpload = null;
          // Another device updates the same slot concurrently.
          await client.putJson(
            'prefs',
            {'counter': 2, 'fromPeer': true},
            expectedVersion: 1,
          );
        }
      };

      var attempts = 0;
      final meta = await client.updateWithRetry('prefs', (current) {
        attempts += 1;
        final next = Map<String, dynamic>.from(current ?? {});
        next['counter'] = (next['counter'] as int? ?? 0) + 10;
        return next;
      });

      expect(attempts, equals(2));
      expect(meta.version.toInt(), equals(3));

      final finalState = await client.getJson('prefs');
      expect(finalState.data['fromPeer'], isTrue);
      expect(finalState.data['counter'], equals(12));

      // updateWithRetry on a non-existent slot initializes from null.
      final createdMeta = await client.updateWithRetry('new_slot', (current) {
        expect(current, isNull);
        return {'initialized': true};
      });
      expect(createdMeta.version.toInt(), equals(1));
    });

    test('updateWithRetry rethrows when maxRetries is exhausted', () async {
      await client.putJson('contended', {'v': 1});

      transport.beforeUpload = (key, expected) async {
        throw VaultVersionConflictException(
          expectedVersion: expected,
          actualVersion: expected + 1,
          slotKey: 'contended',
        );
      };

      var attempts = 0;
      await expectLater(
        client.updateWithRetry(
          'contended',
          (current) {
            attempts += 1;
            return {'v': attempts};
          },
          maxRetries: 2,
        ),
        throwsA(isA<VaultVersionConflictException>()),
      );
      expect(attempts, equals(3)); // 1 initial + 2 retries
    });

    test('GrpcVaultTransport works end-to-end over loopback gRPC', () async {
      final service = _TestGrpcVaultService();
      final server = grpc.Server.create(services: [service]);
      await server.serve(address: '127.0.0.1', port: 0);

      final channel = grpc.ClientChannel(
        '127.0.0.1',
        port: server.port!,
        options: const grpc.ChannelOptions(
          credentials: grpc.ChannelCredentials.insecure(),
        ),
      );

      try {
        final stub = VaultServiceClient(channel);
        final grpcTransport = GrpcVaultTransport(
          stub,
          callOptionsProvider: () => grpc.CallOptions(
            metadata: {'authorization': 'Bearer test-vault-token'},
          ),
        );

        final grpcClient = OxwaldVaultClient(
          appId: 'oxwald.food',
          masterKey: masterKey,
          transport: grpcTransport,
          kdfSalt: kdfSalt,
          chunkSize: 1024,
        );

        // Missing slot -> VaultNotFoundException.
        await expectLater(
          grpcClient.getJson('missing'),
          throwsA(isA<VaultNotFoundException>()),
        );

        // Multi-chunk upload & download over real gRPC streaming.
        final payload = Uint8List.fromList(List.generate(3500, (i) => i & 0xFF));
        final meta = await grpcClient.putBytes('fridge_db', payload);
        expect(meta.version.toInt(), equals(1));

        final fetched = await grpcClient.getBytes('fridge_db');
        expect(fetched.bytes, equals(payload));
        expect(fetched.version, equals(1));

        // Conflict maps gRPC ABORTED -> VaultVersionConflictException with actualVersion.
        await expectLater(
          grpcClient.putBytes('fridge_db', payload, expectedVersion: 0),
          throwsA(
            isA<VaultVersionConflictException>()
                .having((e) => e.expectedVersion, 'expectedVersion', 0)
                .having((e) => e.actualVersion, 'actualVersion', 1),
          ),
        );

        expect(await grpcClient.delete('fridge_db', expectedVersion: 1), isTrue);
      } finally {
        await channel.shutdown();
        await server.shutdown();
      }
    });
  });
}
