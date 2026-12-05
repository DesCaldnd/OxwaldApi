// This is a generated file - do not edit.
//
// Generated from oxwald/ecosystem/v1/activity.proto.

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

import 'activity.pb.dart' as $0;

export 'activity.pb.dart';

/// Management of cross-device "Continue" handoff activity cards.
@$pb.GrpcServiceName('oxwald.ecosystem.v1.ActivityService')
class ActivityServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ActivityServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.UpsertActivityCardResponse> upsertActivityCard(
    $0.UpsertActivityCardRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$upsertActivityCard, request, options: options);
  }

  $grpc.ResponseFuture<$0.ClearActivityCardResponse> clearActivityCard(
    $0.ClearActivityCardRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$clearActivityCard, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListActiveCardsResponse> listActiveCards(
    $0.ListActiveCardsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listActiveCards, request, options: options);
  }

  // method descriptors

  static final _$upsertActivityCard = $grpc.ClientMethod<
          $0.UpsertActivityCardRequest, $0.UpsertActivityCardResponse>(
      '/oxwald.ecosystem.v1.ActivityService/UpsertActivityCard',
      ($0.UpsertActivityCardRequest value) => value.writeToBuffer(),
      $0.UpsertActivityCardResponse.fromBuffer);
  static final _$clearActivityCard = $grpc.ClientMethod<
          $0.ClearActivityCardRequest, $0.ClearActivityCardResponse>(
      '/oxwald.ecosystem.v1.ActivityService/ClearActivityCard',
      ($0.ClearActivityCardRequest value) => value.writeToBuffer(),
      $0.ClearActivityCardResponse.fromBuffer);
  static final _$listActiveCards =
      $grpc.ClientMethod<$0.ListActiveCardsRequest, $0.ListActiveCardsResponse>(
          '/oxwald.ecosystem.v1.ActivityService/ListActiveCards',
          ($0.ListActiveCardsRequest value) => value.writeToBuffer(),
          $0.ListActiveCardsResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.ecosystem.v1.ActivityService')
abstract class ActivityServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.ecosystem.v1.ActivityService';

  ActivityServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.UpsertActivityCardRequest,
            $0.UpsertActivityCardResponse>(
        'UpsertActivityCard',
        upsertActivityCard_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpsertActivityCardRequest.fromBuffer(value),
        ($0.UpsertActivityCardResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ClearActivityCardRequest,
            $0.ClearActivityCardResponse>(
        'ClearActivityCard',
        clearActivityCard_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ClearActivityCardRequest.fromBuffer(value),
        ($0.ClearActivityCardResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListActiveCardsRequest,
            $0.ListActiveCardsResponse>(
        'ListActiveCards',
        listActiveCards_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListActiveCardsRequest.fromBuffer(value),
        ($0.ListActiveCardsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.UpsertActivityCardResponse> upsertActivityCard_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpsertActivityCardRequest> $request) async {
    return upsertActivityCard($call, await $request);
  }

  $async.Future<$0.UpsertActivityCardResponse> upsertActivityCard(
      $grpc.ServiceCall call, $0.UpsertActivityCardRequest request);

  $async.Future<$0.ClearActivityCardResponse> clearActivityCard_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ClearActivityCardRequest> $request) async {
    return clearActivityCard($call, await $request);
  }

  $async.Future<$0.ClearActivityCardResponse> clearActivityCard(
      $grpc.ServiceCall call, $0.ClearActivityCardRequest request);

  $async.Future<$0.ListActiveCardsResponse> listActiveCards_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListActiveCardsRequest> $request) async {
    return listActiveCards($call, await $request);
  }

  $async.Future<$0.ListActiveCardsResponse> listActiveCards(
      $grpc.ServiceCall call, $0.ListActiveCardsRequest request);
}
