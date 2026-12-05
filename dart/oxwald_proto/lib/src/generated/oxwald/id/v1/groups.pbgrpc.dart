// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/groups.proto.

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

import 'groups.pb.dart' as $0;

export 'groups.pb.dart';

/// Management of Family and Team groups, roles, and invitations.
@$pb.GrpcServiceName('oxwald.id.v1.GroupsService')
class GroupsServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  GroupsServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.GetMyGroupsResponse> getMyGroups(
    $0.GetMyGroupsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getMyGroups, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateFamilyResponse> createFamily(
    $0.CreateFamilyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createFamily, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateTeamResponse> createTeam(
    $0.CreateTeamRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createTeam, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateInviteResponse> createInvite(
    $0.CreateInviteRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createInvite, request, options: options);
  }

  $grpc.ResponseFuture<$0.AcceptInviteResponse> acceptInvite(
    $0.AcceptInviteRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$acceptInvite, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateMemberRoleResponse> updateMemberRole(
    $0.UpdateMemberRoleRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateMemberRole, request, options: options);
  }

  $grpc.ResponseFuture<$0.RemoveMemberResponse> removeMember(
    $0.RemoveMemberRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$removeMember, request, options: options);
  }

  $grpc.ResponseFuture<$0.LeaveGroupResponse> leaveGroup(
    $0.LeaveGroupRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$leaveGroup, request, options: options);
  }

  // method descriptors

  static final _$getMyGroups =
      $grpc.ClientMethod<$0.GetMyGroupsRequest, $0.GetMyGroupsResponse>(
          '/oxwald.id.v1.GroupsService/GetMyGroups',
          ($0.GetMyGroupsRequest value) => value.writeToBuffer(),
          $0.GetMyGroupsResponse.fromBuffer);
  static final _$createFamily =
      $grpc.ClientMethod<$0.CreateFamilyRequest, $0.CreateFamilyResponse>(
          '/oxwald.id.v1.GroupsService/CreateFamily',
          ($0.CreateFamilyRequest value) => value.writeToBuffer(),
          $0.CreateFamilyResponse.fromBuffer);
  static final _$createTeam =
      $grpc.ClientMethod<$0.CreateTeamRequest, $0.CreateTeamResponse>(
          '/oxwald.id.v1.GroupsService/CreateTeam',
          ($0.CreateTeamRequest value) => value.writeToBuffer(),
          $0.CreateTeamResponse.fromBuffer);
  static final _$createInvite =
      $grpc.ClientMethod<$0.CreateInviteRequest, $0.CreateInviteResponse>(
          '/oxwald.id.v1.GroupsService/CreateInvite',
          ($0.CreateInviteRequest value) => value.writeToBuffer(),
          $0.CreateInviteResponse.fromBuffer);
  static final _$acceptInvite =
      $grpc.ClientMethod<$0.AcceptInviteRequest, $0.AcceptInviteResponse>(
          '/oxwald.id.v1.GroupsService/AcceptInvite',
          ($0.AcceptInviteRequest value) => value.writeToBuffer(),
          $0.AcceptInviteResponse.fromBuffer);
  static final _$updateMemberRole = $grpc.ClientMethod<
          $0.UpdateMemberRoleRequest, $0.UpdateMemberRoleResponse>(
      '/oxwald.id.v1.GroupsService/UpdateMemberRole',
      ($0.UpdateMemberRoleRequest value) => value.writeToBuffer(),
      $0.UpdateMemberRoleResponse.fromBuffer);
  static final _$removeMember =
      $grpc.ClientMethod<$0.RemoveMemberRequest, $0.RemoveMemberResponse>(
          '/oxwald.id.v1.GroupsService/RemoveMember',
          ($0.RemoveMemberRequest value) => value.writeToBuffer(),
          $0.RemoveMemberResponse.fromBuffer);
  static final _$leaveGroup =
      $grpc.ClientMethod<$0.LeaveGroupRequest, $0.LeaveGroupResponse>(
          '/oxwald.id.v1.GroupsService/LeaveGroup',
          ($0.LeaveGroupRequest value) => value.writeToBuffer(),
          $0.LeaveGroupResponse.fromBuffer);
}

@$pb.GrpcServiceName('oxwald.id.v1.GroupsService')
abstract class GroupsServiceBase extends $grpc.Service {
  $core.String get $name => 'oxwald.id.v1.GroupsService';

  GroupsServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.GetMyGroupsRequest, $0.GetMyGroupsResponse>(
            'GetMyGroups',
            getMyGroups_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetMyGroupsRequest.fromBuffer(value),
            ($0.GetMyGroupsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.CreateFamilyRequest, $0.CreateFamilyResponse>(
            'CreateFamily',
            createFamily_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CreateFamilyRequest.fromBuffer(value),
            ($0.CreateFamilyResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateTeamRequest, $0.CreateTeamResponse>(
        'CreateTeam',
        createTeam_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CreateTeamRequest.fromBuffer(value),
        ($0.CreateTeamResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.CreateInviteRequest, $0.CreateInviteResponse>(
            'CreateInvite',
            createInvite_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CreateInviteRequest.fromBuffer(value),
            ($0.CreateInviteResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.AcceptInviteRequest, $0.AcceptInviteResponse>(
            'AcceptInvite',
            acceptInvite_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.AcceptInviteRequest.fromBuffer(value),
            ($0.AcceptInviteResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateMemberRoleRequest,
            $0.UpdateMemberRoleResponse>(
        'UpdateMemberRole',
        updateMemberRole_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateMemberRoleRequest.fromBuffer(value),
        ($0.UpdateMemberRoleResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RemoveMemberRequest, $0.RemoveMemberResponse>(
            'RemoveMember',
            removeMember_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RemoveMemberRequest.fromBuffer(value),
            ($0.RemoveMemberResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.LeaveGroupRequest, $0.LeaveGroupResponse>(
        'LeaveGroup',
        leaveGroup_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.LeaveGroupRequest.fromBuffer(value),
        ($0.LeaveGroupResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetMyGroupsResponse> getMyGroups_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetMyGroupsRequest> $request) async {
    return getMyGroups($call, await $request);
  }

  $async.Future<$0.GetMyGroupsResponse> getMyGroups(
      $grpc.ServiceCall call, $0.GetMyGroupsRequest request);

  $async.Future<$0.CreateFamilyResponse> createFamily_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateFamilyRequest> $request) async {
    return createFamily($call, await $request);
  }

  $async.Future<$0.CreateFamilyResponse> createFamily(
      $grpc.ServiceCall call, $0.CreateFamilyRequest request);

  $async.Future<$0.CreateTeamResponse> createTeam_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CreateTeamRequest> $request) async {
    return createTeam($call, await $request);
  }

  $async.Future<$0.CreateTeamResponse> createTeam(
      $grpc.ServiceCall call, $0.CreateTeamRequest request);

  $async.Future<$0.CreateInviteResponse> createInvite_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateInviteRequest> $request) async {
    return createInvite($call, await $request);
  }

  $async.Future<$0.CreateInviteResponse> createInvite(
      $grpc.ServiceCall call, $0.CreateInviteRequest request);

  $async.Future<$0.AcceptInviteResponse> acceptInvite_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.AcceptInviteRequest> $request) async {
    return acceptInvite($call, await $request);
  }

  $async.Future<$0.AcceptInviteResponse> acceptInvite(
      $grpc.ServiceCall call, $0.AcceptInviteRequest request);

  $async.Future<$0.UpdateMemberRoleResponse> updateMemberRole_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateMemberRoleRequest> $request) async {
    return updateMemberRole($call, await $request);
  }

  $async.Future<$0.UpdateMemberRoleResponse> updateMemberRole(
      $grpc.ServiceCall call, $0.UpdateMemberRoleRequest request);

  $async.Future<$0.RemoveMemberResponse> removeMember_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RemoveMemberRequest> $request) async {
    return removeMember($call, await $request);
  }

  $async.Future<$0.RemoveMemberResponse> removeMember(
      $grpc.ServiceCall call, $0.RemoveMemberRequest request);

  $async.Future<$0.LeaveGroupResponse> leaveGroup_Pre($grpc.ServiceCall $call,
      $async.Future<$0.LeaveGroupRequest> $request) async {
    return leaveGroup($call, await $request);
  }

  $async.Future<$0.LeaveGroupResponse> leaveGroup(
      $grpc.ServiceCall call, $0.LeaveGroupRequest request);
}
