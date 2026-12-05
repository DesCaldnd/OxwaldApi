// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/devices.proto.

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

import 'devices.pbenum.dart';
import 'groups.pbenum.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'devices.pbenum.dart';

/// Registered user or worker device with Ed25519 and X25519 public keys.
class Device extends $pb.GeneratedMessage {
  factory Device({
    $core.String? deviceId,
    $core.String? userId,
    $core.String? name,
    DevicePlatform? platform,
    $core.List<$core.int>? ed25519Pub,
    $core.List<$core.int>? x25519Pub,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.String>? lanEndpoints,
    $1.Timestamp? lastSeenAt,
    $1.Timestamp? revokedAt,
  }) {
    final result = Device._();
    if (deviceId != null) result.deviceId = deviceId;
    if (userId != null) result.userId = userId;
    if (name != null) result.name = name;
    if (platform != null) result.platform = platform;
    if (ed25519Pub != null) result.ed25519Pub = ed25519Pub;
    if (x25519Pub != null) result.x25519Pub = x25519Pub;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (lanEndpoints != null) result.lanEndpoints.addAll(lanEndpoints);
    if (lastSeenAt != null) result.lastSeenAt = lastSeenAt;
    if (revokedAt != null) result.revokedAt = revokedAt;
    return result;
  }

  Device._();

