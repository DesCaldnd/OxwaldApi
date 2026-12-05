// This is a generated file - do not edit.
//
// Generated from oxwald/ecosystem/v1/actions.proto.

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

/// User-configured rule binding an emitted application event to a target action.
class AutomationRule extends $pb.GeneratedMessage {
  factory AutomationRule({
    $core.String? ruleId,
    $core.String? name,
    $core.bool? enabled,
    $core.String? sourceAppId,
    $core.String? eventType,
    $core.String? filterExpr,
    $core.String? targetAppId,
    $core.String? actionId,
    $core.String? payloadTemplateJson,
    $1.Timestamp? updatedAt,
  }) {
    final result = AutomationRule._();
    if (ruleId != null) result.ruleId = ruleId;
    if (name != null) result.name = name;
    if (enabled != null) result.enabled = enabled;
    if (sourceAppId != null) result.sourceAppId = sourceAppId;
    if (eventType != null) result.eventType = eventType;
    if (filterExpr != null) result.filterExpr = filterExpr;
    if (targetAppId != null) result.targetAppId = targetAppId;
    if (actionId != null) result.actionId = actionId;
    if (payloadTemplateJson != null)
      result.payloadTemplateJson = payloadTemplateJson;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  AutomationRule._();

  factory AutomationRule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationRule()..mergeFromBuffer(data, registry);
  factory AutomationRule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutomationRule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutomationRule',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: AutomationRule.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ruleId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOB(3, _omitFieldNames ? '' : 'enabled')
    ..aOS(4, _omitFieldNames ? '' : 'sourceAppId')
    ..aOS(5, _omitFieldNames ? '' : 'eventType')
    ..aOS(6, _omitFieldNames ? '' : 'filterExpr')
    ..aOS(7, _omitFieldNames ? '' : 'targetAppId')
    ..aOS(8, _omitFieldNames ? '' : 'actionId')
    ..aOS(9, _omitFieldNames ? '' : 'payloadTemplateJson')
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationRule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutomationRule copyWith(void Function(AutomationRule) updates) =>
      super.copyWith((message) => updates(message as AutomationRule))
          as AutomationRule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AutomationRule() / AutomationRule.new instead')
  static AutomationRule create() => AutomationRule._();
  static $pb.GeneratedMessage $_createMessage() => AutomationRule._();
  @$core.override
  AutomationRule createEmptyInstance() => AutomationRule._();
  @$core.pragma('dart2js:noInline')
  static AutomationRule getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AutomationRule>(
          AutomationRule.$_createMessage);
  static AutomationRule? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ruleId => $_getSZ(0);
  @$pb.TagNumber(1)
  set ruleId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRuleId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRuleId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get enabled => $_getBF(2);
  @$pb.TagNumber(3)
  set enabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sourceAppId => $_getSZ(3);
  @$pb.TagNumber(4)
  set sourceAppId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSourceAppId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourceAppId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get eventType => $_getSZ(4);
  @$pb.TagNumber(5)
  set eventType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEventType() => $_has(4);
  @$pb.TagNumber(5)
  void clearEventType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get filterExpr => $_getSZ(5);
  @$pb.TagNumber(6)
  set filterExpr($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFilterExpr() => $_has(5);
  @$pb.TagNumber(6)
  void clearFilterExpr() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get targetAppId => $_getSZ(6);
  @$pb.TagNumber(7)
  set targetAppId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTargetAppId() => $_has(6);
  @$pb.TagNumber(7)
  void clearTargetAppId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get actionId => $_getSZ(7);
  @$pb.TagNumber(8)
  set actionId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasActionId() => $_has(7);
  @$pb.TagNumber(8)
  void clearActionId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get payloadTemplateJson => $_getSZ(8);
  @$pb.TagNumber(9)
  set payloadTemplateJson($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPayloadTemplateJson() => $_has(8);
  @$pb.TagNumber(9)
  void clearPayloadTemplateJson() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.Timestamp get updatedAt => $_getN(9);
  @$pb.TagNumber(10)
  set updatedAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdatedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureUpdatedAt() => $_ensure(9);
}

/// Resolved application handler capable of opening a given file or MIME type.
class ResolvedFileHandler extends $pb.GeneratedMessage {
  factory ResolvedFileHandler({
    $core.String? appId,
    $core.String? appName,
    $core.String? androidPackage,
    $core.String? uriScheme,
    $core.String? actionId,
    $core.String? label,
    $core.int? priority,
  }) {
    final result = ResolvedFileHandler._();
    if (appId != null) result.appId = appId;
    if (appName != null) result.appName = appName;
    if (androidPackage != null) result.androidPackage = androidPackage;
    if (uriScheme != null) result.uriScheme = uriScheme;
    if (actionId != null) result.actionId = actionId;
    if (label != null) result.label = label;
    if (priority != null) result.priority = priority;
    return result;
  }

  ResolvedFileHandler._();

  factory ResolvedFileHandler.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvedFileHandler()..mergeFromBuffer(data, registry);
  factory ResolvedFileHandler.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolvedFileHandler()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolvedFileHandler',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ResolvedFileHandler.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'appName')
    ..aOS(3, _omitFieldNames ? '' : 'androidPackage')
    ..aOS(4, _omitFieldNames ? '' : 'uriScheme')
    ..aOS(5, _omitFieldNames ? '' : 'actionId')
    ..aOS(6, _omitFieldNames ? '' : 'label')
    ..aI(7, _omitFieldNames ? '' : 'priority')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvedFileHandler clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolvedFileHandler copyWith(void Function(ResolvedFileHandler) updates) =>
      super.copyWith((message) => updates(message as ResolvedFileHandler))
          as ResolvedFileHandler;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ResolvedFileHandler() / ResolvedFileHandler.new instead')
  static ResolvedFileHandler create() => ResolvedFileHandler._();
  static $pb.GeneratedMessage $_createMessage() => ResolvedFileHandler._();
  @$core.override
  ResolvedFileHandler createEmptyInstance() => ResolvedFileHandler._();
  @$core.pragma('dart2js:noInline')
  static ResolvedFileHandler getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolvedFileHandler>(
          ResolvedFileHandler.$_createMessage);
  static ResolvedFileHandler? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get appName => $_getSZ(1);
  @$pb.TagNumber(2)
  set appName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAppName() => $_has(1);
  @$pb.TagNumber(2)
  void clearAppName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get androidPackage => $_getSZ(2);
  @$pb.TagNumber(3)
  set androidPackage($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAndroidPackage() => $_has(2);
  @$pb.TagNumber(3)
  void clearAndroidPackage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get uriScheme => $_getSZ(3);
  @$pb.TagNumber(4)
  set uriScheme($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUriScheme() => $_has(3);
  @$pb.TagNumber(4)
  void clearUriScheme() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get actionId => $_getSZ(4);
  @$pb.TagNumber(5)
  set actionId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasActionId() => $_has(4);
  @$pb.TagNumber(5)
  void clearActionId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get label => $_getSZ(5);
  @$pb.TagNumber(6)
  set label($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearLabel() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get priority => $_getIZ(6);
  @$pb.TagNumber(7)
  set priority($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPriority() => $_has(6);
  @$pb.TagNumber(7)
  void clearPriority() => $_clearField(7);
}

class EmitEventRequest extends $pb.GeneratedMessage {
  factory EmitEventRequest({
    $core.String? appId,
    $core.String? eventType,
    $core.String? payloadJson,
    $core.String? userId,
    $core.String? groupId,
  }) {
    final result = EmitEventRequest._();
    if (appId != null) result.appId = appId;
    if (eventType != null) result.eventType = eventType;
    if (payloadJson != null) result.payloadJson = payloadJson;
    if (userId != null) result.userId = userId;
    if (groupId != null) result.groupId = groupId;
    return result;
  }

  EmitEventRequest._();

  factory EmitEventRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmitEventRequest()..mergeFromBuffer(data, registry);
  factory EmitEventRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmitEventRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmitEventRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: EmitEventRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'eventType')
    ..aOS(3, _omitFieldNames ? '' : 'payloadJson')
    ..aOS(4, _omitFieldNames ? '' : 'userId')
    ..aOS(5, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmitEventRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmitEventRequest copyWith(void Function(EmitEventRequest) updates) =>
      super.copyWith((message) => updates(message as EmitEventRequest))
          as EmitEventRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmitEventRequest() / EmitEventRequest.new instead')
  static EmitEventRequest create() => EmitEventRequest._();
  static $pb.GeneratedMessage $_createMessage() => EmitEventRequest._();
  @$core.override
  EmitEventRequest createEmptyInstance() => EmitEventRequest._();
  @$core.pragma('dart2js:noInline')
  static EmitEventRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmitEventRequest>(
          EmitEventRequest.$_createMessage);
  static EmitEventRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get eventType => $_getSZ(1);
  @$pb.TagNumber(2)
  set eventType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEventType() => $_has(1);
  @$pb.TagNumber(2)
  void clearEventType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get payloadJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set payloadJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPayloadJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayloadJson() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get userId => $_getSZ(3);
  @$pb.TagNumber(4)
  set userId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUserId() => $_has(3);
  @$pb.TagNumber(4)
  void clearUserId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get groupId => $_getSZ(4);
  @$pb.TagNumber(5)
  set groupId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGroupId() => $_has(4);
  @$pb.TagNumber(5)
  void clearGroupId() => $_clearField(5);
}

class EmitEventResponse extends $pb.GeneratedMessage {
  factory EmitEventResponse({
    $core.String? eventId,
    $core.int? matchedRules,
  }) {
    final result = EmitEventResponse._();
    if (eventId != null) result.eventId = eventId;
    if (matchedRules != null) result.matchedRules = matchedRules;
    return result;
  }

  EmitEventResponse._();

  factory EmitEventResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmitEventResponse()..mergeFromBuffer(data, registry);
  factory EmitEventResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmitEventResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmitEventResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: EmitEventResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..aI(2, _omitFieldNames ? '' : 'matchedRules',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmitEventResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmitEventResponse copyWith(void Function(EmitEventResponse) updates) =>
      super.copyWith((message) => updates(message as EmitEventResponse))
          as EmitEventResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmitEventResponse() / EmitEventResponse.new instead')
  static EmitEventResponse create() => EmitEventResponse._();
  static $pb.GeneratedMessage $_createMessage() => EmitEventResponse._();
  @$core.override
  EmitEventResponse createEmptyInstance() => EmitEventResponse._();
  @$core.pragma('dart2js:noInline')
  static EmitEventResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmitEventResponse>(
          EmitEventResponse.$_createMessage);
  static EmitEventResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get matchedRules => $_getIZ(1);
  @$pb.TagNumber(2)
  set matchedRules($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMatchedRules() => $_has(1);
  @$pb.TagNumber(2)
  void clearMatchedRules() => $_clearField(2);
}

class ListMyRulesRequest extends $pb.GeneratedMessage {
  factory ListMyRulesRequest({
    $core.String? sourceAppId,
  }) {
    final result = ListMyRulesRequest._();
    if (sourceAppId != null) result.sourceAppId = sourceAppId;
    return result;
  }

  ListMyRulesRequest._();

  factory ListMyRulesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyRulesRequest()..mergeFromBuffer(data, registry);
  factory ListMyRulesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyRulesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyRulesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ListMyRulesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceAppId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyRulesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyRulesRequest copyWith(void Function(ListMyRulesRequest) updates) =>
      super.copyWith((message) => updates(message as ListMyRulesRequest))
          as ListMyRulesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListMyRulesRequest() / ListMyRulesRequest.new instead')
  static ListMyRulesRequest create() => ListMyRulesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListMyRulesRequest._();
  @$core.override
  ListMyRulesRequest createEmptyInstance() => ListMyRulesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListMyRulesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyRulesRequest>(
          ListMyRulesRequest.$_createMessage);
  static ListMyRulesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceAppId => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceAppId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceAppId() => $_clearField(1);
}

class ListMyRulesResponse extends $pb.GeneratedMessage {
  factory ListMyRulesResponse({
    $core.Iterable<AutomationRule>? rules,
  }) {
    final result = ListMyRulesResponse._();
    if (rules != null) result.rules.addAll(rules);
    return result;
  }

  ListMyRulesResponse._();

  factory ListMyRulesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyRulesResponse()..mergeFromBuffer(data, registry);
  factory ListMyRulesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListMyRulesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListMyRulesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ListMyRulesResponse.$_createMessage)
    ..pPM<AutomationRule>(1, _omitFieldNames ? '' : 'rules',
        subBuilder: AutomationRule.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyRulesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListMyRulesResponse copyWith(void Function(ListMyRulesResponse) updates) =>
      super.copyWith((message) => updates(message as ListMyRulesResponse))
          as ListMyRulesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ListMyRulesResponse() / ListMyRulesResponse.new instead')
  static ListMyRulesResponse create() => ListMyRulesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListMyRulesResponse._();
  @$core.override
  ListMyRulesResponse createEmptyInstance() => ListMyRulesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListMyRulesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListMyRulesResponse>(
          ListMyRulesResponse.$_createMessage);
  static ListMyRulesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AutomationRule> get rules => $_getList(0);
}

class UpsertRuleRequest extends $pb.GeneratedMessage {
  factory UpsertRuleRequest({
    AutomationRule? rule,
  }) {
    final result = UpsertRuleRequest._();
    if (rule != null) result.rule = rule;
    return result;
  }

  UpsertRuleRequest._();

  factory UpsertRuleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertRuleRequest()..mergeFromBuffer(data, registry);
  factory UpsertRuleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertRuleRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertRuleRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: UpsertRuleRequest.$_createMessage)
    ..aOM<AutomationRule>(1, _omitFieldNames ? '' : 'rule',
        subBuilder: AutomationRule.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertRuleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertRuleRequest copyWith(void Function(UpsertRuleRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertRuleRequest))
          as UpsertRuleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpsertRuleRequest() / UpsertRuleRequest.new instead')
  static UpsertRuleRequest create() => UpsertRuleRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpsertRuleRequest._();
  @$core.override
  UpsertRuleRequest createEmptyInstance() => UpsertRuleRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertRuleRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpsertRuleRequest>(
          UpsertRuleRequest.$_createMessage);
  static UpsertRuleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRule get rule => $_getN(0);
  @$pb.TagNumber(1)
  set rule(AutomationRule value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRule() => $_has(0);
  @$pb.TagNumber(1)
  void clearRule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationRule ensureRule() => $_ensure(0);
}

class UpsertRuleResponse extends $pb.GeneratedMessage {
  factory UpsertRuleResponse({
    AutomationRule? rule,
  }) {
    final result = UpsertRuleResponse._();
    if (rule != null) result.rule = rule;
    return result;
  }

  UpsertRuleResponse._();

  factory UpsertRuleResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertRuleResponse()..mergeFromBuffer(data, registry);
  factory UpsertRuleResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertRuleResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertRuleResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: UpsertRuleResponse.$_createMessage)
    ..aOM<AutomationRule>(1, _omitFieldNames ? '' : 'rule',
        subBuilder: AutomationRule.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertRuleResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertRuleResponse copyWith(void Function(UpsertRuleResponse) updates) =>
      super.copyWith((message) => updates(message as UpsertRuleResponse))
          as UpsertRuleResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpsertRuleResponse() / UpsertRuleResponse.new instead')
  static UpsertRuleResponse create() => UpsertRuleResponse._();
  static $pb.GeneratedMessage $_createMessage() => UpsertRuleResponse._();
  @$core.override
  UpsertRuleResponse createEmptyInstance() => UpsertRuleResponse._();
  @$core.pragma('dart2js:noInline')
  static UpsertRuleResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertRuleResponse>(
          UpsertRuleResponse.$_createMessage);
  static UpsertRuleResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AutomationRule get rule => $_getN(0);
  @$pb.TagNumber(1)
  set rule(AutomationRule value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRule() => $_has(0);
  @$pb.TagNumber(1)
  void clearRule() => $_clearField(1);
  @$pb.TagNumber(1)
  AutomationRule ensureRule() => $_ensure(0);
}

class ResolveFileHandlerRequest extends $pb.GeneratedMessage {
  factory ResolveFileHandlerRequest({
    $core.String? filename,
    $core.String? mimeType,
  }) {
    final result = ResolveFileHandlerRequest._();
    if (filename != null) result.filename = filename;
    if (mimeType != null) result.mimeType = mimeType;
    return result;
  }

  ResolveFileHandlerRequest._();

  factory ResolveFileHandlerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveFileHandlerRequest()..mergeFromBuffer(data, registry);
  factory ResolveFileHandlerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveFileHandlerRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveFileHandlerRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ResolveFileHandlerRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'filename')
    ..aOS(2, _omitFieldNames ? '' : 'mimeType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFileHandlerRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFileHandlerRequest copyWith(
          void Function(ResolveFileHandlerRequest) updates) =>
      super.copyWith((message) => updates(message as ResolveFileHandlerRequest))
          as ResolveFileHandlerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolveFileHandlerRequest() / ResolveFileHandlerRequest.new instead')
  static ResolveFileHandlerRequest create() => ResolveFileHandlerRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolveFileHandlerRequest._();
  @$core.override
  ResolveFileHandlerRequest createEmptyInstance() =>
      ResolveFileHandlerRequest._();
  @$core.pragma('dart2js:noInline')
  static ResolveFileHandlerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveFileHandlerRequest>(
          ResolveFileHandlerRequest.$_createMessage);
  static ResolveFileHandlerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get filename => $_getSZ(0);
  @$pb.TagNumber(1)
  set filename($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFilename() => $_has(0);
  @$pb.TagNumber(1)
  void clearFilename() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mimeType => $_getSZ(1);
  @$pb.TagNumber(2)
  set mimeType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMimeType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMimeType() => $_clearField(2);
}

class ResolveFileHandlerResponse extends $pb.GeneratedMessage {
  factory ResolveFileHandlerResponse({
    $core.Iterable<ResolvedFileHandler>? handlers,
  }) {
    final result = ResolveFileHandlerResponse._();
    if (handlers != null) result.handlers.addAll(handlers);
    return result;
  }

  ResolveFileHandlerResponse._();

  factory ResolveFileHandlerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveFileHandlerResponse()..mergeFromBuffer(data, registry);
  factory ResolveFileHandlerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveFileHandlerResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveFileHandlerResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.ecosystem.v1'),
      createEmptyInstance: ResolveFileHandlerResponse.$_createMessage)
    ..pPM<ResolvedFileHandler>(1, _omitFieldNames ? '' : 'handlers',
        subBuilder: ResolvedFileHandler.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFileHandlerResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFileHandlerResponse copyWith(
          void Function(ResolveFileHandlerResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ResolveFileHandlerResponse))
          as ResolveFileHandlerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ResolveFileHandlerResponse() / ResolveFileHandlerResponse.new instead')
  static ResolveFileHandlerResponse create() => ResolveFileHandlerResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ResolveFileHandlerResponse._();
  @$core.override
  ResolveFileHandlerResponse createEmptyInstance() =>
      ResolveFileHandlerResponse._();
  @$core.pragma('dart2js:noInline')
  static ResolveFileHandlerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveFileHandlerResponse>(
          ResolveFileHandlerResponse.$_createMessage);
  static ResolveFileHandlerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ResolvedFileHandler> get handlers => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
