// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/vault.proto.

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

import 'vault.pb.dart' as $0;

export 'vault.pb.dart';

/// End-to-end encrypted opaque blob synchronization vault.
@$pb.GrpcServiceName('oxwald.id.v1.VaultService')
class VaultServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  VaultServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.GetVaultMetaResponse> getVaultMeta(
    $0.GetVaultMetaRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVaultMeta, request, options: options);
  }

  $grpc.ResponseFuture<$0.UploadBlobResponse> uploadBlob(
    $async.Stream<$0.UploadBlobRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$uploadBlob, request, options: options).single;
  }

  $grpc.ResponseStream<$0.DownloadBlobResponse> downloadBlob(
    $0.DownloadBlobRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$downloadBlob, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.DeleteBlobResponse> deleteBlob(
    $0.DeleteBlobRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteBlob, request, options: options);
  }

  // method descriptors

  static final _$getVaultMeta =
      $grpc.ClientMethod<$0.GetVaultMetaRequest, $0.GetVaultMetaResponse>(
          '/oxwald.id.v1.VaultService/GetVaultMeta',
          ($0.GetVaultMetaRequest value) => value.writeToBuffer(),
          $0.GetVaultMetaResponse.fromBuffer);
  static final _$uploadBlob =
      $grpc.ClientMethod<$0.UploadBlobRequest, $0.UploadBlobResponse>(
          '/oxwald.id.v1.VaultService/UploadBlob',
          ($0.UploadBlobRequest value) => value.writeToBuffer(),
          $0.UploadBlobResponse.fromBuffer);
  static final _$downloadBlob =
      $grpc.ClientMethod<$0.DownloadBlobRequest, $0.DownloadBlobResponse>(
          '/oxwald.id.v1.VaultService/DownloadBlob',
          ($0.DownloadBlobRequest value) => value.writeToBuffer(),
          $0.DownloadBlobResponse.fromBuffer);
  static final _$deleteBlob =
      $grpc.ClientMethod<$0.DeleteBlobRequest, $0.DeleteBlobResponse>(
          '/oxwald.id.v1.VaultService/DeleteBlob',
          ($0.DeleteBlobRequest value) => value.writeToBuffer(),
          $0.DeleteBlobResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.id.v1.VaultService')
abstract class VaultServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.VaultService';

  VaultServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.GetVaultMetaRequest, $0.GetVaultMetaResponse>(
            'GetVaultMeta',
            getVaultMeta_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetVaultMetaRequest.fromBuffer(value),
            ($0.GetVaultMetaResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UploadBlobRequest, $0.UploadBlobResponse>(
        'UploadBlob',
        uploadBlob,
        true,
        false,
        ($core.List<$core.int> value) => $0.UploadBlobRequest.fromBuffer(value),
        ($0.UploadBlobResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DownloadBlobRequest, $0.DownloadBlobResponse>(
            'DownloadBlob',
            downloadBlob_Pre,
            false,
            true,
            ($core.List<$core.int> value) =>
                $0.DownloadBlobRequest.fromBuffer(value),
            ($0.DownloadBlobResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteBlobRequest, $0.DeleteBlobResponse>(
        'DeleteBlob',
        deleteBlob_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.DeleteBlobRequest.fromBuffer(value),
        ($0.DeleteBlobResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetVaultMetaResponse> getVaultMeta_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetVaultMetaRequest> $request) async {
    return getVaultMeta($call, await $request);
  }

  $async.Future<$0.GetVaultMetaResponse> getVaultMeta(
      $grpc.ServiceCall call, $0.GetVaultMetaRequest request);

  $async.Future<$0.UploadBlobResponse> uploadBlob(
      $grpc.ServiceCall call, $async.Stream<$0.UploadBlobRequest> request);

  $async.Stream<$0.DownloadBlobResponse> downloadBlob_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DownloadBlobRequest> $request) async* {
    yield* downloadBlob($call, await $request);
  }

  $async.Stream<$0.DownloadBlobResponse> downloadBlob(
      $grpc.ServiceCall call, $0.DownloadBlobRequest request);

  $async.Future<$0.DeleteBlobResponse> deleteBlob_Pre($grpc.ServiceCall $call,
      $async.Future<$0.DeleteBlobRequest> $request) async {
    return deleteBlob($call, await $request);
  }

  $async.Future<$0.DeleteBlobResponse> deleteBlob(
      $grpc.ServiceCall call, $0.DeleteBlobRequest request);
}