  factory Device.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Device()..mergeFromBuffer(data, registry);
  factory Device.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Device()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Device',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: Device.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aE<DevicePlatform>(4, _omitFieldNames ? '' : 'platform',
        enumValues: DevicePlatform.values)
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'ed25519Pub', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'x25519Pub', $pb.PbFieldType.OY)
    ..pPS(7, _omitFieldNames ? '' : 'capabilities')
    ..pPS(8, _omitFieldNames ? '' : 'lanEndpoints')
    ..aOM<$1.Timestamp>(9, _omitFieldNames ? '' : 'lastSeenAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'revokedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Device clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Device copyWith(void Function(Device) updates) =>
      super.copyWith((message) => updates(message as Device)) as Device;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Device() / Device.new instead')
  static Device create() => Device._();
  static $pb.GeneratedMessage $_createMessage() => Device._();
  @$core.override
  Device createEmptyInstance() => Device._();
  @$core.pragma('dart2js:noInline')
  static Device getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Device>(Device.$_createMessage);
  static Device? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  DevicePlatform get platform => $_getN(3);
  @$pb.TagNumber(4)
  set platform(DevicePlatform value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get ed25519Pub => $_getN(4);
  @$pb.TagNumber(5)
  set ed25519Pub($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEd25519Pub() => $_has(4);
  @$pb.TagNumber(5)
  void clearEd25519Pub() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get x25519Pub => $_getN(5);
  @$pb.TagNumber(6)
  set x25519Pub($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasX25519Pub() => $_has(5);
  @$pb.TagNumber(6)
  void clearX25519Pub() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get capabilities => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get lanEndpoints => $_getList(7);

  @$pb.TagNumber(9)
  $1.Timestamp get lastSeenAt => $_getN(8);
  @$pb.TagNumber(9)
  set lastSeenAt($1.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasLastSeenAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearLastSeenAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Timestamp ensureLastSeenAt() => $_ensure(8);

  @$pb.TagNumber(10)
  $1.Timestamp get revokedAt => $_getN(9);
  @$pb.TagNumber(10)
  set revokedAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasRevokedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearRevokedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureRevokedAt() => $_ensure(9);
}

/// Public key directory entry for an active device.
class DeviceKeyEntry extends $pb.GeneratedMessage {
  factory DeviceKeyEntry({
    $core.String? deviceId,
    $core.String? userId,
    $core.String? name,
    DevicePlatform? platform,
    $core.List<$core.int>? ed25519Pub,
    $core.List<$core.int>? x25519Pub,
    $core.Iterable<$core.String>? capabilities,
  }) {
    final result = DeviceKeyEntry._();
    if (deviceId != null) result.deviceId = deviceId;
    if (userId != null) result.userId = userId;
    if (name != null) result.name = name;
    if (platform != null) result.platform = platform;
    if (ed25519Pub != null) result.ed25519Pub = ed25519Pub;
    if (x25519Pub != null) result.x25519Pub = x25519Pub;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    return result;
  }

  DeviceKeyEntry._();

  factory DeviceKeyEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceKeyEntry()..mergeFromBuffer(data, registry);
  factory DeviceKeyEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceKeyEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceKeyEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: DeviceKeyEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aE<DevicePlatform>(4, _omitFieldNames ? '' : 'platform',
        enumValues: DevicePlatform.values)
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'ed25519Pub', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'x25519Pub', $pb.PbFieldType.OY)
    ..pPS(7, _omitFieldNames ? '' : 'capabilities')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceKeyEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceKeyEntry copyWith(void Function(DeviceKeyEntry) updates) =>
      super.copyWith((message) => updates(message as DeviceKeyEntry))
          as DeviceKeyEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceKeyEntry() / DeviceKeyEntry.new instead')
  static DeviceKeyEntry create() => DeviceKeyEntry._();
  static $pb.GeneratedMessage $_createMessage() => DeviceKeyEntry._();
  @$core.override
  DeviceKeyEntry createEmptyInstance() => DeviceKeyEntry._();
  @$core.pragma('dart2js:noInline')
  static DeviceKeyEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceKeyEntry>(
          DeviceKeyEntry.$_createMessage);
  static DeviceKeyEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  DevicePlatform get platform => $_getN(3);
  @$pb.TagNumber(4)
  set platform(DevicePlatform value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get ed25519Pub => $_getN(4);
  @$pb.TagNumber(5)
  set ed25519Pub($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEd25519Pub() => $_has(4);
  @$pb.TagNumber(5)
  void clearEd25519Pub() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get x25519Pub => $_getN(5);
  @$pb.TagNumber(6)
  set x25519Pub($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasX25519Pub() => $_has(5);
  @$pb.TagNumber(6)
  void clearX25519Pub() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get capabilities => $_getList(6);
}

/// Server-signed bundle of active device keys for a user, Family, or Team.
class GroupDeviceKeysBundle extends $pb.GeneratedMessage {
  factory GroupDeviceKeysBundle({
    $2.GroupType? groupType,
    $core.String? groupId,
    $core.Iterable<DeviceKeyEntry>? devices,
    $1.Timestamp? issuedAt,
    $1.Timestamp? expiresAt,
    $core.List<$core.int>? payload,
    $core.List<$core.int>? serverSignatureEd25519,
    $core.String? signingKeyId,
  }) {
    final result = GroupDeviceKeysBundle._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (devices != null) result.devices.addAll(devices);
    if (issuedAt != null) result.issuedAt = issuedAt;
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (payload != null) result.payload = payload;
    if (serverSignatureEd25519 != null)
      result.serverSignatureEd25519 = serverSignatureEd25519;
    if (signingKeyId != null) result.signingKeyId = signingKeyId;
    return result;
  }

  GroupDeviceKeysBundle._();

  factory GroupDeviceKeysBundle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupDeviceKeysBundle()..mergeFromBuffer(data, registry);
  factory GroupDeviceKeysBundle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupDeviceKeysBundle()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupDeviceKeysBundle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GroupDeviceKeysBundle.$_createMessage)
    ..aE<$2.GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: $2.GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..pPM<DeviceKeyEntry>(3, _omitFieldNames ? '' : 'devices',
        subBuilder: DeviceKeyEntry.$_createMessage)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'issuedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        7, _omitFieldNames ? '' : 'serverSignatureEd25519', $pb.PbFieldType.OY)
    ..aOS(8, _omitFieldNames ? '' : 'signingKeyId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupDeviceKeysBundle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupDeviceKeysBundle copyWith(
          void Function(GroupDeviceKeysBundle) updates) =>
      super.copyWith((message) => updates(message as GroupDeviceKeysBundle))
          as GroupDeviceKeysBundle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GroupDeviceKeysBundle() / GroupDeviceKeysBundle.new instead')
  static GroupDeviceKeysBundle create() => GroupDeviceKeysBundle._();
  static $pb.GeneratedMessage $_createMessage() => GroupDeviceKeysBundle._();
  @$core.override
  GroupDeviceKeysBundle createEmptyInstance() => GroupDeviceKeysBundle._();
  @$core.pragma('dart2js:noInline')
  static GroupDeviceKeysBundle getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GroupDeviceKeysBundle>(
          GroupDeviceKeysBundle.$_createMessage);
  static GroupDeviceKeysBundle? _defaultInstance;

  @$pb.TagNumber(1)
  $2.GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType($2.GroupType value) => $_setField(1, value);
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
  $pb.PbList<DeviceKeyEntry> get devices => $_getList(2);

  @$pb.TagNumber(4)
  $1.Timestamp get issuedAt => $_getN(3);
  @$pb.TagNumber(4)
  set issuedAt($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasIssuedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearIssuedAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureIssuedAt() => $_ensure(3);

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

  @$pb.TagNumber(6)
  $core.List<$core.int> get payload => $_getN(5);
  @$pb.TagNumber(6)
  set payload($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPayload() => $_has(5);
  @$pb.TagNumber(6)
  void clearPayload() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get serverSignatureEd25519 => $_getN(6);
  @$pb.TagNumber(7)
  set serverSignatureEd25519($core.List<$core.int> value) =>
      $_setBytes(6, value);
  @$pb.TagNumber(7)
  $core.bool hasServerSignatureEd25519() => $_has(6);
  @$pb.TagNumber(7)
  void clearServerSignatureEd25519() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get signingKeyId => $_getSZ(7);
  @$pb.TagNumber(8)
  set signingKeyId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSigningKeyId() => $_has(7);
  @$pb.TagNumber(8)
  void clearSigningKeyId() => $_clearField(8);
}

/// Published P2P network endpoint for a device.
class PeerEndpoint extends $pb.GeneratedMessage {
  factory PeerEndpoint({
    $core.String? deviceId,
    $core.String? userId,
    $core.String? appId,
    $core.Iterable<$core.String>? addresses,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $1.Timestamp? updatedAt,
    $1.Timestamp? expiresAt,
  }) {
    final result = PeerEndpoint._();
    if (deviceId != null) result.deviceId = deviceId;
    if (userId != null) result.userId = userId;
    if (appId != null) result.appId = appId;
    if (addresses != null) result.addresses.addAll(addresses);
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (metadata != null) result.metadata.addEntries(metadata);
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  PeerEndpoint._();

  factory PeerEndpoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PeerEndpoint()..mergeFromBuffer(data, registry);
  factory PeerEndpoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PeerEndpoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PeerEndpoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PeerEndpoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'appId')
    ..pPS(4, _omitFieldNames ? '' : 'addresses')
    ..pPS(5, _omitFieldNames ? '' : 'capabilities')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'PeerEndpoint.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('oxwald.id.v1'))
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PeerEndpoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PeerEndpoint copyWith(void Function(PeerEndpoint) updates) =>
      super.copyWith((message) => updates(message as PeerEndpoint))
          as PeerEndpoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PeerEndpoint() / PeerEndpoint.new instead')
  static PeerEndpoint create() => PeerEndpoint._();
  static $pb.GeneratedMessage $_createMessage() => PeerEndpoint._();
  @$core.override
  PeerEndpoint createEmptyInstance() => PeerEndpoint._();
  @$core.pragma('dart2js:noInline')
  static PeerEndpoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PeerEndpoint>(
          PeerEndpoint.$_createMessage);
  static PeerEndpoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get appId => $_getSZ(2);
  @$pb.TagNumber(3)
  set appId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get addresses => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get capabilities => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(5);

  @$pb.TagNumber(7)
  $1.Timestamp get updatedAt => $_getN(6);
  @$pb.TagNumber(7)
  set updatedAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdatedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureUpdatedAt() => $_ensure(6);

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
}

/// Presence update emitted on the P2P discovery stream.
class PeerEvent extends $pb.GeneratedMessage {
  factory PeerEvent({
    PeerEventType? type,
    PeerEndpoint? peer,
    $1.Timestamp? occurredAt,
  }) {
    final result = PeerEvent._();
    if (type != null) result.type = type;
    if (peer != null) result.peer = peer;
    if (occurredAt != null) result.occurredAt = occurredAt;
    return result;
  }

  PeerEvent._();

  factory PeerEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PeerEvent()..mergeFromBuffer(data, registry);
  factory PeerEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PeerEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PeerEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PeerEvent.$_createMessage)
    ..aE<PeerEventType>(1, _omitFieldNames ? '' : 'type',
        enumValues: PeerEventType.values)
    ..aOM<PeerEndpoint>(2, _omitFieldNames ? '' : 'peer',
        subBuilder: PeerEndpoint.$_createMessage)
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'occurredAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PeerEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PeerEvent copyWith(void Function(PeerEvent) updates) =>
      super.copyWith((message) => updates(message as PeerEvent)) as PeerEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PeerEvent() / PeerEvent.new instead')
  static PeerEvent create() => PeerEvent._();
  static $pb.GeneratedMessage $_createMessage() => PeerEvent._();
  @$core.override
  PeerEvent createEmptyInstance() => PeerEvent._();
  @$core.pragma('dart2js:noInline')
  static PeerEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PeerEvent>(PeerEvent.$_createMessage);
  static PeerEvent? _defaultInstance;

  @$pb.TagNumber(1)
  PeerEventType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(PeerEventType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  PeerEndpoint get peer => $_getN(1);
  @$pb.TagNumber(2)
  set peer(PeerEndpoint value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPeer() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeer() => $_clearField(2);
  @$pb.TagNumber(2)
  PeerEndpoint ensurePeer() => $_ensure(1);

  @$pb.TagNumber(3)
  $1.Timestamp get occurredAt => $_getN(2);
  @$pb.TagNumber(3)
  set occurredAt($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasOccurredAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearOccurredAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureOccurredAt() => $_ensure(2);
}

class RegisterDeviceRequest extends $pb.GeneratedMessage {
  factory RegisterDeviceRequest({
    $core.String? name,
    DevicePlatform? platform,
    $core.List<$core.int>? ed25519Pub,
    $core.List<$core.int>? x25519Pub,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.String>? lanEndpoints,
  }) {
    final result = RegisterDeviceRequest._();
    if (name != null) result.name = name;
    if (platform != null) result.platform = platform;
    if (ed25519Pub != null) result.ed25519Pub = ed25519Pub;
    if (x25519Pub != null) result.x25519Pub = x25519Pub;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (lanEndpoints != null) result.lanEndpoints.addAll(lanEndpoints);
    return result;
  }

  RegisterDeviceRequest._();

  factory RegisterDeviceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterDeviceRequest()..mergeFromBuffer(data, registry);
  factory RegisterDeviceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterDeviceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterDeviceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RegisterDeviceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aE<DevicePlatform>(2, _omitFieldNames ? '' : 'platform',
        enumValues: DevicePlatform.values)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'ed25519Pub', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'x25519Pub', $pb.PbFieldType.OY)
    ..pPS(5, _omitFieldNames ? '' : 'capabilities')
    ..pPS(6, _omitFieldNames ? '' : 'lanEndpoints')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterDeviceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterDeviceRequest copyWith(
          void Function(RegisterDeviceRequest) updates) =>
      super.copyWith((message) => updates(message as RegisterDeviceRequest))
          as RegisterDeviceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegisterDeviceRequest() / RegisterDeviceRequest.new instead')
  static RegisterDeviceRequest create() => RegisterDeviceRequest._();
  static $pb.GeneratedMessage $_createMessage() => RegisterDeviceRequest._();
  @$core.override
  RegisterDeviceRequest createEmptyInstance() => RegisterDeviceRequest._();
  @$core.pragma('dart2js:noInline')
  static RegisterDeviceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterDeviceRequest>(
          RegisterDeviceRequest.$_createMessage);
  static RegisterDeviceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  DevicePlatform get platform => $_getN(1);
  @$pb.TagNumber(2)
  set platform(DevicePlatform value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get ed25519Pub => $_getN(2);
  @$pb.TagNumber(3)
  set ed25519Pub($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEd25519Pub() => $_has(2);
  @$pb.TagNumber(3)
  void clearEd25519Pub() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get x25519Pub => $_getN(3);
  @$pb.TagNumber(4)
  set x25519Pub($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasX25519Pub() => $_has(3);
  @$pb.TagNumber(4)
  void clearX25519Pub() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get capabilities => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get lanEndpoints => $_getList(5);
}

class RegisterDeviceResponse extends $pb.GeneratedMessage {
  factory RegisterDeviceResponse({
    Device? device,
  }) {
    final result = RegisterDeviceResponse._();
    if (device != null) result.device = device;
    return result;
  }

  RegisterDeviceResponse._();

  factory RegisterDeviceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterDeviceResponse()..mergeFromBuffer(data, registry);
  factory RegisterDeviceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RegisterDeviceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterDeviceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RegisterDeviceResponse.$_createMessage)
    ..aOM<Device>(1, _omitFieldNames ? '' : 'device',
        subBuilder: Device.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterDeviceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterDeviceResponse copyWith(
          void Function(RegisterDeviceResponse) updates) =>
      super.copyWith((message) => updates(message as RegisterDeviceResponse))
          as RegisterDeviceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RegisterDeviceResponse() / RegisterDeviceResponse.new instead')
  static RegisterDeviceResponse create() => RegisterDeviceResponse._();
  static $pb.GeneratedMessage $_createMessage() => RegisterDeviceResponse._();
  @$core.override
  RegisterDeviceResponse createEmptyInstance() => RegisterDeviceResponse._();
  @$core.pragma('dart2js:noInline')
  static RegisterDeviceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterDeviceResponse>(
          RegisterDeviceResponse.$_createMessage);
  static RegisterDeviceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Device get device => $_getN(0);
  @$pb.TagNumber(1)
  set device(Device value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDevice() => $_has(0);
  @$pb.TagNumber(1)
  void clearDevice() => $_clearField(1);
  @$pb.TagNumber(1)
  Device ensureDevice() => $_ensure(0);
}

class UpdateDeviceHeartbeatRequest extends $pb.GeneratedMessage {
  factory UpdateDeviceHeartbeatRequest({
    $core.String? deviceId,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.String>? lanEndpoints,
  }) {
    final result = UpdateDeviceHeartbeatRequest._();
    if (deviceId != null) result.deviceId = deviceId;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (lanEndpoints != null) result.lanEndpoints.addAll(lanEndpoints);
    return result;
  }

  UpdateDeviceHeartbeatRequest._();

  factory UpdateDeviceHeartbeatRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDeviceHeartbeatRequest()..mergeFromBuffer(data, registry);
  factory UpdateDeviceHeartbeatRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDeviceHeartbeatRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDeviceHeartbeatRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: UpdateDeviceHeartbeatRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..pPS(2, _omitFieldNames ? '' : 'capabilities')
    ..pPS(3, _omitFieldNames ? '' : 'lanEndpoints')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDeviceHeartbeatRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDeviceHeartbeatRequest copyWith(
          void Function(UpdateDeviceHeartbeatRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateDeviceHeartbeatRequest))
          as UpdateDeviceHeartbeatRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateDeviceHeartbeatRequest() / UpdateDeviceHeartbeatRequest.new instead')
  static UpdateDeviceHeartbeatRequest create() =>
      UpdateDeviceHeartbeatRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateDeviceHeartbeatRequest._();
  @$core.override
  UpdateDeviceHeartbeatRequest createEmptyInstance() =>
      UpdateDeviceHeartbeatRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateDeviceHeartbeatRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDeviceHeartbeatRequest>(
          UpdateDeviceHeartbeatRequest.$_createMessage);
  static UpdateDeviceHeartbeatRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get capabilities => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get lanEndpoints => $_getList(2);
}

class UpdateDeviceHeartbeatResponse extends $pb.GeneratedMessage {
  factory UpdateDeviceHeartbeatResponse({
    $1.Timestamp? lastSeenAt,
  }) {
    final result = UpdateDeviceHeartbeatResponse._();
    if (lastSeenAt != null) result.lastSeenAt = lastSeenAt;
    return result;
  }

  UpdateDeviceHeartbeatResponse._();

  factory UpdateDeviceHeartbeatResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDeviceHeartbeatResponse()..mergeFromBuffer(data, registry);
  factory UpdateDeviceHeartbeatResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateDeviceHeartbeatResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDeviceHeartbeatResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: UpdateDeviceHeartbeatResponse.$_createMessage)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'lastSeenAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDeviceHeartbeatResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDeviceHeartbeatResponse copyWith(
          void Function(UpdateDeviceHeartbeatResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateDeviceHeartbeatResponse))
          as UpdateDeviceHeartbeatResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateDeviceHeartbeatResponse() / UpdateDeviceHeartbeatResponse.new instead')
  static UpdateDeviceHeartbeatResponse create() =>
      UpdateDeviceHeartbeatResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateDeviceHeartbeatResponse._();
  @$core.override
  UpdateDeviceHeartbeatResponse createEmptyInstance() =>
      UpdateDeviceHeartbeatResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateDeviceHeartbeatResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDeviceHeartbeatResponse>(
          UpdateDeviceHeartbeatResponse.$_createMessage);
  static UpdateDeviceHeartbeatResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Timestamp get lastSeenAt => $_getN(0);
  @$pb.TagNumber(1)
  set lastSeenAt($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLastSeenAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearLastSeenAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensureLastSeenAt() => $_ensure(0);
}

class ListMyDevicesRequest extends $pb.GeneratedMessage {
  factory ListMyDevicesRequest({
    $core.bool? includeRevoked,
  }) {
    final result = ListMyDevicesRequest._();
    if (includeRevoked != null) result.includeRevoked = includeRevoked;
    return result;
  }

  ListMyDevicesRequest._();

  factory ListMyDevicesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyDevicesRequest()..mergeFromBuffer(data, registry);
  factory ListMyDevicesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyDevicesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyDevicesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ListMyDevicesRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'includeRevoked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyDevicesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyDevicesRequest copyWith(void Function(ListMyDevicesRequest) updates) =>
      super.copyWith((message) => updates(message as ListMyDevicesRequest))
          as ListMyDevicesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMyDevicesRequest() / ListMyDevicesRequest.new instead')
  static ListMyDevicesRequest create() => ListMyDevicesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListMyDevicesRequest._();
  @$core.override
  ListMyDevicesRequest createEmptyInstance() => ListMyDevicesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMyDevicesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyDevicesRequest>(
          ListMyDevicesRequest.$_createMessage);
  static ListMyDevicesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeRevoked => $_getBF(0);
  @$pb.TagNumber(1)
  set includeRevoked($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeRevoked() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeRevoked() => $_clearField(1);
}

class ListMyDevicesResponse extends $pb.GeneratedMessage {
  factory ListMyDevicesResponse({
    $core.Iterable<Device>? devices,
  }) {
    final result = ListMyDevicesResponse._();
    if (devices != null) result.devices.addAll(devices);
    return result;
  }

  ListMyDevicesResponse._();

  factory ListMyDevicesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyDevicesResponse()..mergeFromBuffer(data, registry);
  factory ListMyDevicesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyDevicesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyDevicesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ListMyDevicesResponse.$_createMessage)
    ..pPM<Device>(1, _omitFieldNames ? '' : 'devices',
        subBuilder: Device.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyDevicesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyDevicesResponse copyWith(
          void Function(ListMyDevicesResponse) updates) =>
      super.copyWith((message) => updates(message as ListMyDevicesResponse))
          as ListMyDevicesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListMyDevicesResponse() / ListMyDevicesResponse.new instead')
  static ListMyDevicesResponse create() => ListMyDevicesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListMyDevicesResponse._();
  @$core.override
  ListMyDevicesResponse createEmptyInstance() => ListMyDevicesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMyDevicesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyDevicesResponse>(
          ListMyDevicesResponse.$_createMessage);
  static ListMyDevicesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Device> get devices => $_getList(0);
}

class RevokeDeviceRequest extends $pb.GeneratedMessage {
  factory RevokeDeviceRequest({
    $core.String? deviceId,
    $core.String? reason,
  }) {
    final result = RevokeDeviceRequest._();
    if (deviceId != null) result.deviceId = deviceId;
    if (reason != null) result.reason = reason;
    return result;
  }

  RevokeDeviceRequest._();

  factory RevokeDeviceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDeviceRequest()..mergeFromBuffer(data, registry);
  factory RevokeDeviceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDeviceRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeDeviceRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RevokeDeviceRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDeviceRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDeviceRequest copyWith(void Function(RevokeDeviceRequest) updates) =>
      super.copyWith((message) => updates(message as RevokeDeviceRequest))
          as RevokeDeviceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RevokeDeviceRequest() / RevokeDeviceRequest.new instead')
  static RevokeDeviceRequest create() => RevokeDeviceRequest._();
  static $pb.GeneratedMessage $_createMessage() => RevokeDeviceRequest._();
  @$core.override
  RevokeDeviceRequest createEmptyInstance() => RevokeDeviceRequest._();
  @$core.pragma('dart2js:noInline')
  static RevokeDeviceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeDeviceRequest>(
          RevokeDeviceRequest.$_createMessage);
  static RevokeDeviceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class RevokeDeviceResponse extends $pb.GeneratedMessage {
  factory RevokeDeviceResponse({
    $1.Timestamp? revokedAt,
  }) {
    final result = RevokeDeviceResponse._();
    if (revokedAt != null) result.revokedAt = revokedAt;
    return result;
  }

  RevokeDeviceResponse._();

  factory RevokeDeviceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDeviceResponse()..mergeFromBuffer(data, registry);
  factory RevokeDeviceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeDeviceResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeDeviceResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RevokeDeviceResponse.$_createMessage)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'revokedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDeviceResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeDeviceResponse copyWith(void Function(RevokeDeviceResponse) updates) =>
      super.copyWith((message) => updates(message as RevokeDeviceResponse))
          as RevokeDeviceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeDeviceResponse() / RevokeDeviceResponse.new instead')
  static RevokeDeviceResponse create() => RevokeDeviceResponse._();
  static $pb.GeneratedMessage $_createMessage() => RevokeDeviceResponse._();
  @$core.override
  RevokeDeviceResponse createEmptyInstance() => RevokeDeviceResponse._();
  @$core.pragma('dart2js:noInline')
  static RevokeDeviceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeDeviceResponse>(
          RevokeDeviceResponse.$_createMessage);
  static RevokeDeviceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Timestamp get revokedAt => $_getN(0);
  @$pb.TagNumber(1)
  set revokedAt($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRevokedAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearRevokedAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensureRevokedAt() => $_ensure(0);
}

class ListGroupDeviceKeysRequest extends $pb.GeneratedMessage {
  factory ListGroupDeviceKeysRequest({
    $2.GroupType? groupType,
    $core.String? groupId,
  }) {
    final result = ListGroupDeviceKeysRequest._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    return result;
  }

  ListGroupDeviceKeysRequest._();

  factory ListGroupDeviceKeysRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGroupDeviceKeysRequest()..mergeFromBuffer(data, registry);
  factory ListGroupDeviceKeysRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGroupDeviceKeysRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListGroupDeviceKeysRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ListGroupDeviceKeysRequest.$_createMessage)
    ..aE<$2.GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: $2.GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGroupDeviceKeysRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGroupDeviceKeysRequest copyWith(
          void Function(ListGroupDeviceKeysRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListGroupDeviceKeysRequest))
          as ListGroupDeviceKeysRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListGroupDeviceKeysRequest() / ListGroupDeviceKeysRequest.new instead')
  static ListGroupDeviceKeysRequest create() => ListGroupDeviceKeysRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListGroupDeviceKeysRequest._();
  @$core.override
  ListGroupDeviceKeysRequest createEmptyInstance() =>
      ListGroupDeviceKeysRequest._();
  @$core.pragma('dart2js:noInline')
  static ListGroupDeviceKeysRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListGroupDeviceKeysRequest>(
          ListGroupDeviceKeysRequest.$_createMessage);
  static ListGroupDeviceKeysRequest? _defaultInstance;

  /// Leave unspecified and group_id empty to query the caller's own devices.
  @$pb.TagNumber(1)
  $2.GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType($2.GroupType value) => $_setField(1, value);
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

class ListGroupDeviceKeysResponse extends $pb.GeneratedMessage {
  factory ListGroupDeviceKeysResponse({
    GroupDeviceKeysBundle? bundle,
  }) {
    final result = ListGroupDeviceKeysResponse._();
    if (bundle != null) result.bundle = bundle;
    return result;
  }

  ListGroupDeviceKeysResponse._();

  factory ListGroupDeviceKeysResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGroupDeviceKeysResponse()..mergeFromBuffer(data, registry);
  factory ListGroupDeviceKeysResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListGroupDeviceKeysResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListGroupDeviceKeysResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ListGroupDeviceKeysResponse.$_createMessage)
    ..aOM<GroupDeviceKeysBundle>(1, _omitFieldNames ? '' : 'bundle',
        subBuilder: GroupDeviceKeysBundle.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGroupDeviceKeysResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListGroupDeviceKeysResponse copyWith(
          void Function(ListGroupDeviceKeysResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListGroupDeviceKeysResponse))
          as ListGroupDeviceKeysResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListGroupDeviceKeysResponse() / ListGroupDeviceKeysResponse.new instead')
  static ListGroupDeviceKeysResponse create() =>
      ListGroupDeviceKeysResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListGroupDeviceKeysResponse._();
  @$core.override
  ListGroupDeviceKeysResponse createEmptyInstance() =>
      ListGroupDeviceKeysResponse._();
  @$core.pragma('dart2js:noInline')
  static ListGroupDeviceKeysResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListGroupDeviceKeysResponse>(
          ListGroupDeviceKeysResponse.$_createMessage);
  static ListGroupDeviceKeysResponse? _defaultInstance;

  @$pb.TagNumber(1)
  GroupDeviceKeysBundle get bundle => $_getN(0);
  @$pb.TagNumber(1)
  set bundle(GroupDeviceKeysBundle value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBundle() => $_has(0);
  @$pb.TagNumber(1)
  void clearBundle() => $_clearField(1);
  @$pb.TagNumber(1)
  GroupDeviceKeysBundle ensureBundle() => $_ensure(0);
}

class PublishP2PEndpointRequest extends $pb.GeneratedMessage {
  factory PublishP2PEndpointRequest({
    $core.String? deviceId,
    $core.String? appId,
    $core.Iterable<$core.String>? addresses,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
    $core.int? ttlSec,
  }) {
    final result = PublishP2PEndpointRequest._();
    if (deviceId != null) result.deviceId = deviceId;
    if (appId != null) result.appId = appId;
    if (addresses != null) result.addresses.addAll(addresses);
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (metadata != null) result.metadata.addEntries(metadata);
    if (ttlSec != null) result.ttlSec = ttlSec;
    return result;
  }

  PublishP2PEndpointRequest._();

  factory PublishP2PEndpointRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishP2PEndpointRequest()..mergeFromBuffer(data, registry);
  factory PublishP2PEndpointRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishP2PEndpointRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PublishP2PEndpointRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PublishP2PEndpointRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..pPS(3, _omitFieldNames ? '' : 'addresses')
    ..pPS(4, _omitFieldNames ? '' : 'capabilities')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'PublishP2PEndpointRequest.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('oxwald.id.v1'))
    ..aI(6, _omitFieldNames ? '' : 'ttlSec', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishP2PEndpointRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishP2PEndpointRequest copyWith(
          void Function(PublishP2PEndpointRequest) updates) =>
      super.copyWith((message) => updates(message as PublishP2PEndpointRequest))
          as PublishP2PEndpointRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PublishP2PEndpointRequest() / PublishP2PEndpointRequest.new instead')
  static PublishP2PEndpointRequest create() => PublishP2PEndpointRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      PublishP2PEndpointRequest._();
  @$core.override
  PublishP2PEndpointRequest createEmptyInstance() =>
      PublishP2PEndpointRequest._();
  @$core.pragma('dart2js:noInline')
  static PublishP2PEndpointRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PublishP2PEndpointRequest>(
          PublishP2PEndpointRequest.$_createMessage);
  static PublishP2PEndpointRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get addresses => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get capabilities => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(4);

  @$pb.TagNumber(6)
  $core.int get ttlSec => $_getIZ(5);
  @$pb.TagNumber(6)
  set ttlSec($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTtlSec() => $_has(5);
  @$pb.TagNumber(6)
  void clearTtlSec() => $_clearField(6);
}

class PublishP2PEndpointResponse extends $pb.GeneratedMessage {
  factory PublishP2PEndpointResponse({
    PeerEndpoint? endpoint,
  }) {
    final result = PublishP2PEndpointResponse._();
    if (endpoint != null) result.endpoint = endpoint;
    return result;
  }

  PublishP2PEndpointResponse._();

  factory PublishP2PEndpointResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishP2PEndpointResponse()..mergeFromBuffer(data, registry);
  factory PublishP2PEndpointResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishP2PEndpointResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PublishP2PEndpointResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PublishP2PEndpointResponse.$_createMessage)
    ..aOM<PeerEndpoint>(1, _omitFieldNames ? '' : 'endpoint',
        subBuilder: PeerEndpoint.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishP2PEndpointResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishP2PEndpointResponse copyWith(
          void Function(PublishP2PEndpointResponse) updates) =>
      super.copyWith(
              (message) => updates(message as PublishP2PEndpointResponse))
          as PublishP2PEndpointResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PublishP2PEndpointResponse() / PublishP2PEndpointResponse.new instead')
  static PublishP2PEndpointResponse create() => PublishP2PEndpointResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      PublishP2PEndpointResponse._();
  @$core.override
  PublishP2PEndpointResponse createEmptyInstance() =>
      PublishP2PEndpointResponse._();
  @$core.pragma('dart2js:noInline')
  static PublishP2PEndpointResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PublishP2PEndpointResponse>(
          PublishP2PEndpointResponse.$_createMessage);
  static PublishP2PEndpointResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PeerEndpoint get endpoint => $_getN(0);
  @$pb.TagNumber(1)
  set endpoint(PeerEndpoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEndpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearEndpoint() => $_clearField(1);
  @$pb.TagNumber(1)
  PeerEndpoint ensureEndpoint() => $_ensure(0);
}

class WatchGroupPeersRequest extends $pb.GeneratedMessage {
  factory WatchGroupPeersRequest({
    $2.GroupType? groupType,
    $core.String? groupId,
    $core.String? appId,
  }) {
    final result = WatchGroupPeersRequest._();
    if (groupType != null) result.groupType = groupType;
    if (groupId != null) result.groupId = groupId;
    if (appId != null) result.appId = appId;
    return result;
  }

  WatchGroupPeersRequest._();

  factory WatchGroupPeersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchGroupPeersRequest()..mergeFromBuffer(data, registry);
  factory WatchGroupPeersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchGroupPeersRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchGroupPeersRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: WatchGroupPeersRequest.$_createMessage)
    ..aE<$2.GroupType>(1, _omitFieldNames ? '' : 'groupType',
        enumValues: $2.GroupType.values)
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOS(3, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchGroupPeersRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchGroupPeersRequest copyWith(
          void Function(WatchGroupPeersRequest) updates) =>
      super.copyWith((message) => updates(message as WatchGroupPeersRequest))
          as WatchGroupPeersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchGroupPeersRequest() / WatchGroupPeersRequest.new instead')
  static WatchGroupPeersRequest create() => WatchGroupPeersRequest._();
  static $pb.GeneratedMessage $_createMessage() => WatchGroupPeersRequest._();
  @$core.override
  WatchGroupPeersRequest createEmptyInstance() => WatchGroupPeersRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchGroupPeersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchGroupPeersRequest>(
          WatchGroupPeersRequest.$_createMessage);
  static WatchGroupPeersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.GroupType get groupType => $_getN(0);
  @$pb.TagNumber(1)
  set groupType($2.GroupType value) => $_setField(1, value);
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
  $core.String get appId => $_getSZ(2);
  @$pb.TagNumber(3)
  set appId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppId() => $_clearField(3);
}

class WatchGroupPeersResponse extends $pb.GeneratedMessage {
  factory WatchGroupPeersResponse({
    PeerEvent? event,
  }) {
    final result = WatchGroupPeersResponse._();
    if (event != null) result.event = event;
    return result;
  }

  WatchGroupPeersResponse._();

  factory WatchGroupPeersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchGroupPeersResponse()..mergeFromBuffer(data, registry);
  factory WatchGroupPeersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchGroupPeersResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchGroupPeersResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: WatchGroupPeersResponse.$_createMessage)
    ..aOM<PeerEvent>(1, _omitFieldNames ? '' : 'event',
        subBuilder: PeerEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchGroupPeersResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchGroupPeersResponse copyWith(
          void Function(WatchGroupPeersResponse) updates) =>
      super.copyWith((message) => updates(message as WatchGroupPeersResponse))
          as WatchGroupPeersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WatchGroupPeersResponse() / WatchGroupPeersResponse.new instead')
  static WatchGroupPeersResponse create() => WatchGroupPeersResponse._();
  static $pb.GeneratedMessage $_createMessage() => WatchGroupPeersResponse._();
  @$core.override
  WatchGroupPeersResponse createEmptyInstance() => WatchGroupPeersResponse._();
  @$core.pragma('dart2js:noInline')
  static WatchGroupPeersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WatchGroupPeersResponse>(
          WatchGroupPeersResponse.$_createMessage);
  static WatchGroupPeersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PeerEvent get event => $_getN(0);
  @$pb.TagNumber(1)
  set event(PeerEvent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  PeerEvent ensureEvent() => $_ensure(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
