// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/devices.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'devices.pb.dart' as $0;

export 'devices.pb.dart';

/// Device registry, E2E public key directory, and P2P peer discovery.
@$pb.GrpcServiceName('oxwald.id.v1.DevicesService')
class DevicesServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  DevicesServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.RegisterDeviceResponse> registerDevice(
    $0.RegisterDeviceRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$registerDevice, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat(
    $0.UpdateDeviceHeartbeatRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateDeviceHeartbeat, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListMyDevicesResponse> listMyDevices(
    $0.ListMyDevicesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listMyDevices, request, options: options);
  }

  $grpc.ResponseFuture<$0.RevokeDeviceResponse> revokeDevice(
    $0.RevokeDeviceRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$revokeDevice, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListGroupDeviceKeysResponse> listGroupDeviceKeys(
    $0.ListGroupDeviceKeysRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listGroupDeviceKeys, request, options: options);
  }

  $grpc.ResponseFuture<$0.PublishP2PEndpointResponse> publishP2PEndpoint(
    $0.PublishP2PEndpointRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$publishP2PEndpoint, request, options: options);
  }

  $grpc.ResponseStream<$0.WatchGroupPeersResponse> watchGroupPeers(
    $0.WatchGroupPeersRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchGroupPeers, $async.Stream.fromIterable([request]),
        options: options);
  }

  // method descriptors

  static final _$registerDevice =
      $grpc.ClientMethod<$0.RegisterDeviceRequest, $0.RegisterDeviceResponse>(
          '/oxwald.id.v1.DevicesService/RegisterDevice',
          ($0.RegisterDeviceRequest value) => value.writeToBuffer(),
          $0.RegisterDeviceResponse.fromBuffer);
  static final _$updateDeviceHeartbeat = $grpc.ClientMethod<
          $0.UpdateDeviceHeartbeatRequest, $0.UpdateDeviceHeartbeatResponse>(
      '/oxwald.id.v1.DevicesService/UpdateDeviceHeartbeat',
      ($0.UpdateDeviceHeartbeatRequest value) => value.writeToBuffer(),
      $0.UpdateDeviceHeartbeatResponse.fromBuffer);
  static final _$listMyDevices =
      $grpc.ClientMethod<$0.ListMyDevicesRequest, $0.ListMyDevicesResponse>(
          '/oxwald.id.v1.DevicesService/ListMyDevices',
          ($0.ListMyDevicesRequest value) => value.writeToBuffer(),
          $0.ListMyDevicesResponse.fromBuffer);
  static final _$revokeDevice =
      $grpc.ClientMethod<$0.RevokeDeviceRequest, $0.RevokeDeviceResponse>(
          '/oxwald.id.v1.DevicesService/RevokeDevice',
          ($0.RevokeDeviceRequest value) => value.writeToBuffer(),
          $0.RevokeDeviceResponse.fromBuffer);
  static final _$listGroupDeviceKeys = $grpc.ClientMethod<
          $0.ListGroupDeviceKeysRequest, $0.ListGroupDeviceKeysResponse>(
      '/oxwald.id.v1.DevicesService/ListGroupDeviceKeys',
      ($0.ListGroupDeviceKeysRequest value) => value.writeToBuffer(),
      $0.ListGroupDeviceKeysResponse.fromBuffer);
  static final _$publishP2PEndpoint = $grpc.ClientMethod<
          $0.PublishP2PEndpointRequest, $0.PublishP2PEndpointResponse>(
      '/oxwald.id.v1.DevicesService/PublishP2PEndpoint',
      ($0.PublishP2PEndpointRequest value) => value.writeToBuffer(),
      $0.PublishP2PEndpointResponse.fromBuffer);
  static final _$watchGroupPeers =
      $grpc.ClientMethod<$0.WatchGroupPeersRequest, $0.WatchGroupPeersResponse>(
          '/oxwald.id.v1.DevicesService/WatchGroupPeers',
          ($0.WatchGroupPeersRequest value) => value.writeToBuffer(),
          $0.WatchGroupPeersResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.id.v1.DevicesService')
abstract class DevicesServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.DevicesService';

  DevicesServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.RegisterDeviceRequest,
            $0.RegisterDeviceResponse>(
        'RegisterDevice',
        registerDevice_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RegisterDeviceRequest.fromBuffer(value),
        ($0.RegisterDeviceResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateDeviceHeartbeatRequest,
            $0.UpdateDeviceHeartbeatResponse>(
        'UpdateDeviceHeartbeat',
        updateDeviceHeartbeat_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateDeviceHeartbeatRequest.fromBuffer(value),
        ($0.UpdateDeviceHeartbeatResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ListMyDevicesRequest, $0.ListMyDevicesResponse>(
            'ListMyDevices',
            listMyDevices_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ListMyDevicesRequest.fromBuffer(value),
            ($0.ListMyDevicesResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RevokeDeviceRequest, $0.RevokeDeviceResponse>(
            'RevokeDevice',
            revokeDevice_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RevokeDeviceRequest.fromBuffer(value),
            ($0.RevokeDeviceResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListGroupDeviceKeysRequest,
            $0.ListGroupDeviceKeysResponse>(
        'ListGroupDeviceKeys',
        listGroupDeviceKeys_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListGroupDeviceKeysRequest.fromBuffer(value),
        ($0.ListGroupDeviceKeysResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PublishP2PEndpointRequest,
            $0.PublishP2PEndpointResponse>(
        'PublishP2PEndpoint',
        publishP2PEndpoint_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PublishP2PEndpointRequest.fromBuffer(value),
        ($0.PublishP2PEndpointResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WatchGroupPeersRequest,
            $0.WatchGroupPeersResponse>(
        'WatchGroupPeers',
        watchGroupPeers_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.WatchGroupPeersRequest.fromBuffer(value),
        ($0.WatchGroupPeersResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.RegisterDeviceResponse> registerDevice_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RegisterDeviceRequest> $request) async {
    return registerDevice($call, await $request);
  }

  $async.Future<$0.RegisterDeviceResponse> registerDevice(
      $grpc.ServiceCall call, $0.RegisterDeviceRequest request);

  $async.Future<$0.UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateDeviceHeartbeatRequest> $request) async {
    return updateDeviceHeartbeat($call, await $request);
  }

  $async.Future<$0.UpdateDeviceHeartbeatResponse> updateDeviceHeartbeat(
      $grpc.ServiceCall call, $0.UpdateDeviceHeartbeatRequest request);

  $async.Future<$0.ListMyDevicesResponse> listMyDevices_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListMyDevicesRequest> $request) async {
    return listMyDevices($call, await $request);
  }

  $async.Future<$0.ListMyDevicesResponse> listMyDevices(
      $grpc.ServiceCall call, $0.ListMyDevicesRequest request);

  $async.Future<$0.RevokeDeviceResponse> revokeDevice_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RevokeDeviceRequest> $request) async {
    return revokeDevice($call, await $request);
  }

  $async.Future<$0.RevokeDeviceResponse> revokeDevice(
      $grpc.ServiceCall call, $0.RevokeDeviceRequest request);

  $async.Future<$0.ListGroupDeviceKeysResponse> listGroupDeviceKeys_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListGroupDeviceKeysRequest> $request) async {
    return listGroupDeviceKeys($call, await $request);
  }

  $async.Future<$0.ListGroupDeviceKeysResponse> listGroupDeviceKeys(
      $grpc.ServiceCall call, $0.ListGroupDeviceKeysRequest request);

  $async.Future<$0.PublishP2PEndpointResponse> publishP2PEndpoint_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PublishP2PEndpointRequest> $request) async {
    return publishP2PEndpoint($call, await $request);
  }

  $async.Future<$0.PublishP2PEndpointResponse> publishP2PEndpoint(
      $grpc.ServiceCall call, $0.PublishP2PEndpointRequest request);

  $async.Stream<$0.WatchGroupPeersResponse> watchGroupPeers_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WatchGroupPeersRequest> $request) async* {
    yield* watchGroupPeers($call, await $request);
  }

  $async.Stream<$0.WatchGroupPeersResponse> watchGroupPeers(
      $grpc.ServiceCall call, $0.WatchGroupPeersRequest request);
}
