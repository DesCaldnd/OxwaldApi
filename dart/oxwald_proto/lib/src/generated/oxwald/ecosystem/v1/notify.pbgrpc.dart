// This is a generated file - do not edit.
//
// Generated from oxwald/ecosystem/v1/notify.proto.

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

import 'notify.pb.dart' as $0;

export 'notify.pb.dart';

/// Unified notification delivery, streaming, and interactive action execution.
@$pb.GrpcServiceName('oxwald.ecosystem.v1.NotifyService')
class NotifyServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  NotifyServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.PushNotificationResponse> pushNotification(
    $0.PushNotificationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$pushNotification, request, options: options);
  }

  $grpc.ResponseStream<$0.SubscribeNotificationsResponse>
      subscribeNotifications(
    $0.SubscribeNotificationsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subscribeNotifications, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.MarkReadResponse> markRead(
    $0.MarkReadRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$markRead, request, options: options);
  }

  $grpc.ResponseFuture<$0.ExecuteNotificationActionResponse>
      executeNotificationAction(
    $0.ExecuteNotificationActionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$executeNotificationAction, request,
        options: options);
  }

  // method descriptors

  static final _$pushNotification = $grpc.ClientMethod<
          $0.PushNotificationRequest, $0.PushNotificationResponse>(
      '/oxwald.ecosystem.v1.NotifyService/PushNotification',
      ($0.PushNotificationRequest value) => value.writeToBuffer(),
      $0.PushNotificationResponse.fromBuffer);
  static final _$subscribeNotifications = $grpc.ClientMethod<
          $0.SubscribeNotificationsRequest, $0.SubscribeNotificationsResponse>(
      '/oxwald.ecosystem.v1.NotifyService/SubscribeNotifications',
      ($0.SubscribeNotificationsRequest value) => value.writeToBuffer(),
      $0.SubscribeNotificationsResponse.fromBuffer);
  static final _$markRead =
      $grpc.ClientMethod<$0.MarkReadRequest, $0.MarkReadResponse>(
          '/oxwald.ecosystem.v1.NotifyService/MarkRead',
          ($0.MarkReadRequest value) => value.writeToBuffer(),
          $0.MarkReadResponse.fromBuffer);
  static final _$executeNotificationAction = $grpc.ClientMethod<
          $0.ExecuteNotificationActionRequest,
          $0.ExecuteNotificationActionResponse>(
      '/oxwald.ecosystem.v1.NotifyService/ExecuteNotificationAction',
      ($0.ExecuteNotificationActionRequest value) => value.writeToBuffer(),
      $0.ExecuteNotificationActionResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.ecosystem.v1.NotifyService')
abstract class NotifyServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.ecosystem.v1.NotifyService';

  NotifyServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.PushNotificationRequest,
            $0.PushNotificationResponse>(
        'PushNotification',
        pushNotification_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PushNotificationRequest.fromBuffer(value),
        ($0.PushNotificationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SubscribeNotificationsRequest,
            $0.SubscribeNotificationsResponse>(
        'SubscribeNotifications',
        subscribeNotifications_Pre,
        false,
        true,
        ($core.List<$core.int> value) =>
            $0.SubscribeNotificationsRequest.fromBuffer(value),
        ($0.SubscribeNotificationsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MarkReadRequest, $0.MarkReadResponse>(
        'MarkRead',
        markRead_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MarkReadRequest.fromBuffer(value),
        ($0.MarkReadResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ExecuteNotificationActionRequest,
            $0.ExecuteNotificationActionResponse>(
        'ExecuteNotificationAction',
        executeNotificationAction_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ExecuteNotificationActionRequest.fromBuffer(value),
        ($0.ExecuteNotificationActionResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.PushNotificationResponse> pushNotification_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PushNotificationRequest> $request) async {
    return pushNotification($call, await $request);
  }

  $async.Future<$0.PushNotificationResponse> pushNotification(
      $grpc.ServiceCall call, $0.PushNotificationRequest request);

  $async.Stream<$0.SubscribeNotificationsResponse> subscribeNotifications_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SubscribeNotificationsRequest> $request) async* {
    yield* subscribeNotifications($call, await $request);
  }

  $async.Stream<$0.SubscribeNotificationsResponse> subscribeNotifications(
      $grpc.ServiceCall call, $0.SubscribeNotificationsRequest request);

  $async.Future<$0.MarkReadResponse> markRead_Pre($grpc.ServiceCall $call,
      $async.Future<$0.MarkReadRequest> $request) async {
    return markRead($call, await $request);
  }

  $async.Future<$0.MarkReadResponse> markRead(
      $grpc.ServiceCall call, $0.MarkReadRequest request);

  $async.Future<$0.ExecuteNotificationActionResponse>
      executeNotificationAction_Pre($grpc.ServiceCall $call,
          $async.Future<$0.ExecuteNotificationActionRequest> $request) async {
    return executeNotificationAction($call, await $request);
  }

  $async.Future<$0.ExecuteNotificationActionResponse> executeNotificationAction(
      $grpc.ServiceCall call, $0.ExecuteNotificationActionRequest request);
}
