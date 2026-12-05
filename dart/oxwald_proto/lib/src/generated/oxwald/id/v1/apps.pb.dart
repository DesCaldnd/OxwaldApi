// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/apps.proto.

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

import 'auth.pbenum.dart' as $2;
import 'devices.pbenum.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Supported file extension and MIME type handler declared by an application.
class FileHandler extends $pb.GeneratedMessage {
  factory FileHandler({
    $core.Iterable<$core.String>? extensions,
    $core.Iterable<$core.String>? mimeTypes,
    $core.String? actionId,
    $core.String? label,
  }) {
    final result = FileHandler._();
    if (extensions != null) result.extensions.addAll(extensions);
    if (mimeTypes != null) result.mimeTypes.addAll(mimeTypes);
    if (actionId != null) result.actionId = actionId;
    if (label != null) result.label = label;
    return result;
  }

  FileHandler._();

  factory FileHandler.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FileHandler()..mergeFromBuffer(data, registry);
  factory FileHandler.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FileHandler()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FileHandler',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: FileHandler.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'extensions')
    ..pPS(2, _omitFieldNames ? '' : 'mimeTypes')
    ..aOS(3, _omitFieldNames ? '' : 'actionId')
    ..aOS(4, _omitFieldNames ? '' : 'label')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FileHandler clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FileHandler copyWith(void Function(FileHandler) updates) =>
      super.copyWith((message) => updates(message as FileHandler))
          as FileHandler;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FileHandler() / FileHandler.new instead')
  static FileHandler create() => FileHandler._();
  static $pb.GeneratedMessage $_createMessage() => FileHandler._();
  @$core.override
  FileHandler createEmptyInstance() => FileHandler._();
  @$core.pragma('dart2js:noInline')
  static FileHandler getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FileHandler>(
          FileHandler.$_createMessage);
  static FileHandler? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get extensions => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get mimeTypes => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get actionId => $_getSZ(2);
  @$pb.TagNumber(3)
  set actionId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActionId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActionId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get label => $_getSZ(3);
  @$pb.TagNumber(4)
  set label($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearLabel() => $_clearField(4);
}

/// Outbound event type emitted by an application on the Event -> Action bus.
class EventDescriptor extends $pb.GeneratedMessage {
  factory EventDescriptor({
    $core.String? eventType,
    $core.String? description,
    $core.String? payloadSchemaJson,
  }) {
    final result = EventDescriptor._();
    if (eventType != null) result.eventType = eventType;
    if (description != null) result.description = description;
    if (payloadSchemaJson != null) result.payloadSchemaJson = payloadSchemaJson;
    return result;
  }

  EventDescriptor._();

