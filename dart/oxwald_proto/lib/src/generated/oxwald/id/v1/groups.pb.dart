// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/groups.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $1;

import 'groups.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'groups.pbenum.dart';

/// Member entry within a Family or Team.
class GroupMember extends $pb.GeneratedMessage {
  factory GroupMember({
    $core.String? userId,
    $core.String? displayName,
    $core.String? avatarUrl,
    GroupRole? role,
    $1.Timestamp? joinedAt,
    $1.Timestamp? expiresAt,
  }) {
    final result = GroupMember._();
    if (userId != null) result.userId = userId;
    if (displayName != null) result.displayName = displayName;
    if (avatarUrl != null) result.avatarUrl = avatarUrl;
    if (role != null) result.role = role;
    if (joinedAt != null) result.joinedAt = joinedAt;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  GroupMember._();

  factory GroupMember.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupMember()..mergeFromBuffer(data, registry);
  factory GroupMember.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupMember()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupMember',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GroupMember.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'avatarUrl')
    ..aE<GroupRole>(4, _omitFieldNames ? '' : 'role',
        enumValues: GroupRole.values)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'joinedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(6, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupMember clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupMember copyWith(void Function(GroupMember) updates) =>
      super.copyWith((message) => updates(message as GroupMember))
          as GroupMember;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GroupMember() / GroupMember.new instead')
  static GroupMember create() => GroupMember._();
  static $pb.GeneratedMessage $_createMessage() => GroupMember._();
  @$core.override
  GroupMember createEmptyInstance() => GroupMember._();
  @$core.pragma('dart2js:noInline')
  static GroupMember getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupMember>(
          GroupMember.$_createMessage);
  static GroupMember? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get avatarUrl => $_getSZ(2);
  @$pb.TagNumber(3)
  set avatarUrl($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAvatarUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearAvatarUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  GroupRole get role => $_getN(3);
  @$pb.TagNumber(4)
  set role(GroupRole value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRole() => $_has(3);
  @$pb.TagNumber(4)
  void clearRole() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.Timestamp get joinedAt => $_getN(4);
  @$pb.TagNumber(5)
  set joinedAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasJoinedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearJoinedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureJoinedAt() => $_ensure(4);

  /// Optional expiration timestamp for temporary guest access.
  @$pb.TagNumber(6)
  $1.Timestamp get expiresAt => $_getN(5);
  @$pb.TagNumber(6)
  set expiresAt($1.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasExpiresAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearExpiresAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Timestamp ensureExpiresAt() => $_ensure(5);
}

/// Scoped application permission granted to a Team.
class AppPermission extends $pb.GeneratedMessage {
  factory AppPermission({
    $core.String? appId,
    $core.Iterable<$core.String>? scopes,
  }) {
    final result = AppPermission._();
    if (appId != null) result.appId = appId;
    if (scopes != null) result.scopes.addAll(scopes);
    return result;
  }

  AppPermission._();

  factory AppPermission.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppPermission()..mergeFromBuffer(data, registry);
  factory AppPermission.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppPermission()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppPermission',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: AppPermission.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..pPS(2, _omitFieldNames ? '' : 'scopes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppPermission clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppPermission copyWith(void Function(AppPermission) updates) =>
      super.copyWith((message) => updates(message as AppPermission))
          as AppPermission;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppPermission() / AppPermission.new instead')
  static AppPermission create() => AppPermission._();
  static $pb.GeneratedMessage $_createMessage() => AppPermission._();
  @$core.override
  AppPermission createEmptyInstance() => AppPermission._();
  @$core.pragma('dart2js:noInline')
  static AppPermission getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppPermission>(
          AppPermission.$_createMessage);
  static AppPermission? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get scopes => $_getList(1);
}

/// Family group (a user may belong to at most one Family).
class Family extends $pb.GeneratedMessage {
  factory Family({
    $core.String? id,
    $core.String? name,
    $core.String? ownerId,
    $core.Iterable<GroupMember>? members,
    $1.Timestamp? createdAt,
  }) {
    final result = Family._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (ownerId != null) result.ownerId = ownerId;
    if (members != null) result.members.addAll(members);
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  Family._();

  factory Family.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Family()..mergeFromBuffer(data, registry);
  factory Family.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Family()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Family',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: Family.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'ownerId')
    ..pPM<GroupMember>(4, _omitFieldNames ? '' : 'members',
        subBuilder: GroupMember.$_createMessage)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Family clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Family copyWith(void Function(Family) updates) =>
      super.copyWith((message) => updates(message as Family)) as Family;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Family() / Family.new instead')
  static Family create() => Family._();
  static $pb.GeneratedMessage $_createMessage() => Family._();
  @$core.override
  Family createEmptyInstance() => Family._();
  @$core.pragma('dart2js:noInline')
  static Family getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Family>(Family.$_createMessage);
  static Family? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get ownerId => $_getSZ(2);
  @$pb.TagNumber(3)
  set ownerId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOwnerId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOwnerId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<GroupMember> get members => $_getList(3);

  @$pb.TagNumber(5)
  $1.Timestamp get createdAt => $_getN(4);
  @$pb.TagNumber(5)
  set createdAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureCreatedAt() => $_ensure(4);
}

/// Team group (a user may belong to zero or more Teams).
class Team extends $pb.GeneratedMessage {
  factory Team({
    $core.String? id,
    $core.String? name,
    $core.String? ownerId,
    $core.Iterable<GroupMember>? members,
    $core.Iterable<AppPermission>? appPermissions,
    $1.Timestamp? createdAt,
  }) {
    final result = Team._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (ownerId != null) result.ownerId = ownerId;
    if (members != null) result.members.addAll(members);
    if (appPermissions != null) result.appPermissions.addAll(appPermissions);
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  Team._();

  factory Team.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Team()..mergeFromBuffer(data, registry);
  factory Team.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Team()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Team',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: Team.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'ownerId')
    ..pPM<GroupMember>(4, _omitFieldNames ? '' : 'members',
        subBuilder: GroupMember.$_createMessage)
    ..pPM<AppPermission>(5, _omitFieldNames ? '' : 'appPermissions',
        subBuilder: AppPermission.$_createMessage)
    ..aOM<$1.Timestamp>(6, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Team clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Team copyWith(void Function(Team) updates) =>
      super.copyWith((message) => updates(message as Team)) as Team;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Team() / Team.new instead')
  static Team create() => Team._();
  static $pb.GeneratedMessage $_createMessage() => Team._();
  @$core.override
  Team createEmptyInstance() => Team._();
  @$core.pragma('dart2js:noInline')
  static Team getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Team>(Team.$_createMessage);
  static Team? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get ownerId => $_getSZ(2);
  @$pb.TagNumber(3)
  set ownerId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOwnerId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOwnerId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<GroupMember> get members => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<AppPermission> get appPermissions => $_getList(4);

  @$pb.TagNumber(6)
  $1.Timestamp get createdAt => $_getN(5);
  @$pb.TagNumber(6)
  set createdAt($1.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Timestamp ensureCreatedAt() => $_ensure(5);
}

/// Invitation credentials for joining a Family or Team.
class GroupInvite extends $pb.GeneratedMessage {
  factory GroupInvite({
    $core.String? inviteId,
    GroupType? groupType,
    $core.String? groupId,
    GroupRole? role,
    $core.String? inviteLink,
    $core.String? qrPayload,
    $core.String? shortCode,
    $1.Timestamp? expiresAt,
    $core.int? maxUses,
  }) {
    final result = GroupInvite._();
    if (inviteId != null) result.inviteId = inviteId;
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (role != null) result.role = role;
    if (inviteLink != null) result.inviteLink = inviteLink;
    if (qrPayload != null) result.qrPayload = qrPayload;
    if (shortCode != null) result.shortCode = shortCode;
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (maxUses != null) result.maxUses = maxUses;
    return result;
  }

  GroupInvite._();

  factory GroupInvite.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupInvite()..mergeFromBuffer(data, registry);
  factory GroupInvite.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupInvite()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupInvite',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GroupInvite.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'inviteId')
    ..aE<GroupType>(2, _omitFieldNames ? '' : 'groupType',
        enumValues: GroupType.values)
    ..aOS(3, _omitFieldNames ? '' : 'groupId')
    ..aE<GroupRole>(4, _omitFieldNames ? '' : 'role',
        enumValues: GroupRole.values)
    ..aOS(5, _omitFieldNames ? '' : 'inviteLink')
    ..aOS(6, _omitFieldNames ? '' : 'qrPayload')
    ..aOS(7, _omitFieldNames ? '' : 'shortCode')
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aI(9, _omitFieldNames ? '' : 'maxUses', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupInvite clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupInvite copyWith(void Function(GroupInvite) updates) =>
      super.copyWith((message) => updates(message as GroupInvite))
          as GroupInvite;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GroupInvite() / GroupInvite.new instead')
  static GroupInvite create() => GroupInvite._();
  static $pb.GeneratedMessage $_createMessage() => GroupInvite._();
  @$core.override
  GroupInvite createEmptyInstance() => GroupInvite._();
  @$core.pragma('dart2js:noInline')
  static GroupInvite getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupInvite>(
          GroupInvite.$_createMessage);
  static GroupInvite? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get inviteId => $_getSZ(0);
  @$pb.TagNumber(1)
  set inviteId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInviteId() => $_has(0);
  @$pb.TagNumber(1)
  void clearInviteId() => $_clearField(1);

  @$pb.TagNumber(2)
  GroupType get groupType => $_getN(1);
  @$pb.TagNumber(2)
  set groupType(GroupType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupType() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get groupId => $_getSZ(2);
  @$pb.TagNumber(3)
  set groupId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGroupId() => $_has(2);
  @$pb.TagNumber(3)
  void clearGroupId() => $_clearField(3);

  @$pb.TagNumber(4)
  GroupRole get role => $_getN(3);
  @$pb.TagNumber(4)
  set role(GroupRole value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRole() => $_has(3);
  @$pb.TagNumber(4)
  void clearRole() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get inviteLink => $_getSZ(4);
  @$pb.TagNumber(5)
  set inviteLink($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInviteLink() => $_has(4);
  @$pb.TagNumber(5)
  void clearInviteLink() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get qrPayload => $_getSZ(5);
  @$pb.TagNumber(6)
  set qrPayload($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQrPayload() => $_has(5);
  @$pb.TagNumber(6)
  void clearQrPayload() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get shortCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set shortCode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasShortCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearShortCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $1.Timestamp get expiresAt => $_getN(7);
  @$pb.TagNumber(8)
  set expiresAt($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasExpiresAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearExpiresAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureExpiresAt() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.int get maxUses => $_getIZ(8);
  @$pb.TagNumber(9)
  set maxUses($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMaxUses() => $_has(8);
  @$pb.TagNumber(9)
  void clearMaxUses() => $_clearField(9);
}

class GetMyGroupsRequest extends $pb.GeneratedMessage {
  factory GetMyGroupsRequest() => GetMyGroupsRequest._();

  GetMyGroupsRequest._();

  factory GetMyGroupsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMyGroupsRequest()..mergeFromBuffer(data, registry);
  factory GetMyGroupsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMyGroupsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMyGroupsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GetMyGroupsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMyGroupsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMyGroupsRequest copyWith(void Function(GetMyGroupsRequest) updates) =>
      super.copyWith((message) => updates(message as GetMyGroupsRequest))
          as GetMyGroupsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetMyGroupsRequest() / GetMyGroupsRequest.new instead')
  static GetMyGroupsRequest create() => GetMyGroupsRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetMyGroupsRequest._();
  @$core.override
  GetMyGroupsRequest createEmptyInstance() => GetMyGroupsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetMyGroupsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMyGroupsRequest>(
          GetMyGroupsRequest.$_createMessage);
  static GetMyGroupsRequest? _defaultInstance;
}

class GetMyGroupsResponse extends $pb.GeneratedMessage {
  factory GetMyGroupsResponse({
    Family? family,
    $core.Iterable<Team>? teams,
  }) {
    final result = GetMyGroupsResponse._();
    if (family != null) result.family = family;
    if (teams != null) result.teams.addAll(teams);
    return result;
  }

  GetMyGroupsResponse._();

  factory GetMyGroupsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMyGroupsResponse()..mergeFromBuffer(data, registry);
  factory GetMyGroupsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetMyGroupsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMyGroupsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GetMyGroupsResponse.$_createMessage)
    ..aOM<Family>(1, _omitFieldNames ? '' : 'family',
        subBuilder: Family.$_createMessage)
    ..pPM<Team>(2, _omitFieldNames ? '' : 'teams',
        subBuilder: Team.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMyGroupsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMyGroupsResponse copyWith(void Function(GetMyGroupsResponse) updates) =>
      super.copyWith((message) => updates(message as GetMyGroupsResponse))
          as GetMyGroupsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetMyGroupsResponse() / GetMyGroupsResponse.new instead')
  static GetMyGroupsResponse create() => GetMyGroupsResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetMyGroupsResponse._();
  @$core.override
  GetMyGroupsResponse createEmptyInstance() => GetMyGroupsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetMyGroupsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMyGroupsResponse>(
          GetMyGroupsResponse.$_createMessage);
  static GetMyGroupsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Family get family => $_getN(0);
  @$pb.TagNumber(1)
  set family(Family value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFamily() => $_has(0);
  @$pb.TagNumber(1)
  void clearFamily() => $_clearField(1);
  @$pb.TagNumber(1)
  Family ensureFamily() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Team> get teams => $_getList(1);
}

class CreateFamilyRequest extends $pb.GeneratedMessage {
  factory CreateFamilyRequest({
    $core.String? name,
  }) {
    final result = CreateFamilyRequest._();
    if (name != null) result.name = name;
    return result;
  }

  CreateFamilyRequest._();

  factory CreateFamilyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateFamilyRequest()..mergeFromBuffer(data, registry);
  factory CreateFamilyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateFamilyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateFamilyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CreateFamilyRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFamilyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFamilyRequest copyWith(void Function(CreateFamilyRequest) updates) =>
      super.copyWith((message) => updates(message as CreateFamilyRequest))
          as CreateFamilyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CreateFamilyRequest() / CreateFamilyRequest.new instead')
  static CreateFamilyRequest create() => CreateFamilyRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateFamilyRequest._();
  @$core.override
  CreateFamilyRequest createEmptyInstance() => CreateFamilyRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateFamilyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateFamilyRequest>(
          CreateFamilyRequest.$_createMessage);
  static CreateFamilyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class CreateFamilyResponse extends $pb.GeneratedMessage {
  factory CreateFamilyResponse({
    Family? family,
  }) {
    final result = CreateFamilyResponse._();
    if (family != null) result.family = family;
    return result;
  }

  CreateFamilyResponse._();

  factory CreateFamilyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateFamilyResponse()..mergeFromBuffer(data, registry);
  factory CreateFamilyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateFamilyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateFamilyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CreateFamilyResponse.$_createMessage)
    ..aOM<Family>(1, _omitFieldNames ? '' : 'family',
        subBuilder: Family.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFamilyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFamilyResponse copyWith(void Function(CreateFamilyResponse) updates) =>
      super.copyWith((message) => updates(message as CreateFamilyResponse))
          as CreateFamilyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateFamilyResponse() / CreateFamilyResponse.new instead')
  static CreateFamilyResponse create() => CreateFamilyResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateFamilyResponse._();
  @$core.override
  CreateFamilyResponse createEmptyInstance() => CreateFamilyResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateFamilyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateFamilyResponse>(
          CreateFamilyResponse.$_createMessage);
  static CreateFamilyResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Family get family => $_getN(0);
  @$pb.TagNumber(1)
  set family(Family value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFamily() => $_has(0);
  @$pb.TagNumber(1)
  void clearFamily() => $_clearField(1);
  @$pb.TagNumber(1)
  Family ensureFamily() => $_ensure(0);
}

class CreateTeamRequest extends $pb.GeneratedMessage {
  factory CreateTeamRequest({
    $core.String? name,
    $core.Iterable<AppPermission>? appPermissions,
  }) {
    final result = CreateTeamRequest._();
    if (name != null) result.name = name;
    if (appPermissions != null) result.appPermissions.addAll(appPermissions);
    return result;
  }

  CreateTeamRequest._();

  factory CreateTeamRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTeamRequest()..mergeFromBuffer(data, registry);
  factory CreateTeamRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTeamRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTeamRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CreateTeamRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..pPM<AppPermission>(2, _omitFieldNames ? '' : 'appPermissions',
        subBuilder: AppPermission.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTeamRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTeamRequest copyWith(void Function(CreateTeamRequest) updates) =>
      super.copyWith((message) => updates(message as CreateTeamRequest))
          as CreateTeamRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateTeamRequest() / CreateTeamRequest.new instead')
  static CreateTeamRequest create() => CreateTeamRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateTeamRequest._();
  @$core.override
  CreateTeamRequest createEmptyInstance() => CreateTeamRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateTeamRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateTeamRequest>(
          CreateTeamRequest.$_createMessage);
  static CreateTeamRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<AppPermission> get appPermissions => $_getList(1);
}

class CreateTeamResponse extends $pb.GeneratedMessage {
  factory CreateTeamResponse({
    Team? team,
  }) {
    final result = CreateTeamResponse._();
    if (team != null) result.team = team;
    return result;
  }

  CreateTeamResponse._();

  factory CreateTeamResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTeamResponse()..mergeFromBuffer(data, registry);
  factory CreateTeamResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateTeamResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTeamResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CreateTeamResponse.$_createMessage)
    ..aOM<Team>(1, _omitFieldNames ? '' : 'team',
        subBuilder: Team.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTeamResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTeamResponse copyWith(void Function(CreateTeamResponse) updates) =>
      super.copyWith((message) => updates(message as CreateTeamResponse))
          as CreateTeamResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateTeamResponse() / CreateTeamResponse.new instead')
  static CreateTeamResponse create() => CreateTeamResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateTeamResponse._();
  @$core.override
  CreateTeamResponse createEmptyInstance() => CreateTeamResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateTeamResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTeamResponse>(
          CreateTeamResponse.$_createMessage);
  static CreateTeamResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Team get team => $_getN(0);
  @$pb.TagNumber(1)
  set team(Team value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTeam() => $_has(0);
  @$pb.TagNumber(1)
  void clearTeam() => $_clearField(1);
  @$pb.TagNumber(1)
  Team ensureTeam() => $_ensure(0);
}

class CreateInviteRequest extends $pb.GeneratedMessage {
  factory CreateInviteRequest({
    GroupType? groupType,
    $core.String? groupId,
    GroupRole? role,
    $1.Timestamp? expiresAt,
    $core.int? maxUses,
  }) {
    final result = CreateInviteRequest._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (role != null) result.role = role;
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (maxUses != null) result.maxUses = maxUses;
    return result;
  }

  CreateInviteRequest._();

  factory CreateInviteRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateInviteRequest()..mergeFromBuffer(data, registry);
  factory CreateInviteRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateInviteRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateInviteRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CreateInviteRequest.$_createMessage)
    ..aE<GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aE<GroupRole>(3, _omitFieldNames ? '' : 'role',
        enumValues: GroupRole.values)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aI(5, _omitFieldNames ? '' : 'maxUses', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateInviteRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateInviteRequest copyWith(void Function(CreateInviteRequest) updates) =>
      super.copyWith((message) => updates(message as CreateInviteRequest))
          as CreateInviteRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CreateInviteRequest() / CreateInviteRequest.new instead')
  static CreateInviteRequest create() => CreateInviteRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateInviteRequest._();
  @$core.override
  CreateInviteRequest createEmptyInstance() => CreateInviteRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateInviteRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateInviteRequest>(
          CreateInviteRequest.$_createMessage);
  static CreateInviteRequest? _defaultInstance;

  @$pb.TagNumber(1)
  GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType(GroupType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  GroupRole get role => $_getN(2);
  @$pb.TagNumber(3)
  set role(GroupRole value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.Timestamp get expiresAt => $_getN(3);
  @$pb.TagNumber(4)
  set expiresAt($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExpiresAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpiresAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureExpiresAt() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get maxUses => $_getIZ(4);
  @$pb.TagNumber(5)
  set maxUses($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxUses() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxUses() => $_clearField(5);
}

class CreateInviteResponse extends $pb.GeneratedMessage {
  factory CreateInviteResponse({
    GroupInvite? invite,
  }) {
    final result = CreateInviteResponse._();
    if (invite != null) result.invite = invite;
    return result;
  }

  CreateInviteResponse._();

  factory CreateInviteResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateInviteResponse()..mergeFromBuffer(data, registry);
  factory CreateInviteResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateInviteResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateInviteResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CreateInviteResponse.$_createMessage)
    ..aOM<GroupInvite>(1, _omitFieldNames ? '' : 'invite',
        subBuilder: GroupInvite.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateInviteResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateInviteResponse copyWith(void Function(CreateInviteResponse) updates) =>
      super.copyWith((message) => updates(message as CreateInviteResponse))
          as CreateInviteResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CreateInviteResponse() / CreateInviteResponse.new instead')
  static CreateInviteResponse create() => CreateInviteResponse._();
  static $pb.GeneratedMessage $_createMessage() => CreateInviteResponse._();
  @$core.override
  CreateInviteResponse createEmptyInstance() => CreateInviteResponse._();
  @$core.pragma('dart2js:noInline')
  static CreateInviteResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateInviteResponse>(
          CreateInviteResponse.$_createMessage);
  static CreateInviteResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GroupInvite get invite => $_getN(0);
  @$pb.TagNumber(1)
  set invite(GroupInvite value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInvite() => $_has(0);
  @$pb.TagNumber(1)
  void clearInvite() => $_clearField(1);
  @$pb.TagNumber(1)
  GroupInvite ensureInvite() => $_ensure(0);
}

class AcceptInviteRequest extends $pb.GeneratedMessage {
  factory AcceptInviteRequest({
    $core.String? codeOrToken,
  }) {
    final result = AcceptInviteRequest._();
    if (codeOrToken != null) result.codeOrToken = codeOrToken;
    return result;
  }

  AcceptInviteRequest._();

  factory AcceptInviteRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AcceptInviteRequest()..mergeFromBuffer(data, registry);
  factory AcceptInviteRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AcceptInviteRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AcceptInviteRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: AcceptInviteRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'codeOrToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AcceptInviteRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AcceptInviteRequest copyWith(void Function(AcceptInviteRequest) updates) =>
      super.copyWith((message) => updates(message as AcceptInviteRequest))
          as AcceptInviteRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AcceptInviteRequest() / AcceptInviteRequest.new instead')
  static AcceptInviteRequest create() => AcceptInviteRequest._();
  static $pb.GeneratedMessage $_createMessage() => AcceptInviteRequest._();
  @$core.override
  AcceptInviteRequest createEmptyInstance() => AcceptInviteRequest._();
  @$core.pragma('dart2js:noInline')
  static AcceptInviteRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AcceptInviteRequest>(
          AcceptInviteRequest.$_createMessage);
  static AcceptInviteRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get codeOrToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set codeOrToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCodeOrToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearCodeOrToken() => $_clearField(1);
}

class AcceptInviteResponse extends $pb.GeneratedMessage {
  factory AcceptInviteResponse({
    GroupType? groupType,
    $core.String? groupId,
    GroupRole? assignedRole,
  }) {
    final result = AcceptInviteResponse._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (assignedRole != null) result.assignedRole = assignedRole;
    return result;
  }

  AcceptInviteResponse._();

  factory AcceptInviteResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AcceptInviteResponse()..mergeFromBuffer(data, registry);
  factory AcceptInviteResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AcceptInviteResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AcceptInviteResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: AcceptInviteResponse.$_createMessage)
    ..aE<GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aE<GroupRole>(3, _omitFieldNames ? '' : 'assignedRole',
        enumValues: GroupRole.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AcceptInviteResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AcceptInviteResponse copyWith(void Function(AcceptInviteResponse) updates) =>
      super.copyWith((message) => updates(message as AcceptInviteResponse))
          as AcceptInviteResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AcceptInviteResponse() / AcceptInviteResponse.new instead')
  static AcceptInviteResponse create() => AcceptInviteResponse._();
  static $pb.GeneratedMessage $_createMessage() => AcceptInviteResponse._();
  @$core.override
  AcceptInviteResponse createEmptyInstance() => AcceptInviteResponse._();
  @$core.pragma('dart2js:noInline')
  static AcceptInviteResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AcceptInviteResponse>(
          AcceptInviteResponse.$_createMessage);
  static AcceptInviteResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType(GroupType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  GroupRole get assignedRole => $_getN(2);
  @$pb.TagNumber(3)
  set assignedRole(GroupRole value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAssignedRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearAssignedRole() => $_clearField(3);
}

class UpdateMemberRoleRequest extends $pb.GeneratedMessage {
  factory UpdateMemberRoleRequest({
    GroupType? groupType,
    $core.String? groupId,
    $core.String? userId,
    GroupRole? role,
    $1.Timestamp? expiresAt,
  }) {
    final result = UpdateMemberRoleRequest._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (userId != null) result.userId = userId;
    if (role != null) result.role = role;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  UpdateMemberRoleRequest._();

  factory UpdateMemberRoleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateMemberRoleRequest()..mergeFromBuffer(data, registry);
  factory UpdateMemberRoleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateMemberRoleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateMemberRoleRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: UpdateMemberRoleRequest.$_createMessage)
    ..aE<GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOS(3, _omitFieldNames ? '' : 'userId')
    ..aE<GroupRole>(4, _omitFieldNames ? '' : 'role',
        enumValues: GroupRole.values)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemberRoleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemberRoleRequest copyWith(
          void Function(UpdateMemberRoleRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateMemberRoleRequest))
          as UpdateMemberRoleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateMemberRoleRequest() / UpdateMemberRoleRequest.new instead')
  static UpdateMemberRoleRequest create() => UpdateMemberRoleRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateMemberRoleRequest._();
  @$core.override
  UpdateMemberRoleRequest createEmptyInstance() => UpdateMemberRoleRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateMemberRoleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateMemberRoleRequest>(
          UpdateMemberRoleRequest.$_createMessage);
  static UpdateMemberRoleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType(GroupType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get userId => $_getSZ(2);
  @$pb.TagNumber(3)
  set userId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => $_clearField(3);

  @$pb.TagNumber(4)
  GroupRole get role => $_getN(3);
  @$pb.TagNumber(4)
  set role(GroupRole value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRole() => $_has(3);
  @$pb.TagNumber(4)
  void clearRole() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.Timestamp get expiresAt => $_getN(4);
  @$pb.TagNumber(5)
  set expiresAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasExpiresAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiresAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureExpiresAt() => $_ensure(4);
}

class UpdateMemberRoleResponse extends $pb.GeneratedMessage {
  factory UpdateMemberRoleResponse({
    GroupMember? member,
  }) {
    final result = UpdateMemberRoleResponse._();
    if (member != null) result.member = member;
    return result;
  }

  UpdateMemberRoleResponse._();

  factory UpdateMemberRoleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateMemberRoleResponse()..mergeFromBuffer(data, registry);
  factory UpdateMemberRoleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateMemberRoleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateMemberRoleResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: UpdateMemberRoleResponse.$_createMessage)
    ..aOM<GroupMember>(1, _omitFieldNames ? '' : 'member',
        subBuilder: GroupMember.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemberRoleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemberRoleResponse copyWith(
          void Function(UpdateMemberRoleResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateMemberRoleResponse))
          as UpdateMemberRoleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateMemberRoleResponse() / UpdateMemberRoleResponse.new instead')
  static UpdateMemberRoleResponse create() => UpdateMemberRoleResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpdateMemberRoleResponse._();
  @$core.override
  UpdateMemberRoleResponse createEmptyInstance() =>
      UpdateMemberRoleResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateMemberRoleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateMemberRoleResponse>(
          UpdateMemberRoleResponse.$_createMessage);
  static UpdateMemberRoleResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GroupMember get member => $_getN(0);
  @$pb.TagNumber(1)
  set member(GroupMember value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMember() => $_has(0);
  @$pb.TagNumber(1)
  void clearMember() => $_clearField(1);
  @$pb.TagNumber(1)
  GroupMember ensureMember() => $_ensure(0);
}

class RemoveMemberRequest extends $pb.GeneratedMessage {
  factory RemoveMemberRequest({
    GroupType? groupType,
    $core.String? groupId,
    $core.String? userId,
  }) {
    final result = RemoveMemberRequest._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (userId != null) result.userId = userId;
    return result;
  }

  RemoveMemberRequest._();

  factory RemoveMemberRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberRequest()..mergeFromBuffer(data, registry);
  factory RemoveMemberRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveMemberRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RemoveMemberRequest.$_createMessage)
    ..aE<GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOS(3, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberRequest copyWith(void Function(RemoveMemberRequest) updates) =>
      super.copyWith((message) => updates(message as RemoveMemberRequest))
          as RemoveMemberRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RemoveMemberRequest() / RemoveMemberRequest.new instead')
  static RemoveMemberRequest create() => RemoveMemberRequest._();
  static $pb.GeneratedMessage $_createMessage() => RemoveMemberRequest._();
  @$core.override
  RemoveMemberRequest createEmptyInstance() => RemoveMemberRequest._();
  @$core.pragma('dart2js:noInline')
  static RemoveMemberRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMemberRequest>(
          RemoveMemberRequest.$_createMessage);
  static RemoveMemberRequest? _defaultInstance;

  @$pb.TagNumber(1)
  GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType(GroupType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get userId => $_getSZ(2);
  @$pb.TagNumber(3)
  set userId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => $_clearField(3);
}

class RemoveMemberResponse extends $pb.GeneratedMessage {
  factory RemoveMemberResponse({
    $core.bool? removed,
  }) {
    final result = RemoveMemberResponse._();
    if (removed != null) result.removed = removed;
    return result;
  }

  RemoveMemberResponse._();

  factory RemoveMemberResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberResponse()..mergeFromBuffer(data, registry);
  factory RemoveMemberResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveMemberResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveMemberResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RemoveMemberResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'removed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveMemberResponse copyWith(void Function(RemoveMemberResponse) updates) =>
      super.copyWith((message) => updates(message as RemoveMemberResponse))
          as RemoveMemberResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveMemberResponse() / RemoveMemberResponse.new instead')
  static RemoveMemberResponse create() => RemoveMemberResponse._();
  static $pb.GeneratedMessage $_createMessage() => RemoveMemberResponse._();
  @$core.override
  RemoveMemberResponse createEmptyInstance() => RemoveMemberResponse._();
  @$core.pragma('dart2js:noInline')
  static RemoveMemberResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveMemberResponse>(
          RemoveMemberResponse.$_createMessage);
  static RemoveMemberResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get removed => $_getBF(0);
  @$pb.TagNumber(1)
  set removed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoved() => $_clearField(1);
}

class LeaveGroupRequest extends $pb.GeneratedMessage {
  factory LeaveGroupRequest({
    GroupType? groupType,
    $core.String? groupId,
  }) {
    final result = LeaveGroupRequest._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    return result;
  }

  LeaveGroupRequest._();

  factory LeaveGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveGroupRequest()..mergeFromBuffer(data, registry);
  factory LeaveGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeaveGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: LeaveGroupRequest.$_createMessage)
    ..aE<GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveGroupRequest copyWith(void Function(LeaveGroupRequest) updates) =>
      super.copyWith((message) => updates(message as LeaveGroupRequest))
          as LeaveGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LeaveGroupRequest() / LeaveGroupRequest.new instead')
  static LeaveGroupRequest create() => LeaveGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => LeaveGroupRequest._();
  @$core.override
  LeaveGroupRequest createEmptyInstance() => LeaveGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static LeaveGroupRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LeaveGroupRequest>(
          LeaveGroupRequest.$_createMessage);
  static LeaveGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType(GroupType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupType() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);
}

class LeaveGroupResponse extends $pb.GeneratedMessage {
  factory LeaveGroupResponse({
    $core.bool? left,
  }) {
    final result = LeaveGroupResponse._();
    if (left != null) result.left = left;
    return result;
  }

  LeaveGroupResponse._();

  factory LeaveGroupResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveGroupResponse()..mergeFromBuffer(data, registry);
  factory LeaveGroupResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveGroupResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeaveGroupResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: LeaveGroupResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'left')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveGroupResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveGroupResponse copyWith(void Function(LeaveGroupResponse) updates) =>
      super.copyWith((message) => updates(message as LeaveGroupResponse))
          as LeaveGroupResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LeaveGroupResponse() / LeaveGroupResponse.new instead')
  static LeaveGroupResponse create() => LeaveGroupResponse._();
  static $pb.GeneratedMessage $_createMessage() => LeaveGroupResponse._();
  @$core.override
  LeaveGroupResponse createEmptyInstance() => LeaveGroupResponse._();
  @$core.pragma('dart2js:noInline')
  static LeaveGroupResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LeaveGroupResponse>(
          LeaveGroupResponse.$_createMessage);
  static LeaveGroupResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get left => $_getBF(0);
  @$pb.TagNumber(1)
  set left($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLeft() => $_has(0);
  @$pb.TagNumber(1)
  void clearLeft() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
