// This is a generated file - do not edit.
//
// Generated from oxwald/ecosystem/v1/notify.proto.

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

import 'notify.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'notify.pbenum.dart';

/// Interactive action button attached to a notification.
class NotificationActionButton extends $pb.GeneratedMessage {
  factory NotificationActionButton({
    $core.String? id,
    $core.String? label,
    $core.String? targetAppId,
    $core.String? actionId,
    $core.String? payloadJson,
    $core.String? deepLink,
  }) {
    final result = NotificationActionButton._();
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (targetAppId != null) result.targetAppId = targetAppId;
    if (actionId != null) result.actionId = actionId;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (deepLink != null) result.deepLink = deepLink;
    return result;
  }

  NotificationActionButton._();

  factory NotificationActionButton.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationActionButton()..mergeFromBuffer(data, registry);
  factory NotificationActionButton.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationActionButton()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationActionButton',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: NotificationActionButton.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'targetAppId')
    ..aOS(4, _omitFieldNames ? '' : 'actionId')
    ..aOS(5, _omitFieldNames ? '' : 'payloadJson')
    ..aOS(6, _omitFieldNames ? '' : 'deepLink')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationActionButton clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationActionButton copyWith(
          void Function(NotificationActionButton) updates) =>
      super.copyWith((message) => updates(message as NotificationActionButton))
          as NotificationActionButton;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NotificationActionButton() / NotificationActionButton.new instead')
  static NotificationActionButton create() => NotificationActionButton._();
  static $pb.GeneratedMessage $_createMessage() => NotificationActionButton._();
  @$core.override
  NotificationActionButton createEmptyInstance() =>
      NotificationActionButton._();
  @$core.pragma('dart2js:noInline')
  static NotificationActionButton getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationActionButton>(
          NotificationActionButton.$_createMessage);
  static NotificationActionButton? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get targetAppId => $_getSZ(2);
  @$pb.TagNumber(3)
  set targetAppId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetAppId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetAppId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get actionId => $_getSZ(3);
  @$pb.TagNumber(4)
  set actionId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasActionId() => $_has(3);
  @$pb.TagNumber(4)
  void clearActionId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get payloadJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set payloadJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPayloadJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearPayloadJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get deepLink => $_getSZ(5);
  @$pb.TagNumber(6)
  set deepLink($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDeepLink() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeepLink() => $_clearField(6);
}

/// Unified ecosystem notification record.
class Notification extends $pb.GeneratedMessage {
  factory Notification({
    $core.String? notificationId,
    $core.String? userId,
    $core.String? appId,
    $core.String? title,
    $core.String? body,
    NotificationPriority? priority,
    $core.Iterable<NotificationActionButton>? actionButtons,
    $core.String? collapseKey,
    $core.String? deepLink,
    $core.bool? read,
    $1.Timestamp? createdAt,
    $1.Timestamp? readAt,
  }) {
    final result = Notification._();
    if (notificationId != null) result.notificationId = notificationId;
    if (userId != null) result.userId = userId;
    if (appId != null) result.appId = appId;
    if (title != null) result.title = title;
    if (body != null) result.body = body;
    if (priority != null) result.priority = priority;
    if (actionButtons != null) result.actionButtons.addAll(actionButtons);
    if (collapseKey != null) result.collapseKey = collapseKey;
    if (deepLink != null) result.deepLink = deepLink;
    if (read != null) result.read = read;
    if (createdAt != null) result.createdAt = createdAt;
    if (readAt != null) result.readAt = readAt;
    return result;
  }

  Notification._();

