import 'package:oxwald_proto/oxwald_proto.dart';

/// Transport abstraction for `oxwald.id.v1.DevicesService`.
///
/// Allows injecting [GrpcP2PTransport] in production and deterministic fakes
/// in unit tests.
abstract interface class P2PTransport {
  Future<Device> registerDevice(RegisterDeviceRequest request);

  Future<UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat(
    UpdateDeviceHeartbeatRequest request,
  );

  Future<List<Device>> listMyDevices({bool includeRevoked = false});

  Future<RevokeDeviceResponse> revokeDevice(RevokeDeviceRequest request);

  Future<GroupDeviceKeysBundle> listGroupDeviceKeys(
    ListGroupDeviceKeysRequest request,
  );

  Future<PeerEndpoint> publishP2PEndpoint(PublishP2PEndpointRequest request);

  Stream<PeerEvent> watchGroupPeers(WatchGroupPeersRequest request);
}
