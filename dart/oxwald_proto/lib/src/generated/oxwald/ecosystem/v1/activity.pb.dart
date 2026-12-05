// This is a generated file - do not edit.
//
// Generated from oxwald/ecosystem/v1/activity.proto.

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

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Cross-device "Continue" handoff card displayed in the ecosystem hub.
class ActivityCard extends $pb.GeneratedMessage {
  factory ActivityCard({
    $core.String? cardId,
    $core.String? appId,
    $core.String? deviceId,
    $core.String? title,
    $core.String? subtitle,
    $core.double? progress,
    $core.String? deepLink,
    $core.String? thumbnailUrl,
    $1.Timestamp? updatedAt,
    $1.Timestamp? expiresAt,
  }) {
    final result = ActivityCard._();
    if (cardId != null) result.cardId = cardId;
    if (appId != null) result.appId = appId;
    if (deviceId != null) result.deviceId = deviceId;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (progress != null) result.progress = progress;
    if (deepLink != null) result.deepLink = deepLink;
    if (thumbnailUrl != null) result.thumbnailUrl = thumbnailUrl;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  ActivityCard._();

  factory ActivityCard.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ActivityCard()..mergeFromBuffer(data, registry);
  factory ActivityCard.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ActivityCard()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ActivityCard',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ActivityCard.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'cardId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceId')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'subtitle')
    ..aD(6, _omitFieldNames ? '' : 'progress', fieldType: $pb.PbFieldType.OF)
    ..aOS(7, _omitFieldNames ? '' : 'deepLink')
    ..aOS(8, _omitFieldNames ? '' : 'thumbnailUrl')
    ..aOM<$1.Timestamp>(9, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActivityCard clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActivityCard copyWith(void Function(ActivityCard) updates) =>
      super.copyWith((message) => updates(message as ActivityCard))
          as ActivityCard;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ActivityCard() / ActivityCard.new instead')
  static ActivityCard create() => ActivityCard._();
  static $pb.GeneratedMessage $_createMessage() => ActivityCard._();
  @$core.override
  ActivityCard createEmptyInstance() => ActivityCard._();
  @$core.pragma('dart2js:noInline')
  static ActivityCard getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ActivityCard>(
          ActivityCard.$_createMessage);
  static ActivityCard? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get cardId => $_getSZ(0);
  @$pb.TagNumber(1)
  set cardId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCardId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCardId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get deviceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set deviceId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDeviceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeviceId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subtitle => $_getSZ(4);
  @$pb.TagNumber(5)
  set subtitle($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubtitle() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubtitle() => $_clearField(5);

  /// Normalized completion progress in the range [0.0, 1.0].
  @$pb.TagNumber(6)
  $core.double get progress => $_getN(5);
  @$pb.TagNumber(6)
  set progress($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProgress() => $_has(5);
  @$pb.TagNumber(6)
  void clearProgress() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get deepLink => $_getSZ(6);
  @$pb.TagNumber(7)
  set deepLink($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDeepLink() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeepLink() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get thumbnailUrl => $_getSZ(7);
  @$pb.TagNumber(8)
  set thumbnailUrl($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasThumbnailUrl() => $_has(7);
  @$pb.TagNumber(8)
  void clearThumbnailUrl() => $_clearField(8);

  @$pb.TagNumber(9)
  $1.Timestamp get updatedAt => $_getN(8);
  @$pb.TagNumber(9)
  set updatedAt($1.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasUpdatedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdatedAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Timestamp ensureUpdatedAt() => $_ensure(8);

  @$pb.TagNumber(10)
  $1.Timestamp get expiresAt => $_getN(9);
  @$pb.TagNumber(10)
  set expiresAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasExpiresAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearExpiresAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureExpiresAt() => $_ensure(9);
}

class UpsertActivityCardRequest extends $pb.GeneratedMessage {
  factory UpsertActivityCardRequest({
    ActivityCard? card,
  }) {
    final result = UpsertActivityCardRequest._();
    if (card != null) result.card = card;
    return result;
  }

  UpsertActivityCardRequest._();

  factory UpsertActivityCardRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertActivityCardRequest()..mergeFromBuffer(data, registry);
  factory UpsertActivityCardRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertActivityCardRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertActivityCardRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: UpsertActivityCardRequest.$_createMessage)
    ..aOM<ActivityCard>(1, _omitFieldNames ? '' : 'card',
        subBuilder: ActivityCard.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertActivityCardRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertActivityCardRequest copyWith(
          void Function(UpsertActivityCardRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertActivityCardRequest))
          as UpsertActivityCardRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertActivityCardRequest() / UpsertActivityCardRequest.new instead')
  static UpsertActivityCardRequest create() => UpsertActivityCardRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertActivityCardRequest._();
  @$core.override
  UpsertActivityCardRequest createEmptyInstance() =>
      UpsertActivityCardRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertActivityCardRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertActivityCardRequest>(
          UpsertActivityCardRequest.$_createMessage);
  static UpsertActivityCardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ActivityCard get card => $_getN(0);
  @$pb.TagNumber(1)
  set card(ActivityCard value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCard() => $_has(0);
  @$pb.TagNumber(1)
  void clearCard() => $_clearField(1);
  @$pb.TagNumber(1)
  ActivityCard ensureCard() => $_ensure(0);
}

class UpsertActivityCardResponse extends $pb.GeneratedMessage {
  factory UpsertActivityCardResponse({
    ActivityCard? card,
  }) {
    final result = UpsertActivityCardResponse._();
    if (card != null) result.card = card;
    return result;
  }

  UpsertActivityCardResponse._();

  factory UpsertActivityCardResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertActivityCardResponse()..mergeFromBuffer(data, registry);
  factory UpsertActivityCardResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertActivityCardResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertActivityCardResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: UpsertActivityCardResponse.$_createMessage)
    ..aOM<ActivityCard>(1, _omitFieldNames ? '' : 'card',
        subBuilder: ActivityCard.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertActivityCardResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertActivityCardResponse copyWith(
          void Function(UpsertActivityCardResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertActivityCardResponse))
          as UpsertActivityCardResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertActivityCardResponse() / UpsertActivityCardResponse.new instead')
  static UpsertActivityCardResponse create() => UpsertActivityCardResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertActivityCardResponse._();
  @$core.override
  UpsertActivityCardResponse createEmptyInstance() =>
      UpsertActivityCardResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertActivityCardResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertActivityCardResponse>(
          UpsertActivityCardResponse.$_createMessage);
  static UpsertActivityCardResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ActivityCard get card => $_getN(0);
  @$pb.TagNumber(1)
  set card(ActivityCard value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCard() => $_has(0);
  @$pb.TagNumber(1)
  void clearCard() => $_clearField(1);
  @$pb.TagNumber(1)
  ActivityCard ensureCard() => $_ensure(0);
}

class ClearActivityCardRequest extends $pb.GeneratedMessage {
  factory ClearActivityCardRequest({
    $core.String? appId,
    $core.String? cardId,
  }) {
    final result = ClearActivityCardRequest._();
    if (appId != null) result.appId = appId;
    if (cardId != null) result.cardId = cardId;
    return result;
  }

  ClearActivityCardRequest._();

  factory ClearActivityCardRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearActivityCardRequest()..mergeFromBuffer(data, registry);
  factory ClearActivityCardRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearActivityCardRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearActivityCardRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ClearActivityCardRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'cardId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearActivityCardRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearActivityCardRequest copyWith(
          void Function(ClearActivityCardRequest) updates) =>
      super.copyWith((message) => updates(message as ClearActivityCardRequest))
          as ClearActivityCardRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ClearActivityCardRequest() / ClearActivityCardRequest.new instead')
  static ClearActivityCardRequest create() => ClearActivityCardRequest._();
  static $pb.GeneratedMessage $_createMessage() => ClearActivityCardRequest._();
  @$core.override
  ClearActivityCardRequest createEmptyInstance() =>
      ClearActivityCardRequest._();
  @$core.pragma('dart2js:noInline')
  static ClearActivityCardRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearActivityCardRequest>(
          ClearActivityCardRequest.$_createMessage);
  static ClearActivityCardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cardId => $_getSZ(1);
  @$pb.TagNumber(2)
  set cardId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCardId() => $_has(1);
  @$pb.TagNumber(2)
  void clearCardId() => $_clearField(2);
}

class ClearActivityCardResponse extends $pb.GeneratedMessage {
  factory ClearActivityCardResponse({
    $core.bool? cleared,
  }) {
    final result = ClearActivityCardResponse._();
    if (cleared != null) result.cleared = cleared;
    return result;
  }

  ClearActivityCardResponse._();

  factory ClearActivityCardResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearActivityCardResponse()..mergeFromBuffer(data, registry);
  factory ClearActivityCardResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearActivityCardResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearActivityCardResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ClearActivityCardResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'cleared')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearActivityCardResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearActivityCardResponse copyWith(
          void Function(ClearActivityCardResponse) updates) =>
      super.copyWith((message) => updates(message as ClearActivityCardResponse))
          as ClearActivityCardResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ClearActivityCardResponse() / ClearActivityCardResponse.new instead')
  static ClearActivityCardResponse create() => ClearActivityCardResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ClearActivityCardResponse._();
  @$core.override
  ClearActivityCardResponse createEmptyInstance() =>
      ClearActivityCardResponse._();
  @$core.pragma('dart2js:noInline')
  static ClearActivityCardResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearActivityCardResponse>(
          ClearActivityCardResponse.$_createMessage);
  static ClearActivityCardResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get cleared => $_getBF(0);
  @$pb.TagNumber(1)
  set cleared($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCleared() => $_has(0);
  @$pb.TagNumber(1)
  void clearCleared() => $_clearField(1);
}

class ListActiveCardsRequest extends $pb.GeneratedMessage {
  factory ListActiveCardsRequest({
    $core.String? appId,
  }) {
    final result = ListActiveCardsRequest._();
    if (appId != null) result.appId = appId;
    return result;
  }

  ListActiveCardsRequest._();

  factory ListActiveCardsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListActiveCardsRequest()..mergeFromBuffer(data, registry);
  factory ListActiveCardsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListActiveCardsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListActiveCardsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ListActiveCardsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListActiveCardsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListActiveCardsRequest copyWith(
          void Function(ListActiveCardsRequest) updates) =>
      super.copyWith((message) => updates(message as ListActiveCardsRequest))
          as ListActiveCardsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListActiveCardsRequest() / ListActiveCardsRequest.new instead')
  static ListActiveCardsRequest create() => ListActiveCardsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListActiveCardsRequest._();
  @$core.override
  ListActiveCardsRequest createEmptyInstance() => ListActiveCardsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListActiveCardsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListActiveCardsRequest>(
          ListActiveCardsRequest.$_createMessage);
  static ListActiveCardsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);
}

class ListActiveCardsResponse extends $pb.GeneratedMessage {
  factory ListActiveCardsResponse({
    $core.Iterable<ActivityCard>? cards,
  }) {
    final result = ListActiveCardsResponse._();
    if (cards != null) result.cards.addAll(cards);
    return result;
  }

  ListActiveCardsResponse._();

  factory ListActiveCardsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListActiveCardsResponse()..mergeFromBuffer(data, registry);
  factory ListActiveCardsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListActiveCardsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListActiveCardsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ListActiveCardsResponse.$_createMessage)
    ..pPM<ActivityCard>(1, _omitFieldNames ? '' : 'cards',
        subBuilder: ActivityCard.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListActiveCardsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListActiveCardsResponse copyWith(
          void Function(ListActiveCardsResponse) updates) =>
      super.copyWith((message) => updates(message as ListActiveCardsResponse))
          as ListActiveCardsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListActiveCardsResponse() / ListActiveCardsResponse.new instead')
  static ListActiveCardsResponse create() => ListActiveCardsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListActiveCardsResponse._();
  @$core.override
  ListActiveCardsResponse createEmptyInstance() => ListActiveCardsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListActiveCardsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListActiveCardsResponse>(
          ListActiveCardsResponse.$_createMessage);
  static ListActiveCardsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ActivityCard> get cards => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
