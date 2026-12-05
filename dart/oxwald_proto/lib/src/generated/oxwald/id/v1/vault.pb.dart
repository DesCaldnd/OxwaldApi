// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/vault.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Metadata for an opaque end-to-end encrypted vault slot.
class VaultBlobMeta extends $pb.GeneratedMessage {
  factory VaultBlobMeta({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? version,
    $core.List<$core.int>? nonce,
    $core.List<$core.int>? kdfSalt,
    $fixnum.Int64? sizeBytes,
    $core.String? sha256,
    $1.Timestamp? updatedAt,
  }) {
    final result = VaultBlobMeta._();
    if (appId != null) result.appId = appId;
    if (slotKey != null) result.slotKey = slotKey;
    if (version != null) result.version = version;
    if (nonce != null) result.nonce = nonce;
    if (kdfSalt != null) result.kdfSalt = kdfSalt;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (sha256 != null) result.sha256 = sha256;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  VaultBlobMeta._();

  factory VaultBlobMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VaultBlobMeta()..mergeFromBuffer(data, registry);
  factory VaultBlobMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VaultBlobMeta()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VaultBlobMeta',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: VaultBlobMeta.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'version')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'kdfSalt', $pb.PbFieldType.OY)
    ..aInt64(6, _omitFieldNames ? '' : 'sizeBytes')
    ..aOS(7, _omitFieldNames ? '' : 'sha256')
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VaultBlobMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VaultBlobMeta copyWith(void Function(VaultBlobMeta) updates) =>
      super.copyWith((message) => updates(message as VaultBlobMeta))
          as VaultBlobMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VaultBlobMeta() / VaultBlobMeta.new instead')
  static VaultBlobMeta create() => VaultBlobMeta._();
  static $pb.GeneratedMessage $_createMessage() => VaultBlobMeta._();
  @$core.override
  VaultBlobMeta createEmptyInstance() => VaultBlobMeta._();
  @$core.pragma('dart2js:noInline')
  static VaultBlobMeta getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VaultBlobMeta>(
          VaultBlobMeta.$_createMessage);
  static VaultBlobMeta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get version => $_getI64(2);
  @$pb.TagNumber(3)
  set version($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get nonce => $_getN(3);
  @$pb.TagNumber(4)
  set nonce($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNonce() => $_has(3);
  @$pb.TagNumber(4)
  void clearNonce() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get kdfSalt => $_getN(4);
  @$pb.TagNumber(5)
  set kdfSalt($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasKdfSalt() => $_has(4);
  @$pb.TagNumber(5)
  void clearKdfSalt() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get sizeBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSizeBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearSizeBytes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sha256 => $_getSZ(6);
  @$pb.TagNumber(7)
  set sha256($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSha256() => $_has(6);
  @$pb.TagNumber(7)
  void clearSha256() => $_clearField(7);

  @$pb.TagNumber(8)
  $1.Timestamp get updatedAt => $_getN(7);
  @$pb.TagNumber(8)
  set updatedAt($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasUpdatedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearUpdatedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureUpdatedAt() => $_ensure(7);
}

/// Chunk of an encrypted vault blob used for streaming upload and download.
class VaultBlobChunk extends $pb.GeneratedMessage {
  factory VaultBlobChunk({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? expectedVersion,
    $fixnum.Int64? version,
    $fixnum.Int64? chunkIndex,
    $core.bool? isFinal,
    $core.List<$core.int>? ciphertext,
    $core.List<$core.int>? nonce,
    $core.List<$core.int>? kdfSalt,
    $fixnum.Int64? sizeBytes,
    $1.Timestamp? updatedAt,
  }) {
    final result = VaultBlobChunk._();
    if (appId != null) result.appId = appId;
    if (slotKey != null) result.slotKey = slotKey;
    if (expectedVersion != null) result.expectedVersion = expectedVersion;
    if (version != null) result.version = version;
    if (chunkIndex != null) result.chunkIndex = chunkIndex;
    if (isFinal != null) result.isFinal = isFinal;
    if (ciphertext != null) result.ciphertext = ciphertext;
    if (nonce != null) result.nonce = nonce;
    if (kdfSalt != null) result.kdfSalt = kdfSalt;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  VaultBlobChunk._();

  factory VaultBlobChunk.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VaultBlobChunk()..mergeFromBuffer(data, registry);
  factory VaultBlobChunk.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      VaultBlobChunk()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VaultBlobChunk',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: VaultBlobChunk.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'expectedVersion')
    ..aInt64(4, _omitFieldNames ? '' : 'version')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'chunkIndex', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(6, _omitFieldNames ? '' : 'isFinal')
    ..a<$core.List<$core.int>>(
        7, _omitFieldNames ? '' : 'ciphertext', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        8, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        9, _omitFieldNames ? '' : 'kdfSalt', $pb.PbFieldType.OY)
    ..aInt64(10, _omitFieldNames ? '' : 'sizeBytes')
    ..aOM<$1.Timestamp>(11, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VaultBlobChunk clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VaultBlobChunk copyWith(void Function(VaultBlobChunk) updates) =>
      super.copyWith((message) => updates(message as VaultBlobChunk))
          as VaultBlobChunk;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use VaultBlobChunk() / VaultBlobChunk.new instead')
  static VaultBlobChunk create() => VaultBlobChunk._();
  static $pb.GeneratedMessage $_createMessage() => VaultBlobChunk._();
  @$core.override
  VaultBlobChunk createEmptyInstance() => VaultBlobChunk._();
  @$core.pragma('dart2js:noInline')
  static VaultBlobChunk getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VaultBlobChunk>(
          VaultBlobChunk.$_createMessage);
  static VaultBlobChunk? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => $_clearField(2);

  /// Optimistic locking version checked on upload (0 when creating a new slot).
  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedVersion($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedVersion() => $_clearField(3);

  /// Current server version returned on download.
  @$pb.TagNumber(4)
  $fixnum.Int64 get version => $_getI64(3);
  @$pb.TagNumber(4)
  set version($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get chunkIndex => $_getI64(4);
  @$pb.TagNumber(5)
  set chunkIndex($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasChunkIndex() => $_has(4);
  @$pb.TagNumber(5)
  void clearChunkIndex() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isFinal => $_getBF(5);
  @$pb.TagNumber(6)
  set isFinal($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsFinal() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsFinal() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get ciphertext => $_getN(6);
  @$pb.TagNumber(7)
  set ciphertext($core.List<$core.int> value) => $_setBytes(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCiphertext() => $_has(6);
  @$pb.TagNumber(7)
  void clearCiphertext() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.List<$core.int> get nonce => $_getN(7);
  @$pb.TagNumber(8)
  set nonce($core.List<$core.int> value) => $_setBytes(7, value);
  @$pb.TagNumber(8)
  $core.bool hasNonce() => $_has(7);
  @$pb.TagNumber(8)
  void clearNonce() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.List<$core.int> get kdfSalt => $_getN(8);
  @$pb.TagNumber(9)
  set kdfSalt($core.List<$core.int> value) => $_setBytes(8, value);
  @$pb.TagNumber(9)
  $core.bool hasKdfSalt() => $_has(8);
  @$pb.TagNumber(9)
  void clearKdfSalt() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get sizeBytes => $_getI64(9);
  @$pb.TagNumber(10)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSizeBytes() => $_has(9);
  @$pb.TagNumber(10)
  void clearSizeBytes() => $_clearField(10);

  @$pb.TagNumber(11)
  $1.Timestamp get updatedAt => $_getN(10);
  @$pb.TagNumber(11)
  set updatedAt($1.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdatedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdatedAt() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.Timestamp ensureUpdatedAt() => $_ensure(10);
}

class GetVaultMetaRequest extends $pb.GeneratedMessage {
  factory GetVaultMetaRequest({
    $core.String? appId,
    $core.String? slotKey,
  }) {
    final result = GetVaultMetaRequest._();
    if (appId != null) result.appId = appId;
    if (slotKey != null) result.slotKey = slotKey;
    return result;
  }

  GetVaultMetaRequest._();

  factory GetVaultMetaRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetVaultMetaRequest()..mergeFromBuffer(data, registry);
  factory GetVaultMetaRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetVaultMetaRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetVaultMetaRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GetVaultMetaRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVaultMetaRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVaultMetaRequest copyWith(void Function(GetVaultMetaRequest) updates) =>
      super.copyWith((message) => updates(message as GetVaultMetaRequest))
          as GetVaultMetaRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use GetVaultMetaRequest() / GetVaultMetaRequest.new instead')
  static GetVaultMetaRequest create() => GetVaultMetaRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetVaultMetaRequest._();
  @$core.override
  GetVaultMetaRequest createEmptyInstance() => GetVaultMetaRequest._();
  @$core.pragma('dart2js:noInline')
  static GetVaultMetaRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetVaultMetaRequest>(
          GetVaultMetaRequest.$_createMessage);
  static GetVaultMetaRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  /// Leave empty to list metadata for all slots belonging to app_id.
  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => $_clearField(2);
}

class GetVaultMetaResponse extends $pb.GeneratedMessage {
  factory GetVaultMetaResponse({
    $core.Iterable<VaultBlobMeta>? blobs,
  }) {
    final result = GetVaultMetaResponse._();
    if (blobs != null) result.blobs.addAll(blobs);
    return result;
  }

  GetVaultMetaResponse._();

  factory GetVaultMetaResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetVaultMetaResponse()..mergeFromBuffer(data, registry);
  factory GetVaultMetaResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetVaultMetaResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetVaultMetaResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GetVaultMetaResponse.$_createMessage)
    ..pPM<VaultBlobMeta>(1, _omitFieldNames ? '' : 'blobs',
        subBuilder: VaultBlobMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVaultMetaResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVaultMetaResponse copyWith(void Function(GetVaultMetaResponse) updates) =>
      super.copyWith((message) => updates(message as GetVaultMetaResponse))
          as GetVaultMetaResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetVaultMetaResponse() / GetVaultMetaResponse.new instead')
  static GetVaultMetaResponse create() => GetVaultMetaResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetVaultMetaResponse._();
  @$core.override
  GetVaultMetaResponse createEmptyInstance() => GetVaultMetaResponse._();
  @$core.pragma('dart2js:noInline')
  static GetVaultMetaResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetVaultMetaResponse>(
          GetVaultMetaResponse.$_createMessage);
  static GetVaultMetaResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<VaultBlobMeta> get blobs => $_getList(0);
}

class UploadBlobRequest extends $pb.GeneratedMessage {
  factory UploadBlobRequest({
    VaultBlobChunk? chunk,
  }) {
    final result = UploadBlobRequest._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  UploadBlobRequest._();

  factory UploadBlobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadBlobRequest()..mergeFromBuffer(data, registry);
  factory UploadBlobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadBlobRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UploadBlobRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: UploadBlobRequest.$_createMessage)
    ..aOM<VaultBlobChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: VaultBlobChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadBlobRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadBlobRequest copyWith(void Function(UploadBlobRequest) updates) =>
      super.copyWith((message) => updates(message as UploadBlobRequest))
          as UploadBlobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UploadBlobRequest() / UploadBlobRequest.new instead')
  static UploadBlobRequest create() => UploadBlobRequest._();
  static $pb.GeneratedMessage $_createMessage() => UploadBlobRequest._();
  @$core.override
  UploadBlobRequest createEmptyInstance() => UploadBlobRequest._();
  @$core.pragma('dart2js:noInline')
  static UploadBlobRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UploadBlobRequest>(
          UploadBlobRequest.$_createMessage);
  static UploadBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  VaultBlobChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk(VaultBlobChunk value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => $_clearField(1);
  @$pb.TagNumber(1)
  VaultBlobChunk ensureChunk() => $_ensure(0);
}

class UploadBlobResponse extends $pb.GeneratedMessage {
  factory UploadBlobResponse({
    VaultBlobMeta? meta,
  }) {
    final result = UploadBlobResponse._();
    if (meta != null) result.meta = meta;
    return result;
  }

  UploadBlobResponse._();

  factory UploadBlobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadBlobResponse()..mergeFromBuffer(data, registry);
  factory UploadBlobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UploadBlobResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UploadBlobResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: UploadBlobResponse.$_createMessage)
    ..aOM<VaultBlobMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: VaultBlobMeta.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadBlobResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadBlobResponse copyWith(void Function(UploadBlobResponse) updates) =>
      super.copyWith((message) => updates(message as UploadBlobResponse))
          as UploadBlobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UploadBlobResponse() / UploadBlobResponse.new instead')
  static UploadBlobResponse create() => UploadBlobResponse._();
  static $pb.GeneratedMessage $_createMessage() => UploadBlobResponse._();
  @$core.override
  UploadBlobResponse createEmptyInstance() => UploadBlobResponse._();
  @$core.pragma('dart2js:noInline')
  static UploadBlobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UploadBlobResponse>(
          UploadBlobResponse.$_createMessage);
  static UploadBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  VaultBlobMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(VaultBlobMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  VaultBlobMeta ensureMeta() => $_ensure(0);
}

class DownloadBlobRequest extends $pb.GeneratedMessage {
  factory DownloadBlobRequest({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? ifVersionNe,
  }) {
    final result = DownloadBlobRequest._();
    if (appId != null) result.appId = appId;
    if (slotKey != null) result.slotKey = slotKey;
    if (ifVersionNe != null) result.ifVersionNe = ifVersionNe;
    return result;
  }

  DownloadBlobRequest._();

  factory DownloadBlobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DownloadBlobRequest()..mergeFromBuffer(data, registry);
  factory DownloadBlobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DownloadBlobRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DownloadBlobRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: DownloadBlobRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'ifVersionNe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DownloadBlobRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DownloadBlobRequest copyWith(void Function(DownloadBlobRequest) updates) =>
      super.copyWith((message) => updates(message as DownloadBlobRequest))
          as DownloadBlobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use DownloadBlobRequest() / DownloadBlobRequest.new instead')
  static DownloadBlobRequest create() => DownloadBlobRequest._();
  static $pb.GeneratedMessage $_createMessage() => DownloadBlobRequest._();
  @$core.override
  DownloadBlobRequest createEmptyInstance() => DownloadBlobRequest._();
  @$core.pragma('dart2js:noInline')
  static DownloadBlobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DownloadBlobRequest>(
          DownloadBlobRequest.$_createMessage);
  static DownloadBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => $_clearField(2);

  /// Optional version to skip download if unchanged.
  @$pb.TagNumber(3)
  $fixnum.Int64 get ifVersionNe => $_getI64(2);
  @$pb.TagNumber(3)
  set ifVersionNe($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIfVersionNe() => $_has(2);
  @$pb.TagNumber(3)
  void clearIfVersionNe() => $_clearField(3);
}

class DownloadBlobResponse extends $pb.GeneratedMessage {
  factory DownloadBlobResponse({
    VaultBlobChunk? chunk,
  }) {
    final result = DownloadBlobResponse._();
    if (chunk != null) result.chunk = chunk;
    return result;
  }

  DownloadBlobResponse._();

  factory DownloadBlobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DownloadBlobResponse()..mergeFromBuffer(data, registry);
  factory DownloadBlobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DownloadBlobResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DownloadBlobResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: DownloadBlobResponse.$_createMessage)
    ..aOM<VaultBlobChunk>(1, _omitFieldNames ? '' : 'chunk',
        subBuilder: VaultBlobChunk.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DownloadBlobResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DownloadBlobResponse copyWith(void Function(DownloadBlobResponse) updates) =>
      super.copyWith((message) => updates(message as DownloadBlobResponse))
          as DownloadBlobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DownloadBlobResponse() / DownloadBlobResponse.new instead')
  static DownloadBlobResponse create() => DownloadBlobResponse._();
  static $pb.GeneratedMessage $_createMessage() => DownloadBlobResponse._();
  @$core.override
  DownloadBlobResponse createEmptyInstance() => DownloadBlobResponse._();
  @$core.pragma('dart2js:noInline')
  static DownloadBlobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DownloadBlobResponse>(
          DownloadBlobResponse.$_createMessage);
  static DownloadBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  VaultBlobChunk get chunk => $_getN(0);
  @$pb.TagNumber(1)
  set chunk(VaultBlobChunk value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChunk() => $_has(0);
  @$pb.TagNumber(1)
  void clearChunk() => $_clearField(1);
  @$pb.TagNumber(1)
  VaultBlobChunk ensureChunk() => $_ensure(0);
}

class DeleteBlobRequest extends $pb.GeneratedMessage {
  factory DeleteBlobRequest({
    $core.String? appId,
    $core.String? slotKey,
    $fixnum.Int64? expectedVersion,
  }) {
    final result = DeleteBlobRequest._();
    if (appId != null) result.appId = appId;
    if (slotKey != null) result.slotKey = slotKey;
    if (expectedVersion != null) result.expectedVersion = expectedVersion;
    return result;
  }

  DeleteBlobRequest._();

  factory DeleteBlobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBlobRequest()..mergeFromBuffer(data, registry);
  factory DeleteBlobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBlobRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteBlobRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: DeleteBlobRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'slotKey')
    ..aInt64(3, _omitFieldNames ? '' : 'expectedVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBlobRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBlobRequest copyWith(void Function(DeleteBlobRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteBlobRequest))
          as DeleteBlobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteBlobRequest() / DeleteBlobRequest.new instead')
  static DeleteBlobRequest create() => DeleteBlobRequest._();
  static $pb.GeneratedMessage $_createMessage() => DeleteBlobRequest._();
  @$core.override
  DeleteBlobRequest createEmptyInstance() => DeleteBlobRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteBlobRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteBlobRequest>(
          DeleteBlobRequest.$_createMessage);
  static DeleteBlobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slotKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set slotKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expectedVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set expectedVersion($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedVersion() => $_clearField(3);
}

class DeleteBlobResponse extends $pb.GeneratedMessage {
  factory DeleteBlobResponse({
    $core.bool? deleted,
  }) {
    final result = DeleteBlobResponse._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  DeleteBlobResponse._();

  factory DeleteBlobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBlobResponse()..mergeFromBuffer(data, registry);
  factory DeleteBlobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteBlobResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteBlobResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: DeleteBlobResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBlobResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteBlobResponse copyWith(void Function(DeleteBlobResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteBlobResponse))
          as DeleteBlobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteBlobResponse() / DeleteBlobResponse.new instead')
  static DeleteBlobResponse create() => DeleteBlobResponse._();
  static $pb.GeneratedMessage $_createMessage() => DeleteBlobResponse._();
  @$core.override
  DeleteBlobResponse createEmptyInstance() => DeleteBlobResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteBlobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteBlobResponse>(
          DeleteBlobResponse.$_createMessage);
  static DeleteBlobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
