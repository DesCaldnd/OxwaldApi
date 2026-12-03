import 'dart:async';
import 'dart:convert';

import 'package:grpc/grpc.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

/// Transport interface for emitting events and resolving file handlers on the
/// Oxwald Event -> Action bus.
abstract interface class ActionDispatcher {
  Future<EmitEventResponse> emitEvent({
    required String appId,
    required String eventType,
    required Map<String, Object?> payload,
    String? userId,
    String? groupId,
  });

  Future<List<ResolvedFileHandler>> resolveRemoteFileHandlers(
    String filename, {
    String? mimeType,
  });
}

/// gRPC-backed [ActionDispatcher] wrapping [ActionServiceClient].
class GrpcActionDispatcher implements ActionDispatcher {
  GrpcActionDispatcher(
    this._client, {
    FutureOr<CallOptions?> Function()? callOptionsProvider,
  }) : _callOptionsProvider = callOptionsProvider;

  final ActionServiceClient _client;
  final FutureOr<CallOptions?> Function()? _callOptionsProvider;

  @override
  Future<EmitEventResponse> emitEvent({
    required String appId,
    required String eventType,
    required Map<String, Object?> payload,
    String? userId,
    String? groupId,
  }) async {
    final request = EmitEventRequest(
      appId: appId,
      eventType: eventType,
      payloadJson: jsonEncode(payload),
    );
    if (userId != null && userId.isNotEmpty) {
      request.userId = userId;
    }
    if (groupId != null && groupId.isNotEmpty) {
      request.groupId = groupId;
    }
    final options = await _callOptionsProvider?.call();
    return _client.emitEvent(request, options: options);
  }

  @override
  Future<List<ResolvedFileHandler>> resolveRemoteFileHandlers(
    String filename, {
    String? mimeType,
  }) async {
    final request = ResolveFileHandlerRequest(filename: filename);
    if (mimeType != null && mimeType.isNotEmpty) {
      request.mimeType = mimeType;
    }
    final options = await _callOptionsProvider?.call();
    final response = await _client.resolveFileHandler(request, options: options);
    return List<ResolvedFileHandler>.unmodifiable(response.handlers);
  }
}