  factory EventDescriptor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EventDescriptor()..mergeFromBuffer(data, registry);
  factory EventDescriptor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EventDescriptor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EventDescriptor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: EventDescriptor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'eventType')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOS(3, _omitFieldNames ? '' : 'payloadSchemaJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EventDescriptor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EventDescriptor copyWith(void Function(EventDescriptor) updates) =>
      super.copyWith((message) => updates(message as EventDescriptor))
          as EventDescriptor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EventDescriptor() / EventDescriptor.new instead')
  static EventDescriptor create() => EventDescriptor._();
  static $pb.GeneratedMessage $_createMessage() => EventDescriptor._();
  @$core.override
  EventDescriptor createEmptyInstance() => EventDescriptor._();
  @$core.pragma('dart2js:noInline')
  static EventDescriptor getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EventDescriptor>(
          EventDescriptor.$_createMessage);
  static EventDescriptor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get eventType => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEventType() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get payloadSchemaJson => $_getSZ(2);
  @$pb.TagNumber(3)
  set payloadSchemaJson($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPayloadSchemaJson() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayloadSchemaJson() => $_clearField(3);
}

/// Inbound action supported by an application.
class ActionDescriptor extends $pb.GeneratedMessage {
  factory ActionDescriptor({
    $core.String? actionId,
    $core.String? title,
    $core.String? description,
    $core.String? payloadSchemaJson,
  }) {
    final result = ActionDescriptor._();
    if (actionId != null) result.actionId = actionId;
    if (title != null) result.title = title;
    if (description != null) result.description = description;
    if (payloadSchemaJson != null) result.payloadSchemaJson = payloadSchemaJson;
    return result;
  }

  ActionDescriptor._();

  factory ActionDescriptor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ActionDescriptor()..mergeFromBuffer(data, registry);
  factory ActionDescriptor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ActionDescriptor()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ActionDescriptor',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ActionDescriptor.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'actionId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aOS(4, _omitFieldNames ? '' : 'payloadSchemaJson')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActionDescriptor clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActionDescriptor copyWith(void Function(ActionDescriptor) updates) =>
      super.copyWith((message) => updates(message as ActionDescriptor))
          as ActionDescriptor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ActionDescriptor() / ActionDescriptor.new instead')
  static ActionDescriptor create() => ActionDescriptor._();
  static $pb.GeneratedMessage $_createMessage() => ActionDescriptor._();
  @$core.override
  ActionDescriptor createEmptyInstance() => ActionDescriptor._();
  @$core.pragma('dart2js:noInline')
  static ActionDescriptor getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ActionDescriptor>(
          ActionDescriptor.$_createMessage);
  static ActionDescriptor? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get actionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set actionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearActionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get payloadSchemaJson => $_getSZ(3);
  @$pb.TagNumber(4)
  set payloadSchemaJson($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPayloadSchemaJson() => $_has(3);
  @$pb.TagNumber(4)
  void clearPayloadSchemaJson() => $_clearField(4);
}

/// Metric display descriptor for universal Pulse dashboard rendering.
class PulseMetricDisplay extends $pb.GeneratedMessage {
  factory PulseMetricDisplay({
    $core.String? metricKey,
    $core.String? title,
    $core.String? unit,
    $core.String? chartType,
  }) {
    final result = PulseMetricDisplay._();
    if (metricKey != null) result.metricKey = metricKey;
    if (title != null) result.title = title;
    if (unit != null) result.unit = unit;
    if (chartType != null) result.chartType = chartType;
    return result;
  }

  PulseMetricDisplay._();

  factory PulseMetricDisplay.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PulseMetricDisplay()..mergeFromBuffer(data, registry);
  factory PulseMetricDisplay.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PulseMetricDisplay()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PulseMetricDisplay',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PulseMetricDisplay.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'metricKey')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'unit')
    ..aOS(4, _omitFieldNames ? '' : 'chartType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PulseMetricDisplay clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PulseMetricDisplay copyWith(void Function(PulseMetricDisplay) updates) =>
      super.copyWith((message) => updates(message as PulseMetricDisplay))
          as PulseMetricDisplay;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PulseMetricDisplay() / PulseMetricDisplay.new instead')
  static PulseMetricDisplay create() => PulseMetricDisplay._();
  static $pb.GeneratedMessage $_createMessage() => PulseMetricDisplay._();
  @$core.override
  PulseMetricDisplay createEmptyInstance() => PulseMetricDisplay._();
  @$core.pragma('dart2js:noInline')
  static PulseMetricDisplay getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PulseMetricDisplay>(
          PulseMetricDisplay.$_createMessage);
  static PulseMetricDisplay? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get metricKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set metricKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMetricKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetricKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get unit => $_getSZ(2);
  @$pb.TagNumber(3)
  set unit($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnit() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnit() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get chartType => $_getSZ(3);
  @$pb.TagNumber(4)
  set chartType($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasChartType() => $_has(3);
  @$pb.TagNumber(4)
  void clearChartType() => $_clearField(4);
}

/// Declarative Pulse summary specification for an application.
class PulseViewSpec extends $pb.GeneratedMessage {
  factory PulseViewSpec({
    $core.Iterable<PulseMetricDisplay>? primaryMetrics,
    $core.String? summaryTemplate,
  }) {
    final result = PulseViewSpec._();
    if (primaryMetrics != null) result.primaryMetrics.addAll(primaryMetrics);
    if (summaryTemplate != null) result.summaryTemplate = summaryTemplate;
    return result;
  }

  PulseViewSpec._();

  factory PulseViewSpec.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PulseViewSpec()..mergeFromBuffer(data, registry);
  factory PulseViewSpec.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PulseViewSpec()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PulseViewSpec',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PulseViewSpec.$_createMessage)
    ..pPM<PulseMetricDisplay>(1, _omitFieldNames ? '' : 'primaryMetrics',
        subBuilder: PulseMetricDisplay.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'summaryTemplate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PulseViewSpec clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PulseViewSpec copyWith(void Function(PulseViewSpec) updates) =>
      super.copyWith((message) => updates(message as PulseViewSpec))
          as PulseViewSpec;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PulseViewSpec() / PulseViewSpec.new instead')
  static PulseViewSpec create() => PulseViewSpec._();
  static $pb.GeneratedMessage $_createMessage() => PulseViewSpec._();
  @$core.override
  PulseViewSpec createEmptyInstance() => PulseViewSpec._();
  @$core.pragma('dart2js:noInline')
  static PulseViewSpec getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PulseViewSpec>(
          PulseViewSpec.$_createMessage);
  static PulseViewSpec? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PulseMetricDisplay> get primaryMetrics => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get summaryTemplate => $_getSZ(1);
  @$pb.TagNumber(2)
  set summaryTemplate($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSummaryTemplate() => $_has(1);
  @$pb.TagNumber(2)
  void clearSummaryTemplate() => $_clearField(2);
}

/// Declarative application manifest used for launcher, routing, and Pulse display.
class AppManifest extends $pb.GeneratedMessage {
  factory AppManifest({
    $core.String? appId,
    $2.AppTier? tier,
    $core.String? name,
    $core.String? description,
    $core.String? accentHex,
    $core.String? iconUrl,
    $core.Iterable<$3.DevicePlatform>? platforms,
    $core.String? androidPackage,
    $core.String? uriScheme,
    $core.String? desktopEntryId,
    $core.Iterable<FileHandler>? fileHandlers,
    $core.Iterable<EventDescriptor>? emittedEvents,
    $core.Iterable<ActionDescriptor>? supportedActions,
    PulseViewSpec? pulseViewSpec,
    $1.Timestamp? updatedAt,
  }) {
    final result = AppManifest._();
    if (appId != null) result.appId = appId;
    if (tier != null) result.tier = tier;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (accentHex != null) result.accentHex = accentHex;
    if (iconUrl != null) result.iconUrl = iconUrl;
    if (platforms != null) result.platforms.addAll(platforms);
    if (androidPackage != null) result.androidPackage = androidPackage;
    if (uriScheme != null) result.uriScheme = uriScheme;
    if (desktopEntryId != null) result.desktopEntryId = desktopEntryId;
    if (fileHandlers != null) result.fileHandlers.addAll(fileHandlers);
    if (emittedEvents != null) result.emittedEvents.addAll(emittedEvents);
    if (supportedActions != null)
      result.supportedActions.addAll(supportedActions);
    if (pulseViewSpec != null) result.pulseViewSpec = pulseViewSpec;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  AppManifest._();

  factory AppManifest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppManifest()..mergeFromBuffer(data, registry);
  factory AppManifest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppManifest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppManifest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: AppManifest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aE<$2.AppTier>(2, _omitFieldNames ? '' : 'tier',
        enumValues: $2.AppTier.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOS(5, _omitFieldNames ? '' : 'accentHex')
    ..aOS(6, _omitFieldNames ? '' : 'iconUrl')
    ..pc<$3.DevicePlatform>(
        7, _omitFieldNames ? '' : 'platforms', $pb.PbFieldType.KE,
        valueOf: $3.DevicePlatform.valueOf,
        enumValues: $3.DevicePlatform.values,
        defaultEnumValue: $3.DevicePlatform.DEVICE_PLATFORM_UNSPECIFIED)
    ..aOS(8, _omitFieldNames ? '' : 'androidPackage')
    ..aOS(9, _omitFieldNames ? '' : 'uriScheme')
    ..aOS(10, _omitFieldNames ? '' : 'desktopEntryId')
    ..pPM<FileHandler>(11, _omitFieldNames ? '' : 'fileHandlers',
        subBuilder: FileHandler.$_createMessage)
    ..pPM<EventDescriptor>(12, _omitFieldNames ? '' : 'emittedEvents',
        subBuilder: EventDescriptor.$_createMessage)
    ..pPM<ActionDescriptor>(13, _omitFieldNames ? '' : 'supportedActions',
        subBuilder: ActionDescriptor.$_createMessage)
    ..aOM<PulseViewSpec>(14, _omitFieldNames ? '' : 'pulseViewSpec',
        subBuilder: PulseViewSpec.$_createMessage)
    ..aOM<$1.Timestamp>(15, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppManifest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppManifest copyWith(void Function(AppManifest) updates) =>
      super.copyWith((message) => updates(message as AppManifest))
          as AppManifest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppManifest() / AppManifest.new instead')
  static AppManifest create() => AppManifest._();
  static $pb.GeneratedMessage $_createMessage() => AppManifest._();
  @$core.override
  AppManifest createEmptyInstance() => AppManifest._();
  @$core.pragma('dart2js:noInline')
  static AppManifest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppManifest>(
          AppManifest.$_createMessage);
  static AppManifest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.AppTier get tier => $_getN(1);
  @$pb.TagNumber(2)
  set tier($2.AppTier value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTier() => $_has(1);
  @$pb.TagNumber(2)
  void clearTier() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get accentHex => $_getSZ(4);
  @$pb.TagNumber(5)
  set accentHex($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAccentHex() => $_has(4);
  @$pb.TagNumber(5)
  void clearAccentHex() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get iconUrl => $_getSZ(5);
  @$pb.TagNumber(6)
  set iconUrl($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIconUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearIconUrl() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$3.DevicePlatform> get platforms => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get androidPackage => $_getSZ(7);
  @$pb.TagNumber(8)
  set androidPackage($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAndroidPackage() => $_has(7);
  @$pb.TagNumber(8)
  void clearAndroidPackage() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get uriScheme => $_getSZ(8);
  @$pb.TagNumber(9)
  set uriScheme($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasUriScheme() => $_has(8);
  @$pb.TagNumber(9)
  void clearUriScheme() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get desktopEntryId => $_getSZ(9);
  @$pb.TagNumber(10)
  set desktopEntryId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDesktopEntryId() => $_has(9);
  @$pb.TagNumber(10)
  void clearDesktopEntryId() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<FileHandler> get fileHandlers => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<EventDescriptor> get emittedEvents => $_getList(11);

  @$pb.TagNumber(13)
  $pb.PbList<ActionDescriptor> get supportedActions => $_getList(12);

  @$pb.TagNumber(14)
  PulseViewSpec get pulseViewSpec => $_getN(13);
  @$pb.TagNumber(14)
  set pulseViewSpec(PulseViewSpec value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasPulseViewSpec() => $_has(13);
  @$pb.TagNumber(14)
  void clearPulseViewSpec() => $_clearField(14);
  @$pb.TagNumber(14)
  PulseViewSpec ensurePulseViewSpec() => $_ensure(13);

  @$pb.TagNumber(15)
  $1.Timestamp get updatedAt => $_getN(14);
  @$pb.TagNumber(15)
  set updatedAt($1.Timestamp value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasUpdatedAt() => $_has(14);
  @$pb.TagNumber(15)
  void clearUpdatedAt() => $_clearField(15);
  @$pb.TagNumber(15)
  $1.Timestamp ensureUpdatedAt() => $_ensure(14);
}

/// Signed release artifact metadata for an application and platform.
class AppRelease extends $pb.GeneratedMessage {
  factory AppRelease({
    $core.String? appId,
    $3.DevicePlatform? platform,
    $core.String? version,
    $fixnum.Int64? buildNumber,
    $core.String? downloadUrl,
    $core.String? sha256,
    $core.List<$core.int>? signatureEd25519,
    $core.String? changelog,
    $1.Timestamp? publishedAt,
  }) {
    final result = AppRelease._();
    if (appId != null) result.appId = appId;
    if (platform != null) result.platform = platform;
    if (version != null) result.version = version;
    if (buildNumber != null) result.buildNumber = buildNumber;
    if (downloadUrl != null) result.downloadUrl = downloadUrl;
    if (sha256 != null) result.sha256 = sha256;
    if (signatureEd25519 != null) result.signatureEd25519 = signatureEd25519;
    if (changelog != null) result.changelog = changelog;
    if (publishedAt != null) result.publishedAt = publishedAt;
    return result;
  }

  AppRelease._();

  factory AppRelease.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppRelease()..mergeFromBuffer(data, registry);
  factory AppRelease.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppRelease()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppRelease',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: AppRelease.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aE<$3.DevicePlatform>(2, _omitFieldNames ? '' : 'platform',
        enumValues: $3.DevicePlatform.values)
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..aInt64(4, _omitFieldNames ? '' : 'buildNumber')
    ..aOS(5, _omitFieldNames ? '' : 'downloadUrl')
    ..aOS(6, _omitFieldNames ? '' : 'sha256')
    ..a<$core.List<$core.int>>(
        7, _omitFieldNames ? '' : 'signatureEd25519', $pb.PbFieldType.OY)
    ..aOS(8, _omitFieldNames ? '' : 'changelog')
    ..aOM<$1.Timestamp>(9, _omitFieldNames ? '' : 'publishedAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppRelease clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppRelease copyWith(void Function(AppRelease) updates) =>
      super.copyWith((message) => updates(message as AppRelease)) as AppRelease;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppRelease() / AppRelease.new instead')
  static AppRelease create() => AppRelease._();
  static $pb.GeneratedMessage $_createMessage() => AppRelease._();
  @$core.override
  AppRelease createEmptyInstance() => AppRelease._();
  @$core.pragma('dart2js:noInline')
  static AppRelease getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppRelease>(AppRelease.$_createMessage);
  static AppRelease? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.DevicePlatform get platform => $_getN(1);
  @$pb.TagNumber(2)
  set platform($3.DevicePlatform value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get buildNumber => $_getI64(3);
  @$pb.TagNumber(4)
  set buildNumber($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBuildNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearBuildNumber() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get downloadUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set downloadUrl($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDownloadUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearDownloadUrl() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get sha256 => $_getSZ(5);
  @$pb.TagNumber(6)
  set sha256($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSha256() => $_has(5);
  @$pb.TagNumber(6)
  void clearSha256() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.List<$core.int> get signatureEd25519 => $_getN(6);
  @$pb.TagNumber(7)
  set signatureEd25519($core.List<$core.int> value) => $_setBytes(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSignatureEd25519() => $_has(6);
  @$pb.TagNumber(7)
  void clearSignatureEd25519() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get changelog => $_getSZ(7);
  @$pb.TagNumber(8)
  set changelog($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasChangelog() => $_has(7);
  @$pb.TagNumber(8)
  void clearChangelog() => $_clearField(8);

  @$pb.TagNumber(9)
  $1.Timestamp get publishedAt => $_getN(8);
  @$pb.TagNumber(9)
  set publishedAt($1.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasPublishedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearPublishedAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Timestamp ensurePublishedAt() => $_ensure(8);
}

class ListAppsRequest extends $pb.GeneratedMessage {
  factory ListAppsRequest({
    $2.AppTier? tierFilter,
    $3.DevicePlatform? platformFilter,
  }) {
    final result = ListAppsRequest._();
    if (tierFilter != null) result.tierFilter = tierFilter;
    if (platformFilter != null) result.platformFilter = platformFilter;
    return result;
  }

  ListAppsRequest._();

  factory ListAppsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAppsRequest()..mergeFromBuffer(data, registry);
  factory ListAppsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAppsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAppsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ListAppsRequest.$_createMessage)
    ..aE<$2.AppTier>(1, _omitFieldNames ? '' : 'tierFilter',
        enumValues: $2.AppTier.values)
    ..aE<$3.DevicePlatform>(2, _omitFieldNames ? '' : 'platformFilter',
        enumValues: $3.DevicePlatform.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAppsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAppsRequest copyWith(void Function(ListAppsRequest) updates) =>
      super.copyWith((message) => updates(message as ListAppsRequest))
          as ListAppsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListAppsRequest() / ListAppsRequest.new instead')
  static ListAppsRequest create() => ListAppsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListAppsRequest._();
  @$core.override
  ListAppsRequest createEmptyInstance() => ListAppsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListAppsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListAppsRequest>(
          ListAppsRequest.$_createMessage);
  static ListAppsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $2.AppTier get tierFilter => $_getN(0);
  @$pb.TagNumber(1)
  set tierFilter($2.AppTier value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTierFilter() => $_has(0);
  @$pb.TagNumber(1)
  void clearTierFilter() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.DevicePlatform get platformFilter => $_getN(1);
  @$pb.TagNumber(2)
  set platformFilter($3.DevicePlatform value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPlatformFilter() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatformFilter() => $_clearField(2);
}

class ListAppsResponse extends $pb.GeneratedMessage {
  factory ListAppsResponse({
    $core.Iterable<AppManifest>? apps,
  }) {
    final result = ListAppsResponse._();
    if (apps != null) result.apps.addAll(apps);
    return result;
  }

  ListAppsResponse._();

  factory ListAppsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAppsResponse()..mergeFromBuffer(data, registry);
  factory ListAppsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAppsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAppsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: ListAppsResponse.$_createMessage)
    ..pPM<AppManifest>(1, _omitFieldNames ? '' : 'apps',
        subBuilder: AppManifest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAppsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAppsResponse copyWith(void Function(ListAppsResponse) updates) =>
      super.copyWith((message) => updates(message as ListAppsResponse))
          as ListAppsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListAppsResponse() / ListAppsResponse.new instead')
  static ListAppsResponse create() => ListAppsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListAppsResponse._();
  @$core.override
  ListAppsResponse createEmptyInstance() => ListAppsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListAppsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListAppsResponse>(
          ListAppsResponse.$_createMessage);
  static ListAppsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AppManifest> get apps => $_getList(0);
}

class GetAppManifestRequest extends $pb.GeneratedMessage {
  factory GetAppManifestRequest({
    $core.String? appId,
  }) {
    final result = GetAppManifestRequest._();
    if (appId != null) result.appId = appId;
    return result;
  }

  GetAppManifestRequest._();

  factory GetAppManifestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAppManifestRequest()..mergeFromBuffer(data, registry);
  factory GetAppManifestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAppManifestRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAppManifestRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GetAppManifestRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAppManifestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAppManifestRequest copyWith(
          void Function(GetAppManifestRequest) updates) =>
      super.copyWith((message) => updates(message as GetAppManifestRequest))
          as GetAppManifestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAppManifestRequest() / GetAppManifestRequest.new instead')
  static GetAppManifestRequest create() => GetAppManifestRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetAppManifestRequest._();
  @$core.override
  GetAppManifestRequest createEmptyInstance() => GetAppManifestRequest._();
  @$core.pragma('dart2js:noInline')
  static GetAppManifestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAppManifestRequest>(
          GetAppManifestRequest.$_createMessage);
  static GetAppManifestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);
}

class GetAppManifestResponse extends $pb.GeneratedMessage {
  factory GetAppManifestResponse({
    AppManifest? manifest,
  }) {
    final result = GetAppManifestResponse._();
    if (manifest != null) result.manifest = manifest;
    return result;
  }

  GetAppManifestResponse._();

  factory GetAppManifestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAppManifestResponse()..mergeFromBuffer(data, registry);
  factory GetAppManifestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAppManifestResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAppManifestResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: GetAppManifestResponse.$_createMessage)
    ..aOM<AppManifest>(1, _omitFieldNames ? '' : 'manifest',
        subBuilder: AppManifest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAppManifestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAppManifestResponse copyWith(
          void Function(GetAppManifestResponse) updates) =>
      super.copyWith((message) => updates(message as GetAppManifestResponse))
          as GetAppManifestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAppManifestResponse() / GetAppManifestResponse.new instead')
  static GetAppManifestResponse create() => GetAppManifestResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetAppManifestResponse._();
  @$core.override
  GetAppManifestResponse createEmptyInstance() => GetAppManifestResponse._();
  @$core.pragma('dart2js:noInline')
  static GetAppManifestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAppManifestResponse>(
          GetAppManifestResponse.$_createMessage);
  static GetAppManifestResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AppManifest get manifest => $_getN(0);
  @$pb.TagNumber(1)
  set manifest(AppManifest value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasManifest() => $_has(0);
  @$pb.TagNumber(1)
  void clearManifest() => $_clearField(1);
  @$pb.TagNumber(1)
  AppManifest ensureManifest() => $_ensure(0);
}

class InstalledAppVersion extends $pb.GeneratedMessage {
  factory InstalledAppVersion({
    $core.String? appId,
    $3.DevicePlatform? platform,
    $fixnum.Int64? currentBuildNumber,
  }) {
    final result = InstalledAppVersion._();
    if (appId != null) result.appId = appId;
    if (platform != null) result.platform = platform;
    if (currentBuildNumber != null)
      result.currentBuildNumber = currentBuildNumber;
    return result;
  }

  InstalledAppVersion._();

  factory InstalledAppVersion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstalledAppVersion()..mergeFromBuffer(data, registry);
  factory InstalledAppVersion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InstalledAppVersion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InstalledAppVersion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: InstalledAppVersion.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aE<$3.DevicePlatform>(2, _omitFieldNames ? '' : 'platform',
        enumValues: $3.DevicePlatform.values)
    ..aInt64(3, _omitFieldNames ? '' : 'currentBuildNumber')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstalledAppVersion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InstalledAppVersion copyWith(void Function(InstalledAppVersion) updates) =>
      super.copyWith((message) => updates(message as InstalledAppVersion))
          as InstalledAppVersion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use InstalledAppVersion() / InstalledAppVersion.new instead')
  static InstalledAppVersion create() => InstalledAppVersion._();
  static $pb.GeneratedMessage $_createMessage() => InstalledAppVersion._();
  @$core.override
  InstalledAppVersion createEmptyInstance() => InstalledAppVersion._();
  @$core.pragma('dart2js:noInline')
  static InstalledAppVersion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InstalledAppVersion>(
          InstalledAppVersion.$_createMessage);
  static InstalledAppVersion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.DevicePlatform get platform => $_getN(1);
  @$pb.TagNumber(2)
  set platform($3.DevicePlatform value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get currentBuildNumber => $_getI64(2);
  @$pb.TagNumber(3)
  set currentBuildNumber($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrentBuildNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrentBuildNumber() => $_clearField(3);
}

class CheckUpdatesRequest extends $pb.GeneratedMessage {
  factory CheckUpdatesRequest({
    $core.Iterable<InstalledAppVersion>? installed,
  }) {
    final result = CheckUpdatesRequest._();
    if (installed != null) result.installed.addAll(installed);
    return result;
  }

  CheckUpdatesRequest._();

  factory CheckUpdatesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckUpdatesRequest()..mergeFromBuffer(data, registry);
  factory CheckUpdatesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckUpdatesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckUpdatesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CheckUpdatesRequest.$_createMessage)
    ..pPM<InstalledAppVersion>(1, _omitFieldNames ? '' : 'installed',
        subBuilder: InstalledAppVersion.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckUpdatesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckUpdatesRequest copyWith(void Function(CheckUpdatesRequest) updates) =>
      super.copyWith((message) => updates(message as CheckUpdatesRequest))
          as CheckUpdatesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CheckUpdatesRequest() / CheckUpdatesRequest.new instead')
  static CheckUpdatesRequest create() => CheckUpdatesRequest._();
  static $pb.GeneratedMessage $_createMessage() => CheckUpdatesRequest._();
  @$core.override
  CheckUpdatesRequest createEmptyInstance() => CheckUpdatesRequest._();
  @$core.pragma('dart2js:noInline')
  static CheckUpdatesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckUpdatesRequest>(
          CheckUpdatesRequest.$_createMessage);
  static CheckUpdatesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<InstalledAppVersion> get installed => $_getList(0);
}

class CheckUpdatesResponse extends $pb.GeneratedMessage {
  factory CheckUpdatesResponse({
    $core.Iterable<AppRelease>? availableUpdates,
  }) {
    final result = CheckUpdatesResponse._();
    if (availableUpdates != null)
      result.availableUpdates.addAll(availableUpdates);
    return result;
  }

  CheckUpdatesResponse._();

  factory CheckUpdatesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckUpdatesResponse()..mergeFromBuffer(data, registry);
  factory CheckUpdatesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CheckUpdatesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckUpdatesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: CheckUpdatesResponse.$_createMessage)
    ..pPM<AppRelease>(1, _omitFieldNames ? '' : 'availableUpdates',
        subBuilder: AppRelease.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckUpdatesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckUpdatesResponse copyWith(void Function(CheckUpdatesResponse) updates) =>
      super.copyWith((message) => updates(message as CheckUpdatesResponse))
          as CheckUpdatesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CheckUpdatesResponse() / CheckUpdatesResponse.new instead')
  static CheckUpdatesResponse create() => CheckUpdatesResponse._();
  static $pb.GeneratedMessage $_createMessage() => CheckUpdatesResponse._();
  @$core.override
  CheckUpdatesResponse createEmptyInstance() => CheckUpdatesResponse._();
  @$core.pragma('dart2js:noInline')
  static CheckUpdatesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckUpdatesResponse>(
          CheckUpdatesResponse.$_createMessage);
  static CheckUpdatesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AppRelease> get availableUpdates => $_getList(0);
}

class PublishReleaseRequest extends $pb.GeneratedMessage {
  factory PublishReleaseRequest({
    AppRelease? release,
  }) {
    final result = PublishReleaseRequest._();
    if (release != null) result.release = release;
    return result;
  }

  PublishReleaseRequest._();

  factory PublishReleaseRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishReleaseRequest()..mergeFromBuffer(data, registry);
  factory PublishReleaseRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishReleaseRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PublishReleaseRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PublishReleaseRequest.$_createMessage)
    ..aOM<AppRelease>(1, _omitFieldNames ? '' : 'release',
        subBuilder: AppRelease.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishReleaseRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishReleaseRequest copyWith(
          void Function(PublishReleaseRequest) updates) =>
      super.copyWith((message) => updates(message as PublishReleaseRequest))
          as PublishReleaseRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PublishReleaseRequest() / PublishReleaseRequest.new instead')
  static PublishReleaseRequest create() => PublishReleaseRequest._();
  static $pb.GeneratedMessage $_createMessage() => PublishReleaseRequest._();
  @$core.override
  PublishReleaseRequest createEmptyInstance() => PublishReleaseRequest._();
  @$core.pragma('dart2js:noInline')
  static PublishReleaseRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PublishReleaseRequest>(
          PublishReleaseRequest.$_createMessage);
  static PublishReleaseRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AppRelease get release => $_getN(0);
  @$pb.TagNumber(1)
  set release(AppRelease value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRelease() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelease() => $_clearField(1);
  @$pb.TagNumber(1)
  AppRelease ensureRelease() => $_ensure(0);
}

class PublishReleaseResponse extends $pb.GeneratedMessage {
  factory PublishReleaseResponse({
    AppRelease? release,
  }) {
    final result = PublishReleaseResponse._();
    if (release != null) result.release = release;
    return result;
  }

  PublishReleaseResponse._();

  factory PublishReleaseResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishReleaseResponse()..mergeFromBuffer(data, registry);
  factory PublishReleaseResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PublishReleaseResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PublishReleaseResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.id.v1'),
      createEmptyInstance: PublishReleaseResponse.$_createMessage)
    ..aOM<AppRelease>(1, _omitFieldNames ? '' : 'release',
        subBuilder: AppRelease.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishReleaseResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PublishReleaseResponse copyWith(
          void Function(PublishReleaseResponse) updates) =>
      super.copyWith((message) => updates(message as PublishReleaseResponse))
          as PublishReleaseResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PublishReleaseResponse() / PublishReleaseResponse.new instead')
  static PublishReleaseResponse create() => PublishReleaseResponse._();
  static $pb.GeneratedMessage $_createMessage() => PublishReleaseResponse._();
  @$core.override
  PublishReleaseResponse createEmptyInstance() => PublishReleaseResponse._();
  @$core.pragma('dart2js:noInline')
  static PublishReleaseResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PublishReleaseResponse>(
          PublishReleaseResponse.$_createMessage);
  static PublishReleaseResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AppRelease get release => $_getN(0);
  @$pb.TagNumber(1)
  set release(AppRelease value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRelease() => $_has(0);
  @$pb.TagNumber(1)
  void clearRelease() => $_clearField(1);
  @$pb.TagNumber(1)
  AppRelease ensureRelease() => $_ensure(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
