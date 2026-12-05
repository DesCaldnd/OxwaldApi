// This is a generated file - do not edit.
//
// Generated from oxwald/pulse/v1/ingest.proto.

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

import 'ingest.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'ingest.pbenum.dart';

/// Single idempotent telemetry event reported by a client or backend.
class PulseEvent extends $pb.GeneratedMessage {
  factory PulseEvent({
    $core.String? eventId,
    $core.String? appId,
    $core.String? deviceId,
    $core.String? groupId,
    $core.String? metricKey,
    MetricKind? kind,
    $core.double? numValue,
    $core.String? strValue,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? tags,
    $1.Timestamp? occurredAt,
  }) {
    final result = PulseEvent._();
    if (eventId != null) result.eventId = eventId;
    if (appId != null) result.appId = appId;
    if (deviceId != null) result.deviceId = deviceId;
    if (groupId != null) result.groupId = groupId;
    if (metricKey != null) result.metricKey = metricKey;
    if (kind != null) result.kind = kind;
    if (numValue != null) result.numValue = numValue;
    if (strValue != null) result.strValue = strValue;
    if (tags != null) result.tags.addEntries(tags);
    if (occurredAt != null) result.occurredAt = occurredAt;
    return result;
  }

  PulseEvent._();

  factory PulseEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PulseEvent()..mergeFromBuffer(data, registry);
  factory PulseEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PulseEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PulseEvent',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: PulseEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'eventId')
    ..aOS(2, _omitFieldNames ? '' : 'appId')
    ..aOS(3, _omitFieldNames ? '' : 'deviceId')
    ..aOS(4, _omitFieldNames ? '' : 'groupId')
    ..aOS(5, _omitFieldNames ? '' : 'metricKey')
    ..aE<MetricKind>(6, _omitFieldNames ? '' : 'kind',
        enumValues: MetricKind.values)
    ..aD(7, _omitFieldNames ? '' : 'numValue')
    ..aOS(8, _omitFieldNames ? '' : 'strValue')
    ..m<$core.String, $core.String>(9, _omitFieldNames ? '' : 'tags',
        entryClassName: 'PulseEvent.TagsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('oxwald.pulse.v1'))
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'occurredAt',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PulseEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PulseEvent copyWith(void Function(PulseEvent) updates) =>
      super.copyWith((message) => updates(message as PulseEvent)) as PulseEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PulseEvent() / PulseEvent.new instead')
  static PulseEvent create() => PulseEvent._();
  static $pb.GeneratedMessage $_createMessage() => PulseEvent._();
  @$core.override
  PulseEvent createEmptyInstance() => PulseEvent._();
  @$core.pragma('dart2js:noInline')
  static PulseEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PulseEvent>(PulseEvent.$_createMessage);
  static PulseEvent? _defaultInstance;

  /// UUIDv7 identifier used for server-side deduplication.
  @$pb.TagNumber(1)
  $core.String get eventId => $_getSZ(0);
  @$pb.TagNumber(1)
  set eventId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEventId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventId() => $_clearField(1);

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

  /// Optional Family or Team identifier for group-scoped statistics.
  @$pb.TagNumber(4)
  $core.String get groupId => $_getSZ(3);
  @$pb.TagNumber(4)
  set groupId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGroupId() => $_has(3);
  @$pb.TagNumber(4)
  void clearGroupId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get metricKey => $_getSZ(4);
  @$pb.TagNumber(5)
  set metricKey($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMetricKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearMetricKey() => $_clearField(5);

  @$pb.TagNumber(6)
  MetricKind get kind => $_getN(5);
  @$pb.TagNumber(6)
  set kind(MetricKind value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearKind() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get numValue => $_getN(6);
  @$pb.TagNumber(7)
  set numValue($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNumValue() => $_has(6);
  @$pb.TagNumber(7)
  void clearNumValue() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get strValue => $_getSZ(7);
  @$pb.TagNumber(8)
  set strValue($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStrValue() => $_has(7);
  @$pb.TagNumber(8)
  void clearStrValue() => $_clearField(8);

  /// Low-cardinality key-value tags (maximum 8 keys).
  @$pb.TagNumber(9)
  $pb.PbMap<$core.String, $core.String> get tags => $_getMap(8);

  @$pb.TagNumber(10)
  $1.Timestamp get occurredAt => $_getN(9);
  @$pb.TagNumber(10)
  set occurredAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasOccurredAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearOccurredAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureOccurredAt() => $_ensure(9);
}

class IngestBatchRequest extends $pb.GeneratedMessage {
  factory IngestBatchRequest({
    $core.Iterable<PulseEvent>? events,
  }) {
    final result = IngestBatchRequest._();
    if (events != null) result.events.addAll(events);
    return result;
  }

  IngestBatchRequest._();

  factory IngestBatchRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IngestBatchRequest()..mergeFromBuffer(data, registry);
  factory IngestBatchRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IngestBatchRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IngestBatchRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: IngestBatchRequest.$_createMessage)
    ..pPM<PulseEvent>(1, _omitFieldNames ? '' : 'events',
        subBuilder: PulseEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IngestBatchRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IngestBatchRequest copyWith(void Function(IngestBatchRequest) updates) =>
      super.copyWith((message) => updates(message as IngestBatchRequest))
          as IngestBatchRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use IngestBatchRequest() / IngestBatchRequest.new instead')
  static IngestBatchRequest create() => IngestBatchRequest._();
  static $pb.GeneratedMessage $_createMessage() => IngestBatchRequest._();
  @$core.override
  IngestBatchRequest createEmptyInstance() => IngestBatchRequest._();
  @$core.pragma('dart2js:noInline')
  static IngestBatchRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IngestBatchRequest>(
          IngestBatchRequest.$_createMessage);
  static IngestBatchRequest? _defaultInstance;

  /// Up to 500 events per batch request.
  @$pb.TagNumber(1)
  $pb.PbList<PulseEvent> get events => $_getList(0);
}

class IngestBatchResponse extends $pb.GeneratedMessage {
  factory IngestBatchResponse({
    $core.int? accepted,
    $core.int? deduplicated,
    $core.int? rejected,
    $core.int? retryAfterSec,
  }) {
    final result = IngestBatchResponse._();
    if (accepted != null) result.accepted = accepted;
    if (deduplicated != null) result.deduplicated = deduplicated;
    if (rejected != null) result.rejected = rejected;
    if (retryAfterSec != null) result.retryAfterSec = retryAfterSec;
    return result;
  }

  IngestBatchResponse._();

  factory IngestBatchResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IngestBatchResponse()..mergeFromBuffer(data, registry);
  factory IngestBatchResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IngestBatchResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IngestBatchResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: IngestBatchResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'accepted', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'deduplicated',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'rejected', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'retryAfterSec',
        fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IngestBatchResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IngestBatchResponse copyWith(void Function(IngestBatchResponse) updates) =>
      super.copyWith((message) => updates(message as IngestBatchResponse))
          as IngestBatchResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use IngestBatchResponse() / IngestBatchResponse.new instead')
  static IngestBatchResponse create() => IngestBatchResponse._();
  static $pb.GeneratedMessage $_createMessage() => IngestBatchResponse._();
  @$core.override
  IngestBatchResponse createEmptyInstance() => IngestBatchResponse._();
  @$core.pragma('dart2js:noInline')
  static IngestBatchResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IngestBatchResponse>(
          IngestBatchResponse.$_createMessage);
  static IngestBatchResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get accepted => $_getIZ(0);
  @$pb.TagNumber(1)
  set accepted($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccepted() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccepted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deduplicated => $_getIZ(1);
  @$pb.TagNumber(2)
  set deduplicated($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeduplicated() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeduplicated() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rejected => $_getIZ(2);
  @$pb.TagNumber(3)
  set rejected($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRejected() => $_has(2);
  @$pb.TagNumber(3)
  void clearRejected() => $_clearField(3);

  /// Backoff hint in seconds when the server is under load.
  @$pb.TagNumber(4)
  $core.int get retryAfterSec => $_getIZ(3);
  @$pb.TagNumber(4)
  set retryAfterSec($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRetryAfterSec() => $_has(3);
  @$pb.TagNumber(4)
  void clearRetryAfterSec() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
