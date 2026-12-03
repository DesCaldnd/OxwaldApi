import 'dart:async';

import 'package:grpc/grpc.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

import 'p2p_transport.dart';

/// gRPC-backed [P2PTransport] wrapping [DevicesServiceClient].
class GrpcP2PTransport implements P2PTransport {
  GrpcP2PTransport(
    this._client, {
    FutureOr<CallOptions?> Function()? callOptionsProvider,
  }) : _callOptionsProvider = callOptionsProvider;

  final DevicesServiceClient _client;
  final FutureOr<CallOptions?> Function()? _callOptionsProvider;

  @override
  Future<Device> registerDevice(RegisterDeviceRequest request) async {
    final options = await _callOptionsProvider?.call();
    final response = await _client.registerDevice(request, options: options);
    return response.device;
  }

  @override
  Future<UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat(
    UpdateDeviceHeartbeatRequest request,
  ) async {
    final options = await _callOptionsProvider?.call();
    return _client.updateDeviceHeartbeat(request, options: options);
  }

  @override
  Future<List<Device>> listMyDevices({bool includeRevoked = false}) async {
    final options = await _callOptionsProvider?.call();
    final response = await _client.listMyDevices(
      ListMyDevicesRequest(includeRevoked: includeRevoked),
      options: options,
    );
    return List<Device>.unmodifiable(response.devices);
  }

  @override
  Future<RevokeDeviceResponse> revokeDevice(RevokeDeviceRequest request) async {
    final options = await _callOptionsProvider?.call();
    return _client.revokeDevice(request, options: options);
  }

  @override
  Future<GroupDeviceKeysBundle> listGroupDeviceKeys(
    ListGroupDeviceKeysRequest request,
  ) async {
    final options = await _callOptionsProvider?.call();
    final response = await _client.listGroupDeviceKeys(request, options: options);
    return response.bundle;
  }

  @override
  Future<PeerEndpoint> publishP2PEndpoint(
    PublishP2PEndpointRequest request,
  ) async {
    final options = await _callOptionsProvider?.call();
    final response = await _client.publishP2PEndpoint(request, options: options);
    return response.endpoint;
  }

  @override
  Stream<PeerEvent> watchGroupPeers(WatchGroupPeersRequest request) async* {
    final options = await _callOptionsProvider?.call();
    final responseStream = _client.watchGroupPeers(request, options: options);
    await for (final response in responseStream) {
      if (response.hasEvent()) {
        yield response.event;
      }
    }
  }
}
