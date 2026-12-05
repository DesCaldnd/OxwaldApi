// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/auth.proto.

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

import 'auth.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'auth.pbenum.dart';

/// Status payload emitted during QR login polling.
class QrLoginStatus extends $pb.GeneratedMessage {
  factory QrLoginStatus({
    $core.String? challengeId,
    QrLoginState? state,
    $core.String? authorizationCode,
    $core.String? redirectUri,
    $1.Timestamp? updatedAt,
  }) {
    final result = QrLoginStatus._();
    if (challengeId != null) result.challengeId = challengeId;
    if (state != null) result.state = state;
    if (authorizationCode != null) result.authorizationCode = authorizationCode;
    if (redirectUri != null) result.redirectUri = redirectUri;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  QrLoginStatus._();

  factory QrLoginStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QrLoginStatus()..mergeFromBuffer(data, registry);
  factory QrLoginStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QrLoginStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QrLoginStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: QrLoginStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aE<QrLoginState>(2, _omitFieldNames ? '' : 'state',
        enumValues: QrLoginState.values)
    ..aOS(3, _omitFieldNames ? '' : 'authorizationCode')
    ..aOS(4, _omitFieldNames ? '' : 'redirectUri')
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QrLoginStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QrLoginStatus copyWith(void Function(QrLoginStatus) updates) =>
      super.copyWith((message) => updates(message as QrLoginStatus))
          as QrLoginStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QrLoginStatus() / QrLoginStatus.new instead')
  static QrLoginStatus create() => QrLoginStatus._();
  static $pb.GeneratedMessage $_createMessage() => QrLoginStatus._();
  @$core.override
  QrLoginStatus createEmptyInstance() => QrLoginStatus._();
  @$core.pragma('dart2js:noInline')
  static QrLoginStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QrLoginStatus>(
          QrLoginStatus.$_createMessage);
  static QrLoginStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  QrLoginState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(QrLoginState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  /// Populated when state is QR_LOGIN_STATE_APPROVED.
  @$pb.TagNumber(3)
  $core.String get authorizationCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set authorizationCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAuthorizationCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearAuthorizationCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get redirectUri => $_getSZ(3);
  @$pb.TagNumber(4)
  set redirectUri($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRedirectUri() => $_has(3);
  @$pb.TagNumber(4)
  void clearRedirectUri() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.Timestamp get updatedAt => $_getN(4);
  @$pb.TagNumber(5)
  set updatedAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdatedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureUpdatedAt() => $_ensure(4);
}

/// Server-signed Ed25519 certificate enabling offline authentication on a bound device.
class OfflinePassport extends $pb.GeneratedMessage {
  factory OfflinePassport({
    $core.String? passportId,
    $core.String? userId,
    $core.String? deviceId,
    $core.String? email,
    $core.String? displayName,
    $core.String? familyId,
    $core.Iterable<$core.String>? teamIds,
    AppTier? appTier,
    $core.Iterable<$core.String>? scopes,
    $1.Timestamp? issuedAt,
    $1.Timestamp? expiresAt,
    $core.List<$core.int>? payload,
    $core.List<$core.int>? serverSignatureEd25519,
    $core.String? signingKeyId,
  }) {
    final result = OfflinePassport._();
    if (passportId != null) result.passportId = passportId;
    if (userId != null) result.userId = userId;
    if (deviceId != null) result.deviceId = deviceId;
    if (email != null) result.email = email;
    if (displayName != null) result.displayName = displayName;
    if (familyId != null) result.familyId = familyId;
    if (teamIds != null) result.teamIds.addAll(teamIds);
    if (appTier != null) result.appTier = appTier;
    if (scopes != null) result.scopes.addAll(scopes);
    if (issuedAt != null) result.issuedAt = issuedAt;
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (payload != null) result.payload = payload;
    if (serverSignatureEd25519 != null)
      result.serverSignatureEd25519 = serverSignatureEd25519;
    if (signingKeyId != null) result.signingKeyId = signingKeyId;
    return result;
  }

  OfflinePassport._();

  factory OfflinePassport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OfflinePassport()..mergeFromBuffer(data, registry);
  factory OfflinePassport.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OfflinePassport()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OfflinePassport',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: OfflinePassport.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'passportId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceId')
    ..aOS(4, _omitFieldNames ? '' : 'email')
    ..aOS(5, _omitFieldNames ? '' : 'displayName')
    ..aOS(6, _omitFieldNames ? '' : 'familyId')
    ..pPS(7, _omitFieldNames ? '' : 'teamIds')
    ..aE<AppTier>(8, _omitFieldNames ? '' : 'appTier',
        enumValues: AppTier.values)
    ..pPS(9, _omitFieldNames ? '' : 'scopes')
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'issuedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(11, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..a<$core.List<$core.int>>(
        12, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        13, _omitFieldNames ? '' : 'serverSignatureEd25519', $pb.PbFieldType.OY)
    ..aOS(14, _omitFieldNames ? '' : 'signingKeyId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OfflinePassport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OfflinePassport copyWith(void Function(OfflinePassport) updates) =>
      super.copyWith((message) => updates(message as OfflinePassport))
          as OfflinePassport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OfflinePassport() / OfflinePassport.new instead')
  static OfflinePassport create() => OfflinePassport._();
  static $pb.GeneratedMessage $_createMessage() => OfflinePassport._();
  @$core.override
  OfflinePassport createEmptyInstance() => OfflinePassport._();
  @$core.pragma('dart2js:noInline')
  static OfflinePassport getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OfflinePassport>(
          OfflinePassport.$_createMessage);
  static OfflinePassport? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get passportId => $_getSZ(0);
  @$pb.TagNumber(1)
  set passportId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPassportId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassportId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get deviceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set deviceId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDeviceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeviceId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get email => $_getSZ(3);
  @$pb.TagNumber(4)
  set email($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmail() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmail() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get displayName => $_getSZ(4);
  @$pb.TagNumber(5)
  set displayName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDisplayName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDisplayName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get familyId => $_getSZ(5);
  @$pb.TagNumber(6)
  set familyId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFamilyId() => $_has(5);
  @$pb.TagNumber(6)
  void clearFamilyId() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get teamIds => $_getList(6);

  @$pb.TagNumber(8)
  AppTier get appTier => $_getN(7);
  @$pb.TagNumber(8)
  set appTier(AppTier value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAppTier() => $_has(7);
  @$pb.TagNumber(8)
  void clearAppTier() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<$core.String> get scopes => $_getList(8);

  @$pb.TagNumber(10)
  $1.Timestamp get issuedAt => $_getN(9);
  @$pb.TagNumber(10)
  set issuedAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasIssuedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearIssuedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureIssuedAt() => $_ensure(9);

  @$pb.TagNumber(11)
  $1.Timestamp get expiresAt => $_getN(10);
  @$pb.TagNumber(11)
  set expiresAt($1.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasExpiresAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearExpiresAt() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.Timestamp ensureExpiresAt() => $_ensure(10);

  /// Canonical serialized bytes signed by the identity server.
  @$pb.TagNumber(12)
  $core.List<$core.int> get payload => $_getN(11);
  @$pb.TagNumber(12)
  set payload($core.List<$core.int> value) => $_setBytes(11, value);
  @$pb.TagNumber(12)
  $core.bool hasPayload() => $_has(11);
  @$pb.TagNumber(12)
  void clearPayload() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.List<$core.int> get serverSignatureEd25519 => $_getN(12);
  @$pb.TagNumber(13)
  set serverSignatureEd25519($core.List<$core.int> value) =>
      $_setBytes(12, value);
  @$pb.TagNumber(13)
  $core.bool hasServerSignatureEd25519() => $_has(12);
  @$pb.TagNumber(13)
  void clearServerSignatureEd25519() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get signingKeyId => $_getSZ(13);
  @$pb.TagNumber(14)
  set signingKeyId($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSigningKeyId() => $_has(13);
  @$pb.TagNumber(14)
  void clearSigningKeyId() => $_clearField(14);
}

/// Real-time revocation notification for devices, sessions, or group memberships.
class RevocationEvent extends $pb.GeneratedMessage {
  factory RevocationEvent({
    $core.String? eventId,
    RevocationKind? kind,
    $core.String? userId,
    $core.String? deviceId,
    $core.String? sessionId,
    $core.String? groupId,
    $core.String? reason,
    $1.Timestamp? revokedAt,
  }) {
    final result = RevocationEvent._();
    if (eventId != null) result.eventId = eventId;
    if (kind != null) result.kind = kind;
    if (userId != null) result.userId = userId;
    if (deviceId != null) result.deviceId = deviceId;
    if (sessionId != null) result.sessionId = sessionId;
    if (groupId != null) result.groupId = groupId;
    if (reason != null) result.reason = reason;
    if (revokedAt != null) result.revokedAt = revokedAt;
    return result;
  }

  RevocationEvent._();

  factory RevocationEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevocationEvent()..mergeFromBuffer(data, registry);
  factory RevocationEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevocationEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevocationEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: RevocationEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..aE<RevocationKind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: RevocationKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'userId')
    ..aOS(4, _omitFieldNames ? '' : 'deviceId')
    ..aOS(5, _omitFieldNames ? '' : 'sessionId')
    ..aOS(6, _omitFieldNames ? '' : 'groupId')
    ..aOS(7, _omitFieldNames ? '' : 'reason')
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'revokedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevocationEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevocationEvent copyWith(void Function(RevocationEvent) updates) =>
      super.copyWith((message) => updates(message as RevocationEvent))
          as RevocationEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RevocationEvent() / RevocationEvent.new instead')
  static RevocationEvent create() => RevocationEvent._();
  static $pb.GeneratedMessage $_createMessage() => RevocationEvent._();
  @$core.override
  RevocationEvent createEmptyInstance() => RevocationEvent._();
  @$core.pragma('dart2js:noInline')
  static RevocationEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RevocationEvent>(
          RevocationEvent.$_createMessage);
  static RevocationEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => $_clearField(1);

  @$pb.TagNumber(2)
  RevocationKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(RevocationKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get userId => $_getSZ(2);
  @$pb.TagNumber(3)
  set userId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get deviceId => $_getSZ(3);
  @$pb.TagNumber(4)
  set deviceId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeviceId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeviceId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get sessionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set sessionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSessionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearSessionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get groupId => $_getSZ(5);
  @$pb.TagNumber(6)
  set groupId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGroupId() => $_has(5);
  @$pb.TagNumber(6)
  void clearGroupId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reason => $_getSZ(6);
  @$pb.TagNumber(7)
  set reason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $1.Timestamp get revokedAt => $_getN(7);
  @$pb.TagNumber(8)
  set revokedAt($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasRevokedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearRevokedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureRevokedAt() => $_ensure(7);
}

class StartQrLoginRequest extends $pb.GeneratedMessage {
  factory StartQrLoginRequest({
    $core.String? clientId,
    $core.String? codeChallenge,
    $core.String? codeChallengeMethod,
    $core.Iterable<$core.String>? scopes,
    $core.String? deviceName,
  }) {
    final result = StartQrLoginRequest._();
    if (clientId != null) result.clientId = clientId;
    if (codeChallenge != null) result.codeChallenge = codeChallenge;
    if (codeChallengeMethod != null)
      result.codeChallengeMethod = codeChallengeMethod;
    if (scopes != null) result.scopes.addAll(scopes);
    if (deviceName != null) result.deviceName = deviceName;
    return result;
  }

  StartQrLoginRequest._();

  factory StartQrLoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartQrLoginRequest()..mergeFromBuffer(data, registry);
  factory StartQrLoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartQrLoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartQrLoginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: StartQrLoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'clientId')
    ..aOS(2, _omitFieldNames ? '' : 'codeChallenge')
    ..aOS(3, _omitFieldNames ? '' : 'codeChallengeMethod')
    ..pPS(4, _omitFieldNames ? '' : 'scopes')
    ..aOS(5, _omitFieldNames ? '' : 'deviceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartQrLoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartQrLoginRequest copyWith(void Function(StartQrLoginRequest) updates) =>
      super.copyWith((message) => updates(message as StartQrLoginRequest))
          as StartQrLoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use StartQrLoginRequest() / StartQrLoginRequest.new instead')
  static StartQrLoginRequest create() => StartQrLoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => StartQrLoginRequest._();
  @$core.override
  StartQrLoginRequest createEmptyInstance() => StartQrLoginRequest._();
  @$core.pragma('dart2js:noInline')
  static StartQrLoginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartQrLoginRequest>(
          StartQrLoginRequest.$_createMessage);
  static StartQrLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get codeChallenge => $_getSZ(1);
  @$pb.TagNumber(2)
  set codeChallenge($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCodeChallenge() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodeChallenge() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get codeChallengeMethod => $_getSZ(2);
  @$pb.TagNumber(3)
  set codeChallengeMethod($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCodeChallengeMethod() => $_has(2);
  @$pb.TagNumber(3)
  void clearCodeChallengeMethod() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get scopes => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get deviceName => $_getSZ(4);
  @$pb.TagNumber(5)
  set deviceName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeviceName() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeviceName() => $_clearField(5);
}

class StartQrLoginResponse extends $pb.GeneratedMessage {
  factory StartQrLoginResponse({
    $core.String? challengeId,
    $core.String? qrPayload,
    $core.Iterable<$core.int>? numberMatchingChoices,
    $core.int? expectedNumber,
    $1.Timestamp? expiresAt,
  }) {
    final result = StartQrLoginResponse._();
    if (challengeId != null) result.challengeId = challengeId;
    if (qrPayload != null) result.qrPayload = qrPayload;
    if (numberMatchingChoices != null)
      result.numberMatchingChoices.addAll(numberMatchingChoices);
    if (expectedNumber != null) result.expectedNumber = expectedNumber;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  StartQrLoginResponse._();

  factory StartQrLoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartQrLoginResponse()..mergeFromBuffer(data, registry);
  factory StartQrLoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StartQrLoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StartQrLoginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: StartQrLoginResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aOS(2, _omitFieldNames ? '' : 'qrPayload')
    ..p<$core.int>(
        3, _omitFieldNames ? '' : 'numberMatchingChoices', $pb.PbFieldType.KU3)
    ..aI(4, _omitFieldNames ? '' : 'expectedNumber',
        fieldType: $pb.PbFieldType.OU3)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartQrLoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StartQrLoginResponse copyWith(void Function(StartQrLoginResponse) updates) =>
      super.copyWith((message) => updates(message as StartQrLoginResponse))
          as StartQrLoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StartQrLoginResponse() / StartQrLoginResponse.new instead')
  static StartQrLoginResponse create() => StartQrLoginResponse._();
  static $pb.GeneratedMessage $_createMessage() => StartQrLoginResponse._();
  @$core.override
  StartQrLoginResponse createEmptyInstance() => StartQrLoginResponse._();
  @$core.pragma('dart2js:noInline')
  static StartQrLoginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StartQrLoginResponse>(
          StartQrLoginResponse.$_createMessage);
  static StartQrLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get qrPayload => $_getSZ(1);
  @$pb.TagNumber(2)
  set qrPayload($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQrPayload() => $_has(1);
  @$pb.TagNumber(2)
  void clearQrPayload() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.int> get numberMatchingChoices => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get expectedNumber => $_getIZ(3);
  @$pb.TagNumber(4)
  set expectedNumber($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpectedNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpectedNumber() => $_clearField(4);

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

class PollQrLoginRequest extends $pb.GeneratedMessage {
  factory PollQrLoginRequest({
    $core.String? challengeId,
  }) {
    final result = PollQrLoginRequest._();
    if (challengeId != null) result.challengeId = challengeId;
    return result;
  }

  PollQrLoginRequest._();

  factory PollQrLoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PollQrLoginRequest()..mergeFromBuffer(data, registry);
  factory PollQrLoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PollQrLoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PollQrLoginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PollQrLoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PollQrLoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PollQrLoginRequest copyWith(void Function(PollQrLoginRequest) updates) =>
      super.copyWith((message) => updates(message as PollQrLoginRequest))
          as PollQrLoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PollQrLoginRequest() / PollQrLoginRequest.new instead')
  static PollQrLoginRequest create() => PollQrLoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => PollQrLoginRequest._();
  @$core.override
  PollQrLoginRequest createEmptyInstance() => PollQrLoginRequest._();
  @$core.pragma('dart2js:noInline')
  static PollQrLoginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PollQrLoginRequest>(
          PollQrLoginRequest.$_createMessage);
  static PollQrLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);
}

class PollQrLoginResponse extends $pb.GeneratedMessage {
  factory PollQrLoginResponse({
    QrLoginStatus? status,
  }) {
    final result = PollQrLoginResponse._();
    if (status != null) result.status = status;
    return result;
  }

  PollQrLoginResponse._();

  factory PollQrLoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PollQrLoginResponse()..mergeFromBuffer(data, registry);
  factory PollQrLoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PollQrLoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PollQrLoginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PollQrLoginResponse.$_createMessage)
    ..aOM<QrLoginStatus>(1, _omitFieldNames ? '' : 'status',
        subBuilder: QrLoginStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PollQrLoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PollQrLoginResponse copyWith(void Function(PollQrLoginResponse) updates) =>
      super.copyWith((message) => updates(message as PollQrLoginResponse))
          as PollQrLoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PollQrLoginResponse() / PollQrLoginResponse.new instead')
  static PollQrLoginResponse create() => PollQrLoginResponse._();
  static $pb.GeneratedMessage $_createMessage() => PollQrLoginResponse._();
  @$core.override
  PollQrLoginResponse createEmptyInstance() => PollQrLoginResponse._();
  @$core.pragma('dart2js:noInline')
  static PollQrLoginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PollQrLoginResponse>(
          PollQrLoginResponse.$_createMessage);
  static PollQrLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  QrLoginStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(QrLoginStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);
  @$pb.TagNumber(1)
  QrLoginStatus ensureStatus() => $_ensure(0);
}

class ApproveQrLoginRequest extends $pb.GeneratedMessage {
  factory ApproveQrLoginRequest({
    $core.String? challengeId,
    $core.int? selectedNumber,
    $core.String? approverDeviceId,
    $core.List<$core.int>? deviceSignatureEd25519,
    $core.bool? approve,
  }) {
    final result = ApproveQrLoginRequest._();
    if (challengeId != null) result.challengeId = challengeId;
    if (selectedNumber != null) result.selectedNumber = selectedNumber;
    if (approverDeviceId != null) result.approverDeviceId = approverDeviceId;
    if (deviceSignatureEd25519 != null)
      result.deviceSignatureEd25519 = deviceSignatureEd25519;
    if (approve != null) result.approve = approve;
    return result;
  }

  ApproveQrLoginRequest._();

  factory ApproveQrLoginRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApproveQrLoginRequest()..mergeFromBuffer(data, registry);
  factory ApproveQrLoginRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApproveQrLoginRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApproveQrLoginRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ApproveQrLoginRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'challengeId')
    ..aI(2, _omitFieldNames ? '' : 'selectedNumber',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'approverDeviceId')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'deviceSignatureEd25519', $pb.PbFieldType.OY)
    ..aOB(5, _omitFieldNames ? '' : 'approve')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApproveQrLoginRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApproveQrLoginRequest copyWith(
          void Function(ApproveQrLoginRequest) updates) =>
      super.copyWith((message) => updates(message as ApproveQrLoginRequest))
          as ApproveQrLoginRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApproveQrLoginRequest() / ApproveQrLoginRequest.new instead')
  static ApproveQrLoginRequest create() => ApproveQrLoginRequest._();
  static $pb.GeneratedMessage $_createMessage() => ApproveQrLoginRequest._();
  @$core.override
  ApproveQrLoginRequest createEmptyInstance() => ApproveQrLoginRequest._();
  @$core.pragma('dart2js:noInline')
  static ApproveQrLoginRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApproveQrLoginRequest>(
          ApproveQrLoginRequest.$_createMessage);
  static ApproveQrLoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get challengeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set challengeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChallengeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChallengeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get selectedNumber => $_getIZ(1);
  @$pb.TagNumber(2)
  set selectedNumber($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSelectedNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearSelectedNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get approverDeviceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set approverDeviceId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApproverDeviceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearApproverDeviceId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get deviceSignatureEd25519 => $_getN(3);
  @$pb.TagNumber(4)
  set deviceSignatureEd25519($core.List<$core.int> value) =>
      $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeviceSignatureEd25519() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeviceSignatureEd25519() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get approve => $_getBF(4);
  @$pb.TagNumber(5)
  set approve($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasApprove() => $_has(4);
  @$pb.TagNumber(5)
  void clearApprove() => $_clearField(5);
}

class ApproveQrLoginResponse extends $pb.GeneratedMessage {
  factory ApproveQrLoginResponse({
    $core.bool? approved,
  }) {
    final result = ApproveQrLoginResponse._();
    if (approved != null) result.approved = approved;
    return result;
  }

  ApproveQrLoginResponse._();

  factory ApproveQrLoginResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApproveQrLoginResponse()..mergeFromBuffer(data, registry);
  factory ApproveQrLoginResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApproveQrLoginResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApproveQrLoginResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ApproveQrLoginResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'approved')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApproveQrLoginResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApproveQrLoginResponse copyWith(
          void Function(ApproveQrLoginResponse) updates) =>
      super.copyWith((message) => updates(message as ApproveQrLoginResponse))
          as ApproveQrLoginResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ApproveQrLoginResponse() / ApproveQrLoginResponse.new instead')
  static ApproveQrLoginResponse create() => ApproveQrLoginResponse._();
  static $pb.GeneratedMessage $_createMessage() => ApproveQrLoginResponse._();
  @$core.override
  ApproveQrLoginResponse createEmptyInstance() => ApproveQrLoginResponse._();
  @$core.pragma('dart2js:noInline')
  static ApproveQrLoginResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApproveQrLoginResponse>(
          ApproveQrLoginResponse.$_createMessage);
  static ApproveQrLoginResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get approved => $_getBF(0);
  @$pb.TagNumber(1)
  set approved($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApproved() => $_has(0);
  @$pb.TagNumber(1)
  void clearApproved() => $_clearField(1);
}

class IssueOfflinePassportRequest extends $pb.GeneratedMessage {
  factory IssueOfflinePassportRequest({
    $core.String? deviceId,
    $core.String? appId,
  }) {
    final result = IssueOfflinePassportRequest._();
    if (deviceId != null) result.deviceId = deviceId;
    if (appId != null) result.appId = appId;
    return result;
  }

  IssueOfflinePassportRequest._();

  factory IssueOfflinePassportRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueOfflinePassportRequest()..mergeFromBuffer(data, registry);
  factory IssueOfflinePassportRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueOfflinePassportRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IssueOfflinePassportRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: IssueOfflinePassportRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueOfflinePassportRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueOfflinePassportRequest copyWith(
          void Function(IssueOfflinePassportRequest) updates) =>
      super.copyWith(
              (message) => updates(message as IssueOfflinePassportRequest))
          as IssueOfflinePassportRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use IssueOfflinePassportRequest() / IssueOfflinePassportRequest.new instead')
  static IssueOfflinePassportRequest create() =>
      IssueOfflinePassportRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      IssueOfflinePassportRequest._();
  @$core.override
  IssueOfflinePassportRequest createEmptyInstance() =>
      IssueOfflinePassportRequest._();
  @$core.pragma('dart2js:noInline')
  static IssueOfflinePassportRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IssueOfflinePassportRequest>(
          IssueOfflinePassportRequest.$_createMessage);
  static IssueOfflinePassportRequest? _defaultInstance;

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
}

class IssueOfflinePassportResponse extends $pb.GeneratedMessage {
  factory IssueOfflinePassportResponse({
    OfflinePassport? passport,
  }) {
    final result = IssueOfflinePassportResponse._();
    if (passport != null) result.passport = passport;
    return result;
  }

  IssueOfflinePassportResponse._();

  factory IssueOfflinePassportResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueOfflinePassportResponse()..mergeFromBuffer(data, registry);
  factory IssueOfflinePassportResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IssueOfflinePassportResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IssueOfflinePassportResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: IssueOfflinePassportResponse.$_createMessage)
    ..aOM<OfflinePassport>(1, _omitFieldNames ? '' : 'passport',
        subBuilder: OfflinePassport.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueOfflinePassportResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IssueOfflinePassportResponse copyWith(
          void Function(IssueOfflinePassportResponse) updates) =>
      super.copyWith(
              (message) => updates(message as IssueOfflinePassportResponse))
          as IssueOfflinePassportResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use IssueOfflinePassportResponse() / IssueOfflinePassportResponse.new instead')
  static IssueOfflinePassportResponse create() =>
      IssueOfflinePassportResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      IssueOfflinePassportResponse._();
  @$core.override
  IssueOfflinePassportResponse createEmptyInstance() =>
      IssueOfflinePassportResponse._();
  @$core.pragma('dart2js:noInline')
  static IssueOfflinePassportResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IssueOfflinePassportResponse>(
          IssueOfflinePassportResponse.$_createMessage);
  static IssueOfflinePassportResponse? _defaultInstance;

  @$pb.TagNumber(1)
  OfflinePassport get passport => $_getN(0);
  @$pb.TagNumber(1)
  set passport(OfflinePassport value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPassport() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassport() => $_clearField(1);
  @$pb.TagNumber(1)
  OfflinePassport ensurePassport() => $_ensure(0);
}

class SubscribeRevocationsRequest extends $pb.GeneratedMessage {
  factory SubscribeRevocationsRequest({
    $core.String? appId,
    $1.Timestamp? since,
  }) {
    final result = SubscribeRevocationsRequest._();
    if (appId != null) result.appId = appId;
    if (since != null) result.since = since;
    return result;
  }

  SubscribeRevocationsRequest._();

  factory SubscribeRevocationsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeRevocationsRequest()..mergeFromBuffer(data, registry);
  factory SubscribeRevocationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeRevocationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscribeRevocationsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: SubscribeRevocationsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOM<$1.Timestamp>(2, _omitFieldNames ? '' : 'since',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeRevocationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeRevocationsRequest copyWith(
          void Function(SubscribeRevocationsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SubscribeRevocationsRequest))
          as SubscribeRevocationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscribeRevocationsRequest() / SubscribeRevocationsRequest.new instead')
  static SubscribeRevocationsRequest create() =>
      SubscribeRevocationsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscribeRevocationsRequest._();
  @$core.override
  SubscribeRevocationsRequest createEmptyInstance() =>
      SubscribeRevocationsRequest._();
  @$core.pragma('dart2js:noInline')
  static SubscribeRevocationsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeRevocationsRequest>(
          SubscribeRevocationsRequest.$_createMessage);
  static SubscribeRevocationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.Timestamp get since => $_getN(1);
  @$pb.TagNumber(2)
  set since($1.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSince() => $_has(1);
  @$pb.TagNumber(2)
  void clearSince() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Timestamp ensureSince() => $_ensure(1);
}

class SubscribeRevocationsResponse extends $pb.GeneratedMessage {
  factory SubscribeRevocationsResponse({
    RevocationEvent? event,
  }) {
    final result = SubscribeRevocationsResponse._();
    if (event != null) result.event = event;
    return result;
  }

  SubscribeRevocationsResponse._();

  factory SubscribeRevocationsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeRevocationsResponse()..mergeFromBuffer(data, registry);
  factory SubscribeRevocationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeRevocationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscribeRevocationsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: SubscribeRevocationsResponse.$_createMessage)
    ..aOM<RevocationEvent>(1, _omitFieldNames ? '' : 'event',
        subBuilder: RevocationEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeRevocationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeRevocationsResponse copyWith(
          void Function(SubscribeRevocationsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SubscribeRevocationsResponse))
          as SubscribeRevocationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscribeRevocationsResponse() / SubscribeRevocationsResponse.new instead')
  static SubscribeRevocationsResponse create() =>
      SubscribeRevocationsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscribeRevocationsResponse._();
  @$core.override
  SubscribeRevocationsResponse createEmptyInstance() =>
      SubscribeRevocationsResponse._();
  @$core.pragma('dart2js:noInline')
  static SubscribeRevocationsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeRevocationsResponse>(
          SubscribeRevocationsResponse.$_createMessage);
  static SubscribeRevocationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  RevocationEvent get event => $_getN(0);
  @$pb.TagNumber(1)
  set event(RevocationEvent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  RevocationEvent ensureEvent() => $_ensure(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