  factory Notification.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromBuffer(data, registry);
  factory Notification.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Notification()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Notification',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: Notification.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'notificationId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'appId')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'body')
    ..aE<NotificationPriority>(6, _omitFieldNames ? '' : 'priority',
        enumValues: NotificationPriority.values)
    ..pPM<NotificationActionButton>(7, _omitFieldNames ? '' : 'actionButtons',
        subBuilder: NotificationActionButton.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'collapseKey')
    ..aOS(9, _omitFieldNames ? '' : 'deepLink')
    ..aOB(10, _omitFieldNames ? '' : 'read')
    ..aOM<$1.Timestamp>(11, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(12, _omitFieldNames ? '' : 'readAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Notification copyWith(void Function(Notification) updates) =>
      super.copyWith((message) => updates(message as Notification))
          as Notification;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Notification() / Notification.new instead')
  static Notification create() => Notification._();
  static $pb.GeneratedMessage $_createMessage() => Notification._();
  @$core.override
  Notification createEmptyInstance() => Notification._();
  @$core.pragma('dart2js:noInline')
  static Notification getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Notification>(
          Notification.$_createMessage);
  static Notification? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get notificationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set notificationId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => $_clearField(1);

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
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get body => $_getSZ(4);
  @$pb.TagNumber(5)
  set body($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBody() => $_has(4);
  @$pb.TagNumber(5)
  void clearBody() => $_clearField(5);

  @$pb.TagNumber(6)
  NotificationPriority get priority => $_getN(5);
  @$pb.TagNumber(6)
  set priority(NotificationPriority value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPriority() => $_has(5);
  @$pb.TagNumber(6)
  void clearPriority() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<NotificationActionButton> get actionButtons => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get collapseKey => $_getSZ(7);
  @$pb.TagNumber(8)
  set collapseKey($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCollapseKey() => $_has(7);
  @$pb.TagNumber(8)
  void clearCollapseKey() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get deepLink => $_getSZ(8);
  @$pb.TagNumber(9)
  set deepLink($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDeepLink() => $_has(8);
  @$pb.TagNumber(9)
  void clearDeepLink() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get read => $_getBF(9);
  @$pb.TagNumber(10)
  set read($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasRead() => $_has(9);
  @$pb.TagNumber(10)
  void clearRead() => $_clearField(10);

  @$pb.TagNumber(11)
  $1.Timestamp get createdAt => $_getN(10);
  @$pb.TagNumber(11)
  set createdAt($1.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCreatedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearCreatedAt() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.Timestamp ensureCreatedAt() => $_ensure(10);

  @$pb.TagNumber(12)
  $1.Timestamp get readAt => $_getN(11);
  @$pb.TagNumber(12)
  set readAt($1.Timestamp value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasReadAt() => $_has(11);
  @$pb.TagNumber(12)
  void clearReadAt() => $_clearField(12);
  @$pb.TagNumber(12)
  $1.Timestamp ensureReadAt() => $_ensure(11);
}

class PushNotificationRequest extends $pb.GeneratedMessage {
  factory PushNotificationRequest({
    $core.String? userId,
    $core.String? appId,
    $core.String? title,
    $core.String? body,
    NotificationPriority? priority,
    $core.Iterable<NotificationActionButton>? actionButtons,
    $core.String? collapseKey,
    $core.String? deepLink,
  }) {
    final result = PushNotificationRequest._();
    if (userId != null) result.userId = userId;
    if (appId != null) result.appId = appId;
    if (title != null) result.title = title;
    if (body != null) result.body = body;
    if (priority != null) result.priority = priority;
    if (actionButtons != null) result.actionButtons.addAll(actionButtons);
    if (collapseKey != null) result.collapseKey = collapseKey;
    if (deepLink != null) result.deepLink = deepLink;
    return result;
  }

  PushNotificationRequest._();

  factory PushNotificationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PushNotificationRequest()..mergeFromBuffer(data, registry);
  factory PushNotificationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PushNotificationRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PushNotificationRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: PushNotificationRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'body')
    ..aE<NotificationPriority>(5, _omitFieldNames ? '' : 'priority',
        enumValues: NotificationPriority.values)
    ..pPM<NotificationActionButton>(6, _omitFieldNames ? '' : 'actionButtons',
        subBuilder: NotificationActionButton.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'collapseKey')
    ..aOS(8, _omitFieldNames ? '' : 'deepLink')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PushNotificationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PushNotificationRequest copyWith(
          void Function(PushNotificationRequest) updates) =>
      super.copyWith((message) => updates(message as PushNotificationRequest))
          as PushNotificationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PushNotificationRequest() / PushNotificationRequest.new instead')
  static PushNotificationRequest create() => PushNotificationRequest._();
  static $pb.GeneratedMessage $_createMessage() => PushNotificationRequest._();
  @$core.override
  PushNotificationRequest createEmptyInstance() => PushNotificationRequest._();
  @$core.pragma('dart2js:noInline')
  static PushNotificationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PushNotificationRequest>(
          PushNotificationRequest.$_createMessage);
  static PushNotificationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get appId => $_getSZ(1);
  @$pb.TagNumber(2)
  set appId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(3);
  @$pb.TagNumber(4)
  set body($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(3);
  @$pb.TagNumber(4)
  void clearBody() => $_clearField(4);

  @$pb.TagNumber(5)
  NotificationPriority get priority => $_getN(4);
  @$pb.TagNumber(5)
  set priority(NotificationPriority value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPriority() => $_has(4);
  @$pb.TagNumber(5)
  void clearPriority() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<NotificationActionButton> get actionButtons => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get collapseKey => $_getSZ(6);
  @$pb.TagNumber(7)
  set collapseKey($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCollapseKey() => $_has(6);
  @$pb.TagNumber(7)
  void clearCollapseKey() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get deepLink => $_getSZ(7);
  @$pb.TagNumber(8)
  set deepLink($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDeepLink() => $_has(7);
  @$pb.TagNumber(8)
  void clearDeepLink() => $_clearField(8);
}

class PushNotificationResponse extends $pb.GeneratedMessage {
  factory PushNotificationResponse({
    Notification? notification,
  }) {
    final result = PushNotificationResponse._();
    if (notification != null) result.notification = notification;
    return result;
  }

  PushNotificationResponse._();

  factory PushNotificationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PushNotificationResponse()..mergeFromBuffer(data, registry);
  factory PushNotificationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PushNotificationResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PushNotificationResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: PushNotificationResponse.$_createMessage)
    ..aOM<Notification>(1, _omitFieldNames ? '' : 'notification',
        subBuilder: Notification.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PushNotificationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PushNotificationResponse copyWith(
          void Function(PushNotificationResponse) updates) =>
      super.copyWith((message) => updates(message as PushNotificationResponse))
          as PushNotificationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PushNotificationResponse() / PushNotificationResponse.new instead')
  static PushNotificationResponse create() => PushNotificationResponse._();
  static $pb.GeneratedMessage $_createMessage() => PushNotificationResponse._();
  @$core.override
  PushNotificationResponse createEmptyInstance() =>
      PushNotificationResponse._();
  @$core.pragma('dart2js:noInline')
  static PushNotificationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PushNotificationResponse>(
          PushNotificationResponse.$_createMessage);
  static PushNotificationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification(Notification value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => $_clearField(1);
  @$pb.TagNumber(1)
  Notification ensureNotification() => $_ensure(0);
}

class SubscribeNotificationsRequest extends $pb.GeneratedMessage {
  factory SubscribeNotificationsRequest({
    $1.Timestamp? since,
    $core.Iterable<$core.String>? appIds,
  }) {
    final result = SubscribeNotificationsRequest._();
    if (since != null) result.since = since;
    if (appIds != null) result.appIds.addAll(appIds);
    return result;
  }

  SubscribeNotificationsRequest._();

  factory SubscribeNotificationsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeNotificationsRequest()..mergeFromBuffer(data, registry);
  factory SubscribeNotificationsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeNotificationsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscribeNotificationsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: SubscribeNotificationsRequest.$_createMessage)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'since',
        subBuilder: $1.Timestamp.$_createMessage)
    ..pPS(2, _omitFieldNames ? '' : 'appIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeNotificationsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeNotificationsRequest copyWith(
          void Function(SubscribeNotificationsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as SubscribeNotificationsRequest))
          as SubscribeNotificationsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscribeNotificationsRequest() / SubscribeNotificationsRequest.new instead')
  static SubscribeNotificationsRequest create() =>
      SubscribeNotificationsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscribeNotificationsRequest._();
  @$core.override
  SubscribeNotificationsRequest createEmptyInstance() =>
      SubscribeNotificationsRequest._();
  @$core.pragma('dart2js:noInline')
  static SubscribeNotificationsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeNotificationsRequest>(
          SubscribeNotificationsRequest.$_createMessage);
  static SubscribeNotificationsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Timestamp get since => $_getN(0);
  @$pb.TagNumber(1)
  set since($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSince() => $_has(0);
  @$pb.TagNumber(1)
  void clearSince() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensureSince() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get appIds => $_getList(1);
}

class SubscribeNotificationsResponse extends $pb.GeneratedMessage {
  factory SubscribeNotificationsResponse({
    Notification? notification,
  }) {
    final result = SubscribeNotificationsResponse._();
    if (notification != null) result.notification = notification;
    return result;
  }

  SubscribeNotificationsResponse._();

  factory SubscribeNotificationsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeNotificationsResponse()..mergeFromBuffer(data, registry);
  factory SubscribeNotificationsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscribeNotificationsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscribeNotificationsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: SubscribeNotificationsResponse.$_createMessage)
    ..aOM<Notification>(1, _omitFieldNames ? '' : 'notification',
        subBuilder: Notification.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeNotificationsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeNotificationsResponse copyWith(
          void Function(SubscribeNotificationsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as SubscribeNotificationsResponse))
          as SubscribeNotificationsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscribeNotificationsResponse() / SubscribeNotificationsResponse.new instead')
  static SubscribeNotificationsResponse create() =>
      SubscribeNotificationsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscribeNotificationsResponse._();
  @$core.override
  SubscribeNotificationsResponse createEmptyInstance() =>
      SubscribeNotificationsResponse._();
  @$core.pragma('dart2js:noInline')
  static SubscribeNotificationsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeNotificationsResponse>(
          SubscribeNotificationsResponse.$_createMessage);
  static SubscribeNotificationsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Notification get notification => $_getN(0);
  @$pb.TagNumber(1)
  set notification(Notification value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotification() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotification() => $_clearField(1);
  @$pb.TagNumber(1)
  Notification ensureNotification() => $_ensure(0);
}

class MarkReadRequest extends $pb.GeneratedMessage {
  factory MarkReadRequest({
    $core.Iterable<$core.String>? notificationIds,
  }) {
    final result = MarkReadRequest._();
    if (notificationIds != null) result.notificationIds.addAll(notificationIds);
    return result;
  }

  MarkReadRequest._();

  factory MarkReadRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadRequest()..mergeFromBuffer(data, registry);
  factory MarkReadRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkReadRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: MarkReadRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'notificationIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadRequest copyWith(void Function(MarkReadRequest) updates) =>
      super.copyWith((message) => updates(message as MarkReadRequest))
          as MarkReadRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkReadRequest() / MarkReadRequest.new instead')
  static MarkReadRequest create() => MarkReadRequest._();
  static $pb.GeneratedMessage $_createMessage() => MarkReadRequest._();
  @$core.override
  MarkReadRequest createEmptyInstance() => MarkReadRequest._();
  @$core.pragma('dart2js:noInline')
  static MarkReadRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarkReadRequest>(
          MarkReadRequest.$_createMessage);
  static MarkReadRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get notificationIds => $_getList(0);
}

class MarkReadResponse extends $pb.GeneratedMessage {
  factory MarkReadResponse({
    $core.int? markedCount,
  }) {
    final result = MarkReadResponse._();
    if (markedCount != null) result.markedCount = markedCount;
    return result;
  }

  MarkReadResponse._();

  factory MarkReadResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadResponse()..mergeFromBuffer(data, registry);
  factory MarkReadResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkReadResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkReadResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: MarkReadResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'markedCount',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkReadResponse copyWith(void Function(MarkReadResponse) updates) =>
      super.copyWith((message) => updates(message as MarkReadResponse))
          as MarkReadResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MarkReadResponse() / MarkReadResponse.new instead')
  static MarkReadResponse create() => MarkReadResponse._();
  static $pb.GeneratedMessage $_createMessage() => MarkReadResponse._();
  @$core.override
  MarkReadResponse createEmptyInstance() => MarkReadResponse._();
  @$core.pragma('dart2js:noInline')
  static MarkReadResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarkReadResponse>(
          MarkReadResponse.$_createMessage);
  static MarkReadResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get markedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set markedCount($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMarkedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearMarkedCount() => $_clearField(1);
}

class ExecuteNotificationActionRequest extends $pb.GeneratedMessage {
  factory ExecuteNotificationActionRequest({
    $core.String? notificationId,
    $core.String? buttonId,
  }) {
    final result = ExecuteNotificationActionRequest._();
    if (notificationId != null) result.notificationId = notificationId;
    if (buttonId != null) result.buttonId = buttonId;
    return result;
  }

  ExecuteNotificationActionRequest._();

  factory ExecuteNotificationActionRequest.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecuteNotificationActionRequest()..mergeFromBuffer(data, registry);
  factory ExecuteNotificationActionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecuteNotificationActionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExecuteNotificationActionRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ExecuteNotificationActionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'notificationId')
    ..aOS(2, _omitFieldNames ? '' : 'buttonId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecuteNotificationActionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecuteNotificationActionRequest copyWith(
          void Function(ExecuteNotificationActionRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ExecuteNotificationActionRequest))
          as ExecuteNotificationActionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExecuteNotificationActionRequest() / ExecuteNotificationActionRequest.new instead')
  static ExecuteNotificationActionRequest create() =>
      ExecuteNotificationActionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExecuteNotificationActionRequest._();
  @$core.override
  ExecuteNotificationActionRequest createEmptyInstance() =>
      ExecuteNotificationActionRequest._();
  @$core.pragma('dart2js:noInline')
  static ExecuteNotificationActionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExecuteNotificationActionRequest>(
          ExecuteNotificationActionRequest.$_createMessage);
  static ExecuteNotificationActionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get notificationId => $_getSZ(0);
  @$pb.TagNumber(1)
  set notificationId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationId() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get buttonId => $_getSZ(1);
  @$pb.TagNumber(2)
  set buttonId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasButtonId() => $_has(1);
  @$pb.TagNumber(2)
  void clearButtonId() => $_clearField(2);
}

class ExecuteNotificationActionResponse extends $pb.GeneratedMessage {
  factory ExecuteNotificationActionResponse({
    $core.bool? dispatched,
    $core.String? targetAppId,
    $core.String? actionId,
  }) {
    final result = ExecuteNotificationActionResponse._();
    if (dispatched != null) result.dispatched = dispatched;
    if (targetAppId != null) result.targetAppId = targetAppId;
    if (actionId != null) result.actionId = actionId;
    return result;
  }

  ExecuteNotificationActionResponse._();

  factory ExecuteNotificationActionResponse.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecuteNotificationActionResponse()..mergeFromBuffer(data, registry);
  factory ExecuteNotificationActionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecuteNotificationActionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExecuteNotificationActionResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ExecuteNotificationActionResponse.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'dispatched')
    ..aOS(2, _omitFieldNames ? '' : 'targetAppId')
    ..aOS(3, _omitFieldNames ? '' : 'actionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecuteNotificationActionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecuteNotificationActionResponse copyWith(
          void Function(ExecuteNotificationActionResponse) updates) =>
      super.copyWith((message) =>
              updates(message as ExecuteNotificationActionResponse))
          as ExecuteNotificationActionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExecuteNotificationActionResponse() / ExecuteNotificationActionResponse.new instead')
  static ExecuteNotificationActionResponse create() =>
      ExecuteNotificationActionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExecuteNotificationActionResponse._();
  @$core.override
  ExecuteNotificationActionResponse createEmptyInstance() =>
      ExecuteNotificationActionResponse._();
  @$core.pragma('dart2js:noInline')
  static ExecuteNotificationActionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExecuteNotificationActionResponse>(
          ExecuteNotificationActionResponse.$_createMessage);
  static ExecuteNotificationActionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get dispatched => $_getBF(0);
  @$pb.TagNumber(1)
  set dispatched($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDispatched() => $_has(0);
  @$pb.TagNumber(1)
  void clearDispatched() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetAppId => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetAppId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetAppId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetAppId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get actionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set actionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActionId() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
