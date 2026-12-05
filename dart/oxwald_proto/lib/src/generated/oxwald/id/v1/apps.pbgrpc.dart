// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/apps.proto.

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

import 'apps.pb.dart' as $0;

export 'apps.pb.dart';

/// Application manifest catalog and release update distribution.
@$pb.GrpcServiceName('oxwald.id.v1.AppsService')
class AppsServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  AppsServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.ListAppsResponse> listApps(
    $0.ListAppsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listApps, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetAppManifestResponse> getAppManifest(
    $0.GetAppManifestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAppManifest, request, options: options);
  }

  $grpc.ResponseFuture<$0.CheckUpdatesResponse> checkUpdates(
    $0.CheckUpdatesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkUpdates, request, options: options);
  }

  $grpc.ResponseFuture<$0.PublishReleaseResponse> publishRelease(
    $0.PublishReleaseRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$publishRelease, request, options: options);
  }

  // method descriptors

  static final _$listApps =
      $grpc.ClientMethod<$0.ListAppsRequest, $0.ListAppsResponse>(
          '/oxwald.id.v1.AppsService/ListApps',
          ($0.ListAppsRequest value) => value.writeToBuffer(),
          $0.ListAppsResponse.fromBuffer);
  static final _$getAppManifest =
      $grpc.ClientMethod<$0.GetAppManifestRequest, $0.GetAppManifestResponse>(
          '/oxwald.id.v1.AppsService/GetAppManifest',
          ($0.GetAppManifestRequest value) => value.writeToBuffer(),
          $0.GetAppManifestResponse.fromBuffer);
  static final _$checkUpdates =
      $grpc.ClientMethod<$0.CheckUpdatesRequest, $0.CheckUpdatesResponse>(
          '/oxwald.id.v1.AppsService/CheckUpdates',
          ($0.CheckUpdatesRequest value) => value.writeToBuffer(),
          $0.CheckUpdatesResponse.fromBuffer);
  static final _$publishRelease =
      $grpc.ClientMethod<$0.PublishReleaseRequest, $0.PublishReleaseResponse>(
          '/oxwald.id.v1.AppsService/PublishRelease',
          ($0.PublishReleaseRequest value) => value.writeToBuffer(),
          $0.PublishReleaseResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.id.v1.AppsService')
abstract class AppsServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.AppsService';

  AppsServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ListAppsRequest, $0.ListAppsResponse>(
        'ListApps',
        listApps_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListAppsRequest.fromBuffer(value),
        ($0.ListAppsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetAppManifestRequest,
            $0.GetAppManifestResponse>(
        'GetAppManifest',
        getAppManifest_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetAppManifestRequest.fromBuffer(value),
        ($0.GetAppManifestResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.CheckUpdatesRequest, $0.CheckUpdatesResponse>(
            'CheckUpdates',
            checkUpdates_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CheckUpdatesRequest.fromBuffer(value),
            ($0.CheckUpdatesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PublishReleaseRequest,
            $0.PublishReleaseResponse>(
        'PublishRelease',
        publishRelease_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PublishReleaseRequest.fromBuffer(value),
        ($0.PublishReleaseResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ListAppsResponse> listApps_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListAppsRequest> $request) async {
    return listApps($call, await $request);
  }

  $async.Future<$0.ListAppsResponse> listApps(
      $grpc.ServiceCall call, $0.ListAppsRequest request);

  $async.Future<$0.GetAppManifestResponse> getAppManifest_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetAppManifestRequest> $request) async {
    return getAppManifest($call, await $request);
  }

  $async.Future<$0.GetAppManifestResponse> getAppManifest(
      $grpc.ServiceCall call, $0.GetAppManifestRequest request);

  $async.Future<$0.CheckUpdatesResponse> checkUpdates_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CheckUpdatesRequest> $request) async {
    return checkUpdates($call, await $request);
  }

  $async.Future<$0.CheckUpdatesResponse> checkUpdates(
      $grpc.ServiceCall call, $0.CheckUpdatesRequest request);

  $async.Future<$0.PublishReleaseResponse> publishRelease_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PublishReleaseRequest> $request) async {
    return publishRelease($call, await $request);
  }

  $async.Future<$0.PublishReleaseResponse> publishRelease(
      $grpc.ServiceCall call, $0.PublishReleaseRequest request);
}
