// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/user.proto.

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

import 'user.pb.dart' as $0;

export 'user.pb.dart';

/// User profile and theme preference management.
@$pb.GrpcServiceName('oxwald.id.v1.UserService')
class UserServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  UserServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.GetMyProfileResponse> getMyProfile(
    $0.GetMyProfileRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getMyProfile, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateMyProfileResponse> updateMyProfile(
    $0.UpdateMyProfileRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateMyProfile, request, options: options);
  }

  // method descriptors

  static final _$getMyProfile =
      $grpc.ClientMethod<$0.GetMyProfileRequest, $0.GetMyProfileResponse>(
          '/oxwald.id.v1.UserService/GetMyProfile',
          ($0.GetMyProfileRequest value) => value.writeToBuffer(),
          $0.GetMyProfileResponse.fromBuffer);
  static final _$updateMyProfile =
      $grpc.ClientMethod<$0.UpdateMyProfileRequest, $0.UpdateMyProfileResponse>(
          '/oxwald.id.v1.UserService/UpdateMyProfile',
          ($0.UpdateMyProfileRequest value) => value.writeToBuffer(),
          $0.UpdateMyProfileResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.id.v1.UserService')
abstract class UserServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.UserService';

  UserServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.GetMyProfileRequest, $0.GetMyProfileResponse>(
            'GetMyProfile',
            getMyProfile_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetMyProfileRequest.fromBuffer(value),
            ($0.GetMyProfileResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateMyProfileRequest,
            $0.UpdateMyProfileResponse>(
        'UpdateMyProfile',
        updateMyProfile_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateMyProfileRequest.fromBuffer(value),
        ($0.UpdateMyProfileResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetMyProfileResponse> getMyProfile_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetMyProfileRequest> $request) async {
    return getMyProfile($call, await $request);
  }

  $async.Future<$0.GetMyProfileResponse> getMyProfile(
      $grpc.ServiceCall call, $0.GetMyProfileRequest request);

  $async.Future<$0.UpdateMyProfileResponse> updateMyProfile_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateMyProfileRequest> $request) async {
    return updateMyProfile($call, await $request);
  }

  $async.Future<$0.UpdateMyProfileResponse> updateMyProfile(
      $grpc.ServiceCall call, $0.UpdateMyProfileRequest request);
}
