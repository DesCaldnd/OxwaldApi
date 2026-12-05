// This is a generated file - do not edit.
//
// Generated from oxwald/pulse/v1/query.proto.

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

import 'query.pb.dart' as $0;

export 'query.pb.dart';

/// Read-only analytics, Wrapped summaries, and storage quota queries.
@$pb.GrpcServiceName('oxwald.pulse.v1.PulseQueryService')
class PulseQueryServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  PulseQueryServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.QuerySummaryResponse> querySummary(
    $0.QuerySummaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$querySummary, request, options: options);
  }

  $grpc.ResponseFuture<$0.QueryTimeSeriesResponse> queryTimeSeries(
    $0.QueryTimeSeriesRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$queryTimeSeries, request, options: options);
  }

  $grpc.ResponseFuture<$0.QueryAppBreakdownResponse> queryAppBreakdown(
    $0.QueryAppBreakdownRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$queryAppBreakdown, request, options: options);
  }

  $grpc.ResponseFuture<$0.QueryWrappedResponse> queryWrapped(
    $0.QueryWrappedRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$queryWrapped, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetStorageUsageResponse> getStorageUsage(
    $0.GetStorageUsageRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getStorageUsage, request, options: options);
  }

  // method descriptors

  static final _$querySummary =
      $grpc.ClientMethod<$0.QuerySummaryRequest, $0.QuerySummaryResponse>(
          '/oxwald.pulse.v1.PulseQueryService/QuerySummary',
          ($0.QuerySummaryRequest value) => value.writeToBuffer(),
          $0.QuerySummaryResponse.fromBuffer);
  static final _$queryTimeSeries =
      $grpc.ClientMethod<$0.QueryTimeSeriesRequest, $0.QueryTimeSeriesResponse>(
          '/oxwald.pulse.v1.PulseQueryService/QueryTimeSeries',
          ($0.QueryTimeSeriesRequest value) => value.writeToBuffer(),
          $0.QueryTimeSeriesResponse.fromBuffer);
  static final _$queryAppBreakdown = $grpc.ClientMethod<
          $0.QueryAppBreakdownRequest, $0.QueryAppBreakdownResponse>(
      '/oxwald.pulse.v1.PulseQueryService/QueryAppBreakdown',
      ($0.QueryAppBreakdownRequest value) => value.writeToBuffer(),
      $0.QueryAppBreakdownResponse.fromBuffer);
  static final _$queryWrapped =
      $grpc.ClientMethod<$0.QueryWrappedRequest, $0.QueryWrappedResponse>(
          '/oxwald.pulse.v1.PulseQueryService/QueryWrapped',
          ($0.QueryWrappedRequest value) => value.writeToBuffer(),
          $0.QueryWrappedResponse.fromBuffer);
  static final _$getStorageUsage =
      $grpc.ClientMethod<$0.GetStorageUsageRequest, $0.GetStorageUsageResponse>(
          '/oxwald.pulse.v1.PulseQueryService/GetStorageUsage',
          ($0.GetStorageUsageRequest value) => value.writeToBuffer(),
          $0.GetStorageUsageResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.pulse.v1.PulseQueryService')
abstract class PulseQueryServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.pulse.v1.PulseQueryService';

  PulseQueryServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.QuerySummaryRequest, $0.QuerySummaryResponse>(
            'QuerySummary',
            querySummary_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.QuerySummaryRequest.fromBuffer(value),
            ($0.QuerySummaryResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.QueryTimeSeriesRequest,
            $0.QueryTimeSeriesResponse>(
        'QueryTimeSeries',
        queryTimeSeries_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.QueryTimeSeriesRequest.fromBuffer(value),
        ($0.QueryTimeSeriesResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.QueryAppBreakdownRequest,
            $0.QueryAppBreakdownResponse>(
        'QueryAppBreakdown',
        queryAppBreakdown_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.QueryAppBreakdownRequest.fromBuffer(value),
        ($0.QueryAppBreakdownResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.QueryWrappedRequest, $0.QueryWrappedResponse>(
            'QueryWrapped',
            queryWrapped_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.QueryWrappedRequest.fromBuffer(value),
            ($0.QueryWrappedResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetStorageUsageRequest,
            $0.GetStorageUsageResponse>(
        'GetStorageUsage',
        getStorageUsage_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetStorageUsageRequest.fromBuffer(value),
        ($0.GetStorageUsageResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.QuerySummaryResponse> querySummary_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.QuerySummaryRequest> $request) async {
    return querySummary($call, await $request);
  }

  $async.Future<$0.QuerySummaryResponse> querySummary(
      $grpc.ServiceCall call, $0.QuerySummaryRequest request);

  $async.Future<$0.QueryTimeSeriesResponse> queryTimeSeries_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.QueryTimeSeriesRequest> $request) async {
    return queryTimeSeries($call, await $request);
  }

  $async.Future<$0.QueryTimeSeriesResponse> queryTimeSeries(
      $grpc.ServiceCall call, $0.QueryTimeSeriesRequest request);

  $async.Future<$0.QueryAppBreakdownResponse> queryAppBreakdown_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.QueryAppBreakdownRequest> $request) async {
    return queryAppBreakdown($call, await $request);
  }

  $async.Future<$0.QueryAppBreakdownResponse> queryAppBreakdown(
      $grpc.ServiceCall call, $0.QueryAppBreakdownRequest request);

  $async.Future<$0.QueryWrappedResponse> queryWrapped_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.QueryWrappedRequest> $request) async {
    return queryWrapped($call, await $request);
  }

  $async.Future<$0.QueryWrappedResponse> queryWrapped(
      $grpc.ServiceCall call, $0.QueryWrappedRequest request);

  $async.Future<$0.GetStorageUsageResponse> getStorageUsage_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetStorageUsageRequest> $request) async {
    return getStorageUsage($call, await $request);
  }

  $async.Future<$0.GetStorageUsageResponse> getStorageUsage(
      $grpc.ServiceCall call, $0.GetStorageUsageRequest request);
}
