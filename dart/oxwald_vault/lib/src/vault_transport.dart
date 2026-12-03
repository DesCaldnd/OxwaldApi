import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:oxwald_proto/oxwald_proto.dart';

import 'vault_exceptions.dart';

/// Pluggable transport abstraction for `oxwald.id.v1.VaultService`.
abstract interface class VaultTransport {
  /// Fetches metadata for [slotKey] (or all slots of [appId] when empty).
  Future<List<VaultBlobMeta>> getVaultMeta({
    required String appId,
    String slotKey = '',
  });

  /// Streams encrypted blob chunks to the server and returns updated metadata.
  Future<VaultBlobMeta> uploadBlob(Stream<UploadBlobRequest> chunks);

  /// Streams encrypted blob chunks from the server.
  Stream<DownloadBlobResponse> downloadBlob({
    required String appId,
    required String slotKey,
    int ifVersionNe = 0,
  });

  /// Deletes a vault slot guarded by optimistic locking [expectedVersion].
  Future<bool> deleteBlob({
    required String appId,
    required String slotKey,
    required int expectedVersion,
  });
}

/// gRPC implementation of [VaultTransport] wrapping [VaultServiceClient].
class GrpcVaultTransport implements VaultTransport {
  /// Generated gRPC client stub for `oxwald.id.v1.VaultService`.
  final VaultServiceClient client;

  /// Optional provider invoked per RPC to attach dynamic [grpc.CallOptions]
  /// (e.g., Bearer token metadata or deadlines).
  final grpc.CallOptions? Function()? callOptionsProvider;

  /// Creates a gRPC vault transport wrapping [client].
  const GrpcVaultTransport(
    this.client, {
    this.callOptionsProvider,
  });

  @override
  Future<List<VaultBlobMeta>> getVaultMeta({
    required String appId,
    String slotKey = '',
  }) async {
    try {
      final response = await client.getVaultMeta(
        GetVaultMetaRequest(appId: appId, slotKey: slotKey),
        options: callOptionsProvider?.call(),
      );
      return response.blobs;
    } on grpc.GrpcError catch (error) {
      throw _mapGrpcError(error, slotKey: slotKey);
    }
  }

  @override
  Future<VaultBlobMeta> uploadBlob(Stream<UploadBlobRequest> chunks) async {
    var slotKey = '';
    var expectedVersion = 0;

    final inspected = chunks.map((req) {
      if (req.hasChunk()) {
        slotKey = req.chunk.slotKey;
        expectedVersion = req.chunk.expectedVersion.toInt();
      }
      return req;
    });

    try {
      final response = await client.uploadBlob(
        inspected,
        options: callOptionsProvider?.call(),
      );
      return response.meta;
    } on grpc.GrpcError catch (error) {
      throw _mapGrpcError(
        error,
        slotKey: slotKey,
        expectedVersion: expectedVersion,
      );
    }
  }

  @override
  Stream<DownloadBlobResponse> downloadBlob({
    required String appId,
    required String slotKey,
    int ifVersionNe = 0,
  }) async* {
    final stream = client.downloadBlob(
      DownloadBlobRequest(
        appId: appId,
        slotKey: slotKey,
        ifVersionNe: Int64(ifVersionNe),
      ),
      options: callOptionsProvider?.call(),
    );

    try {
      await for (final response in stream) {
        yield response;
      }
    } on grpc.GrpcError catch (error) {
      throw _mapGrpcError(error, slotKey: slotKey);
    }
  }

  @override
  Future<bool> deleteBlob({
    required String appId,
    required String slotKey,
    required int expectedVersion,
  }) async {
    try {
      final response = await client.deleteBlob(
        DeleteBlobRequest(
          appId: appId,
          slotKey: slotKey,
          expectedVersion: Int64(expectedVersion),
        ),
        options: callOptionsProvider?.call(),
      );
      return response.deleted;
    } on grpc.GrpcError catch (error) {
      throw _mapGrpcError(
        error,
        slotKey: slotKey,
        expectedVersion: expectedVersion,
      );
    }
  }

  static Exception _mapGrpcError(
    grpc.GrpcError error, {
    String slotKey = '',
    int expectedVersion = 0,
  }) {
    if (error.code == grpc.StatusCode.notFound) {
      return VaultNotFoundException(slotKey);
    }
    if (error.code == grpc.StatusCode.aborted ||
        error.code == grpc.StatusCode.failedPrecondition) {
      final actual = _extractActualVersion(error);
      return VaultVersionConflictException(
        expectedVersion: expectedVersion,
        actualVersion: actual,
        slotKey: slotKey,
      );
    }
    return error;
  }

  static int? _extractActualVersion(grpc.GrpcError error) {
    final trailerVal = error.trailers?['x-vault-actual-version'] ??
        error.trailers?['actual-version'];
    if (trailerVal != null) {
      final parsed = int.tryParse(trailerVal);
      if (parsed != null) {
        return parsed;
      }
    }
    final msg = error.message;
    if (msg != null) {
      final match = RegExp(
        r'actual(?:[_\s]?version)?[_\s:=]+(\d+)',
        caseSensitive: false,
      ).firstMatch(msg);
      if (match != null) {
        return int.tryParse(match.group(1)!);
      }
    }
    return null;
  }
}
