// This is a generated file - do not edit.
//
// Generated from oxwald/pulse/v1/query.proto.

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

import 'ingest.pbenum.dart' as $2;
import 'query.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'query.pbenum.dart';

/// Aggregated statistics for a single metric key.
class MetricAggregate extends $pb.GeneratedMessage {
  factory MetricAggregate({
    $core.String? appId,
    $core.String? metricKey,
    $2.MetricKind? kind,
    $core.double? sum,
    $core.double? avg,
    $core.double? min,
    $core.double? max,
    $fixnum.Int64? count,
    $core.String? topLabel,
  }) {
    final result = MetricAggregate._();
    if (appId != null) result.appId = appId;
    if (metricKey != null) result.metricKey = metricKey;
    if (kind != null) result.kind = kind;
    if (sum != null) result.sum = sum;
    if (avg != null) result.avg = avg;
    if (min != null) result.min = min;
    if (max != null) result.max = max;
    if (count != null) result.count = count;
    if (topLabel != null) result.topLabel = topLabel;
    return result;
  }

  MetricAggregate._();

  factory MetricAggregate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MetricAggregate()..mergeFromBuffer(data, registry);
  factory MetricAggregate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MetricAggregate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MetricAggregate',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: MetricAggregate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'metricKey')
    ..aE<$2.MetricKind>(3, _omitFieldNames ? '' : 'kind',
        enumValues: $2.MetricKind.values)
    ..aD(4, _omitFieldNames ? '' : 'sum')
    ..aD(5, _omitFieldNames ? '' : 'avg')
    ..aD(6, _omitFieldNames ? '' : 'min')
    ..aD(7, _omitFieldNames ? '' : 'max')
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'count', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(9, _omitFieldNames ? '' : 'topLabel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MetricAggregate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MetricAggregate copyWith(void Function(MetricAggregate) updates) =>
      super.copyWith((message) => updates(message as MetricAggregate))
          as MetricAggregate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MetricAggregate() / MetricAggregate.new instead')
  static MetricAggregate create() => MetricAggregate._();
  static $pb.GeneratedMessage $_createMessage() => MetricAggregate._();
  @$core.override
  MetricAggregate createEmptyInstance() => MetricAggregate._();
  @$core.pragma('dart2js:noInline')
  static MetricAggregate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MetricAggregate>(
          MetricAggregate.$_createMessage);
  static MetricAggregate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get metricKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set metricKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMetricKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearMetricKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.MetricKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind($2.MetricKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get sum => $_getN(3);
  @$pb.TagNumber(4)
  set sum($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSum() => $_has(3);
  @$pb.TagNumber(4)
  void clearSum() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get avg => $_getN(4);
  @$pb.TagNumber(5)
  set avg($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAvg() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvg() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get min => $_getN(5);
  @$pb.TagNumber(6)
  set min($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMin() => $_has(5);
  @$pb.TagNumber(6)
  void clearMin() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get max => $_getN(6);
  @$pb.TagNumber(7)
  set max($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMax() => $_has(6);
  @$pb.TagNumber(7)
  void clearMax() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get count => $_getI64(7);
  @$pb.TagNumber(8)
  set count($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearCount() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get topLabel => $_getSZ(8);
  @$pb.TagNumber(9)
  set topLabel($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTopLabel() => $_has(8);
  @$pb.TagNumber(9)
  void clearTopLabel() => $_clearField(9);
}

/// Single data point in a bucketed time series.
class TimeSeriesPoint extends $pb.GeneratedMessage {
  factory TimeSeriesPoint({
    $1.Timestamp? bucketStart,
    $core.double? value,
    $fixnum.Int64? count,
  }) {
    final result = TimeSeriesPoint._();
    if (bucketStart != null) result.bucketStart = bucketStart;
    if (value != null) result.value = value;
    if (count != null) result.count = count;
    return result;
  }

  TimeSeriesPoint._();

  factory TimeSeriesPoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimeSeriesPoint()..mergeFromBuffer(data, registry);
  factory TimeSeriesPoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimeSeriesPoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimeSeriesPoint',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: TimeSeriesPoint.$_createMessage)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'bucketStart',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aD(2, _omitFieldNames ? '' : 'value')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'count', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeSeriesPoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeSeriesPoint copyWith(void Function(TimeSeriesPoint) updates) =>
      super.copyWith((message) => updates(message as TimeSeriesPoint))
          as TimeSeriesPoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TimeSeriesPoint() / TimeSeriesPoint.new instead')
  static TimeSeriesPoint create() => TimeSeriesPoint._();
  static $pb.GeneratedMessage $_createMessage() => TimeSeriesPoint._();
  @$core.override
  TimeSeriesPoint createEmptyInstance() => TimeSeriesPoint._();
  @$core.pragma('dart2js:noInline')
  static TimeSeriesPoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimeSeriesPoint>(
          TimeSeriesPoint.$_createMessage);
  static TimeSeriesPoint? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Timestamp get bucketStart => $_getN(0);
  @$pb.TagNumber(1)
  set bucketStart($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBucketStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearBucketStart() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensureBucketStart() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.double get value => $_getN(1);
  @$pb.TagNumber(2)
  set value($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get count => $_getI64(2);
  @$pb.TagNumber(3)
  set count($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearCount() => $_clearField(3);
}

/// Per-application usage summary.
class AppUsageBreakdown extends $pb.GeneratedMessage {
  factory AppUsageBreakdown({
    $core.String? appId,
    $fixnum.Int64? totalEvents,
    $core.double? totalDurationSec,
    $core.Iterable<MetricAggregate>? metrics,
  }) {
    final result = AppUsageBreakdown._();
    if (appId != null) result.appId = appId;
    if (totalEvents != null) result.totalEvents = totalEvents;
    if (totalDurationSec != null) result.totalDurationSec = totalDurationSec;
    if (metrics != null) result.metrics.addAll(metrics);
    return result;
  }

  AppUsageBreakdown._();

  factory AppUsageBreakdown.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppUsageBreakdown()..mergeFromBuffer(data, registry);
  factory AppUsageBreakdown.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppUsageBreakdown()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppUsageBreakdown',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: AppUsageBreakdown.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'totalEvents', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aD(3, _omitFieldNames ? '' : 'totalDurationSec')
    ..pPM<MetricAggregate>(4, _omitFieldNames ? '' : 'metrics',
        subBuilder: MetricAggregate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppUsageBreakdown clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppUsageBreakdown copyWith(void Function(AppUsageBreakdown) updates) =>
      super.copyWith((message) => updates(message as AppUsageBreakdown))
          as AppUsageBreakdown;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppUsageBreakdown() / AppUsageBreakdown.new instead')
  static AppUsageBreakdown create() => AppUsageBreakdown._();
  static $pb.GeneratedMessage $_createMessage() => AppUsageBreakdown._();
  @$core.override
  AppUsageBreakdown createEmptyInstance() => AppUsageBreakdown._();
  @$core.pragma('dart2js:noInline')
  static AppUsageBreakdown getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppUsageBreakdown>(
          AppUsageBreakdown.$_createMessage);
  static AppUsageBreakdown? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get totalEvents => $_getI64(1);
  @$pb.TagNumber(2)
  set totalEvents($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalEvents() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalEvents() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get totalDurationSec => $_getN(2);
  @$pb.TagNumber(3)
  set totalDurationSec($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalDurationSec() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalDurationSec() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<MetricAggregate> get metrics => $_getList(3);
}

/// Highlight card for periodic "Wrapped" digests.
class WrappedHighlight extends $pb.GeneratedMessage {
  factory WrappedHighlight({
    $core.String? appId,
    $core.String? title,
    $core.String? subtitle,
    $core.String? metricKey,
    $core.double? value,
    $core.String? label,
  }) {
    final result = WrappedHighlight._();
    if (appId != null) result.appId = appId;
    if (title != null) result.title = title;
    if (subtitle != null) result.subtitle = subtitle;
    if (metricKey != null) result.metricKey = metricKey;
    if (value != null) result.value = value;
    if (label != null) result.label = label;
    return result;
  }

  WrappedHighlight._();

  factory WrappedHighlight.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WrappedHighlight()..mergeFromBuffer(data, registry);
  factory WrappedHighlight.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WrappedHighlight()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WrappedHighlight',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: WrappedHighlight.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'subtitle')
    ..aOS(4, _omitFieldNames ? '' : 'metricKey')
    ..aD(5, _omitFieldNames ? '' : 'value')
    ..aOS(6, _omitFieldNames ? '' : 'label')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WrappedHighlight clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WrappedHighlight copyWith(void Function(WrappedHighlight) updates) =>
      super.copyWith((message) => updates(message as WrappedHighlight))
          as WrappedHighlight;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WrappedHighlight() / WrappedHighlight.new instead')
  static WrappedHighlight create() => WrappedHighlight._();
  static $pb.GeneratedMessage $_createMessage() => WrappedHighlight._();
  @$core.override
  WrappedHighlight createEmptyInstance() => WrappedHighlight._();
  @$core.pragma('dart2js:noInline')
  static WrappedHighlight getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WrappedHighlight>(
          WrappedHighlight.$_createMessage);
  static WrappedHighlight? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get subtitle => $_getSZ(2);
  @$pb.TagNumber(3)
  set subtitle($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSubtitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubtitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get metricKey => $_getSZ(3);
  @$pb.TagNumber(4)
  set metricKey($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMetricKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearMetricKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get value => $_getN(4);
  @$pb.TagNumber(5)
  set value($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasValue() => $_has(4);
  @$pb.TagNumber(5)
  void clearValue() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get label => $_getSZ(5);
  @$pb.TagNumber(6)
  set label($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearLabel() => $_clearField(6);
}

/// Storage quota utilization for a scope (global, per-app, or per-user).
class StorageQuota extends $pb.GeneratedMessage {
  factory StorageQuota({
    $core.String? scopeId,
    $fixnum.Int64? usedBytes,
    $fixnum.Int64? limitBytes,
    $core.double? usageRatio,
  }) {
    final result = StorageQuota._();
    if (scopeId != null) result.scopeId = scopeId;
    if (usedBytes != null) result.usedBytes = usedBytes;
    if (limitBytes != null) result.limitBytes = limitBytes;
    if (usageRatio != null) result.usageRatio = usageRatio;
    return result;
  }

  StorageQuota._();

  factory StorageQuota.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StorageQuota()..mergeFromBuffer(data, registry);
  factory StorageQuota.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StorageQuota()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StorageQuota',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: StorageQuota.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scopeId')
    ..aInt64(2, _omitFieldNames ? '' : 'usedBytes')
    ..aInt64(3, _omitFieldNames ? '' : 'limitBytes')
    ..aD(4, _omitFieldNames ? '' : 'usageRatio')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StorageQuota clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StorageQuota copyWith(void Function(StorageQuota) updates) =>
      super.copyWith((message) => updates(message as StorageQuota))
          as StorageQuota;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StorageQuota() / StorageQuota.new instead')
  static StorageQuota create() => StorageQuota._();
  static $pb.GeneratedMessage $_createMessage() => StorageQuota._();
  @$core.override
  StorageQuota createEmptyInstance() => StorageQuota._();
  @$core.pragma('dart2js:noInline')
  static StorageQuota getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StorageQuota>(
          StorageQuota.$_createMessage);
  static StorageQuota? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scopeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set scopeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScopeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearScopeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get usedBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set usedBytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsedBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsedBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get limitBytes => $_getI64(2);
  @$pb.TagNumber(3)
  set limitBytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimitBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimitBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get usageRatio => $_getN(3);
  @$pb.TagNumber(4)
  set usageRatio($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUsageRatio() => $_has(3);
  @$pb.TagNumber(4)
  void clearUsageRatio() => $_clearField(4);
}

class QuerySummaryRequest extends $pb.GeneratedMessage {
  factory QuerySummaryRequest({
    $core.String? appId,
    $core.String? groupId,
    $1.Timestamp? from,
    $1.Timestamp? to,
    $core.Iterable<$core.String>? metricKeys,
  }) {
    final result = QuerySummaryRequest._();
    if (appId != null) result.appId = appId;
    if (groupId != null) result.groupId = groupId;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    if (metricKeys != null) result.metricKeys.addAll(metricKeys);
    return result;
  }

  QuerySummaryRequest._();

  factory QuerySummaryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuerySummaryRequest()..mergeFromBuffer(data, registry);
  factory QuerySummaryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuerySummaryRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuerySummaryRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QuerySummaryRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'from',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'to',
        subBuilder: $1.Timestamp.$_createMessage)
    ..pPS(5, _omitFieldNames ? '' : 'metricKeys')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuerySummaryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuerySummaryRequest copyWith(void Function(QuerySummaryRequest) updates) =>
      super.copyWith((message) => updates(message as QuerySummaryRequest))
          as QuerySummaryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use QuerySummaryRequest() / QuerySummaryRequest.new instead')
  static QuerySummaryRequest create() => QuerySummaryRequest._();
  static $pb.GeneratedMessage $_createMessage() => QuerySummaryRequest._();
  @$core.override
  QuerySummaryRequest createEmptyInstance() => QuerySummaryRequest._();
  @$core.pragma('dart2js:noInline')
  static QuerySummaryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuerySummaryRequest>(
          QuerySummaryRequest.$_createMessage);
  static QuerySummaryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get from => $_getN(2);
  @$pb.TagNumber(3)
  set from($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFrom() => $_has(2);
  @$pb.TagNumber(3)
  void clearFrom() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureFrom() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.Timestamp get to => $_getN(3);
  @$pb.TagNumber(4)
  set to($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTo() => $_has(3);
  @$pb.TagNumber(4)
  void clearTo() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureTo() => $_ensure(3);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get metricKeys => $_getList(4);
}

class QuerySummaryResponse extends $pb.GeneratedMessage {
  factory QuerySummaryResponse({
    $core.Iterable<MetricAggregate>? aggregates,
  }) {
    final result = QuerySummaryResponse._();
    if (aggregates != null) result.aggregates.addAll(aggregates);
    return result;
  }

  QuerySummaryResponse._();

  factory QuerySummaryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuerySummaryResponse()..mergeFromBuffer(data, registry);
  factory QuerySummaryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuerySummaryResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuerySummaryResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QuerySummaryResponse.$_createMessage)
    ..pPM<MetricAggregate>(1, _omitFieldNames ? '' : 'aggregates',
        subBuilder: MetricAggregate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuerySummaryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuerySummaryResponse copyWith(void Function(QuerySummaryResponse) updates) =>
      super.copyWith((message) => updates(message as QuerySummaryResponse))
          as QuerySummaryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QuerySummaryResponse() / QuerySummaryResponse.new instead')
  static QuerySummaryResponse create() => QuerySummaryResponse._();
  static $pb.GeneratedMessage $_createMessage() => QuerySummaryResponse._();
  @$core.override
  QuerySummaryResponse createEmptyInstance() => QuerySummaryResponse._();
  @$core.pragma('dart2js:noInline')
  static QuerySummaryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QuerySummaryResponse>(
          QuerySummaryResponse.$_createMessage);
  static QuerySummaryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MetricAggregate> get aggregates => $_getList(0);
}

class QueryTimeSeriesRequest extends $pb.GeneratedMessage {
  factory QueryTimeSeriesRequest({
    $core.String? appId,
    $core.String? groupId,
    $core.String? metricKey,
    TimeBucket? bucket,
    $1.Timestamp? from,
    $1.Timestamp? to,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? tagFilters,
  }) {
    final result = QueryTimeSeriesRequest._();
    if (appId != null) result.appId = appId;
    if (groupId != null) result.groupId = groupId;
    if (metricKey != null) result.metricKey = metricKey;
    if (bucket != null) result.bucket = bucket;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    if (tagFilters != null) result.tagFilters.addEntries(tagFilters);
    return result;
  }

  QueryTimeSeriesRequest._();

  factory QueryTimeSeriesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryTimeSeriesRequest()..mergeFromBuffer(data, registry);
  factory QueryTimeSeriesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryTimeSeriesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryTimeSeriesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QueryTimeSeriesRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..aOS(3, _omitFieldNames ? '' : 'metricKey')
    ..aE<TimeBucket>(4, _omitFieldNames ? '' : 'bucket',
        enumValues: TimeBucket.values)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'from',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(6, _omitFieldNames ? '' : 'to',
        subBuilder: $1.Timestamp.$_createMessage)
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'tagFilters',
        entryClassName: 'QueryTimeSeriesRequest.TagFiltersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('oxwald.pulse.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryTimeSeriesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryTimeSeriesRequest copyWith(
          void Function(QueryTimeSeriesRequest) updates) =>
      super.copyWith((message) => updates(message as QueryTimeSeriesRequest))
          as QueryTimeSeriesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryTimeSeriesRequest() / QueryTimeSeriesRequest.new instead')
  static QueryTimeSeriesRequest create() => QueryTimeSeriesRequest._();
  static $pb.GeneratedMessage $_createMessage() => QueryTimeSeriesRequest._();
  @$core.override
  QueryTimeSeriesRequest createEmptyInstance() => QueryTimeSeriesRequest._();
  @$core.pragma('dart2js:noInline')
  static QueryTimeSeriesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryTimeSeriesRequest>(
          QueryTimeSeriesRequest.$_createMessage);
  static QueryTimeSeriesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get metricKey => $_getSZ(2);
  @$pb.TagNumber(3)
  set metricKey($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMetricKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearMetricKey() => $_clearField(3);

  @$pb.TagNumber(4)
  TimeBucket get bucket => $_getN(3);
  @$pb.TagNumber(4)
  set bucket(TimeBucket value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBucket() => $_has(3);
  @$pb.TagNumber(4)
  void clearBucket() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.Timestamp get from => $_getN(4);
  @$pb.TagNumber(5)
  set from($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasFrom() => $_has(4);
  @$pb.TagNumber(5)
  void clearFrom() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureFrom() => $_ensure(4);

  @$pb.TagNumber(6)
  $1.Timestamp get to => $_getN(5);
  @$pb.TagNumber(6)
  set to($1.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTo() => $_has(5);
  @$pb.TagNumber(6)
  void clearTo() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Timestamp ensureTo() => $_ensure(5);

  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get tagFilters => $_getMap(6);
}

class QueryTimeSeriesResponse extends $pb.GeneratedMessage {
  factory QueryTimeSeriesResponse({
    $core.String? metricKey,
    $2.MetricKind? kind,
    $core.Iterable<TimeSeriesPoint>? points,
  }) {
    final result = QueryTimeSeriesResponse._();
    if (metricKey != null) result.metricKey = metricKey;
    if (kind != null) result.kind = kind;
    if (points != null) result.points.addAll(points);
    return result;
  }

  QueryTimeSeriesResponse._();

  factory QueryTimeSeriesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryTimeSeriesResponse()..mergeFromBuffer(data, registry);
  factory QueryTimeSeriesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryTimeSeriesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryTimeSeriesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QueryTimeSeriesResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'metricKey')
    ..aE<$2.MetricKind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: $2.MetricKind.values)
    ..pPM<TimeSeriesPoint>(3, _omitFieldNames ? '' : 'points',
        subBuilder: TimeSeriesPoint.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryTimeSeriesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryTimeSeriesResponse copyWith(
          void Function(QueryTimeSeriesResponse) updates) =>
      super.copyWith((message) => updates(message as QueryTimeSeriesResponse))
          as QueryTimeSeriesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryTimeSeriesResponse() / QueryTimeSeriesResponse.new instead')
  static QueryTimeSeriesResponse create() => QueryTimeSeriesResponse._();
  static $pb.GeneratedMessage $_createMessage() => QueryTimeSeriesResponse._();
  @$core.override
  QueryTimeSeriesResponse createEmptyInstance() => QueryTimeSeriesResponse._();
  @$core.pragma('dart2js:noInline')
  static QueryTimeSeriesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryTimeSeriesResponse>(
          QueryTimeSeriesResponse.$_createMessage);
  static QueryTimeSeriesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get metricKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set metricKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMetricKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMetricKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.MetricKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind($2.MetricKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<TimeSeriesPoint> get points => $_getList(2);
}

class QueryAppBreakdownRequest extends $pb.GeneratedMessage {
  factory QueryAppBreakdownRequest({
    $core.String? groupId,
    $1.Timestamp? from,
    $1.Timestamp? to,
  }) {
    final result = QueryAppBreakdownRequest._();
    if (groupId != null) result.groupId = groupId;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  QueryAppBreakdownRequest._();

  factory QueryAppBreakdownRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryAppBreakdownRequest()..mergeFromBuffer(data, registry);
  factory QueryAppBreakdownRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryAppBreakdownRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryAppBreakdownRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QueryAppBreakdownRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'groupId')
    ..aOM<$1.Timestamp>(2, _omitFieldNames ? '' : 'from',
        subBuilder: $1.Timestamp.$_createMessage)
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'to',
        subBuilder: $1.Timestamp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryAppBreakdownRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryAppBreakdownRequest copyWith(
          void Function(QueryAppBreakdownRequest) updates) =>
      super.copyWith((message) => updates(message as QueryAppBreakdownRequest))
          as QueryAppBreakdownRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryAppBreakdownRequest() / QueryAppBreakdownRequest.new instead')
  static QueryAppBreakdownRequest create() => QueryAppBreakdownRequest._();
  static $pb.GeneratedMessage $_createMessage() => QueryAppBreakdownRequest._();
  @$core.override
  QueryAppBreakdownRequest createEmptyInstance() =>
      QueryAppBreakdownRequest._();
  @$core.pragma('dart2js:noInline')
  static QueryAppBreakdownRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryAppBreakdownRequest>(
          QueryAppBreakdownRequest.$_createMessage);
  static QueryAppBreakdownRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get groupId => $_getSZ(0);
  @$pb.TagNumber(1)
  set groupId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.Timestamp get from => $_getN(1);
  @$pb.TagNumber(2)
  set from($1.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFrom() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrom() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Timestamp ensureFrom() => $_ensure(1);

  @$pb.TagNumber(3)
  $1.Timestamp get to => $_getN(2);
  @$pb.TagNumber(3)
  set to($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTo() => $_has(2);
  @$pb.TagNumber(3)
  void clearTo() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureTo() => $_ensure(2);
}

class QueryAppBreakdownResponse extends $pb.GeneratedMessage {
  factory QueryAppBreakdownResponse({
    $core.Iterable<AppUsageBreakdown>? apps,
  }) {
    final result = QueryAppBreakdownResponse._();
    if (apps != null) result.apps.addAll(apps);
    return result;
  }

  QueryAppBreakdownResponse._();

  factory QueryAppBreakdownResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryAppBreakdownResponse()..mergeFromBuffer(data, registry);
  factory QueryAppBreakdownResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryAppBreakdownResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryAppBreakdownResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QueryAppBreakdownResponse.$_createMessage)
    ..pPM<AppUsageBreakdown>(1, _omitFieldNames ? '' : 'apps',
        subBuilder: AppUsageBreakdown.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryAppBreakdownResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryAppBreakdownResponse copyWith(
          void Function(QueryAppBreakdownResponse) updates) =>
      super.copyWith((message) => updates(message as QueryAppBreakdownResponse))
          as QueryAppBreakdownResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryAppBreakdownResponse() / QueryAppBreakdownResponse.new instead')
  static QueryAppBreakdownResponse create() => QueryAppBreakdownResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      QueryAppBreakdownResponse._();
  @$core.override
  QueryAppBreakdownResponse createEmptyInstance() =>
      QueryAppBreakdownResponse._();
  @$core.pragma('dart2js:noInline')
  static QueryAppBreakdownResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryAppBreakdownResponse>(
          QueryAppBreakdownResponse.$_createMessage);
  static QueryAppBreakdownResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AppUsageBreakdown> get apps => $_getList(0);
}

class QueryWrappedRequest extends $pb.GeneratedMessage {
  factory QueryWrappedRequest({
    $core.int? year,
    $core.int? month,
    $core.String? groupId,
  }) {
    final result = QueryWrappedRequest._();
    if (year != null) result.year = year;
    if (month != null) result.month = month;
    if (groupId != null) result.groupId = groupId;
    return result;
  }

  QueryWrappedRequest._();

  factory QueryWrappedRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryWrappedRequest()..mergeFromBuffer(data, registry);
  factory QueryWrappedRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryWrappedRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryWrappedRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QueryWrappedRequest.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'year')
    ..aI(2, _omitFieldNames ? '' : 'month')
    ..aOS(3, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryWrappedRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryWrappedRequest copyWith(void Function(QueryWrappedRequest) updates) =>
      super.copyWith((message) => updates(message as QueryWrappedRequest))
          as QueryWrappedRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use QueryWrappedRequest() / QueryWrappedRequest.new instead')
  static QueryWrappedRequest create() => QueryWrappedRequest._();
  static $pb.GeneratedMessage $_createMessage() => QueryWrappedRequest._();
  @$core.override
  QueryWrappedRequest createEmptyInstance() => QueryWrappedRequest._();
  @$core.pragma('dart2js:noInline')
  static QueryWrappedRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryWrappedRequest>(
          QueryWrappedRequest.$_createMessage);
  static QueryWrappedRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get year => $_getIZ(0);
  @$pb.TagNumber(1)
  set year($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasYear() => $_has(0);
  @$pb.TagNumber(1)
  void clearYear() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get month => $_getIZ(1);
  @$pb.TagNumber(2)
  set month($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMonth() => $_has(1);
  @$pb.TagNumber(2)
  void clearMonth() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get groupId => $_getSZ(2);
  @$pb.TagNumber(3)
  set groupId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGroupId() => $_has(2);
  @$pb.TagNumber(3)
  void clearGroupId() => $_clearField(3);
}

class QueryWrappedResponse extends $pb.GeneratedMessage {
  factory QueryWrappedResponse({
    $core.int? year,
    $core.int? month,
    $core.Iterable<WrappedHighlight>? highlights,
    $core.Iterable<AppUsageBreakdown>? topApps,
  }) {
    final result = QueryWrappedResponse._();
    if (year != null) result.year = year;
    if (month != null) result.month = month;
    if (highlights != null) result.highlights.addAll(highlights);
    if (topApps != null) result.topApps.addAll(topApps);
    return result;
  }

  QueryWrappedResponse._();

  factory QueryWrappedResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryWrappedResponse()..mergeFromBuffer(data, registry);
  factory QueryWrappedResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QueryWrappedResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QueryWrappedResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: QueryWrappedResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'year')
    ..aI(2, _omitFieldNames ? '' : 'month')
    ..pPM<WrappedHighlight>(3, _omitFieldNames ? '' : 'highlights',
        subBuilder: WrappedHighlight.$_createMessage)
    ..pPM<AppUsageBreakdown>(4, _omitFieldNames ? '' : 'topApps',
        subBuilder: AppUsageBreakdown.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryWrappedResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QueryWrappedResponse copyWith(void Function(QueryWrappedResponse) updates) =>
      super.copyWith((message) => updates(message as QueryWrappedResponse))
          as QueryWrappedResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use QueryWrappedResponse() / QueryWrappedResponse.new instead')
  static QueryWrappedResponse create() => QueryWrappedResponse._();
  static $pb.GeneratedMessage $_createMessage() => QueryWrappedResponse._();
  @$core.override
  QueryWrappedResponse createEmptyInstance() => QueryWrappedResponse._();
  @$core.pragma('dart2js:noInline')
  static QueryWrappedResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<QueryWrappedResponse>(
          QueryWrappedResponse.$_createMessage);
  static QueryWrappedResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get year => $_getIZ(0);
  @$pb.TagNumber(1)
  set year($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasYear() => $_has(0);
  @$pb.TagNumber(1)
  void clearYear() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get month => $_getIZ(1);
  @$pb.TagNumber(2)
  set month($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMonth() => $_has(1);
  @$pb.TagNumber(2)
  void clearMonth() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<WrappedHighlight> get highlights => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<AppUsageBreakdown> get topApps => $_getList(3);
}

class GetStorageUsageRequest extends $pb.GeneratedMessage {
  factory GetStorageUsageRequest({
    $core.String? appId,
  }) {
    final result = GetStorageUsageRequest._();
    if (appId != null) result.appId = appId;
    return result;
  }

  GetStorageUsageRequest._();

  factory GetStorageUsageRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetStorageUsageRequest()..mergeFromBuffer(data, registry);
  factory GetStorageUsageRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetStorageUsageRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetStorageUsageRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: GetStorageUsageRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'appId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetStorageUsageRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetStorageUsageRequest copyWith(
          void Function(GetStorageUsageRequest) updates) =>
      super.copyWith((message) => updates(message as GetStorageUsageRequest))
          as GetStorageUsageRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetStorageUsageRequest() / GetStorageUsageRequest.new instead')
  static GetStorageUsageRequest create() => GetStorageUsageRequest._();
  static $pb.GeneratedMessage $_createMessage() => GetStorageUsageRequest._();
  @$core.override
  GetStorageUsageRequest createEmptyInstance() => GetStorageUsageRequest._();
  @$core.pragma('dart2js:noInline')
  static GetStorageUsageRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetStorageUsageRequest>(
          GetStorageUsageRequest.$_createMessage);
  static GetStorageUsageRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get appId => $_getSZ(0);
  @$pb.TagNumber(1)
  set appId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAppId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAppId() => $_clearField(1);
}

class GetStorageUsageResponse extends $pb.GeneratedMessage {
  factory GetStorageUsageResponse({
    StorageQuota? global,
    $core.Iterable<StorageQuota>? perApp,
    StorageQuota? perUser,
  }) {
    final result = GetStorageUsageResponse._();
    if (global != null) result.global = global;
    if (perApp != null) result.perApp.addAll(perApp);
    if (perUser != null) result.perUser = perUser;
    return result;
  }

  GetStorageUsageResponse._();

  factory GetStorageUsageResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetStorageUsageResponse()..mergeFromBuffer(data, registry);
  factory GetStorageUsageResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetStorageUsageResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetStorageUsageResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'oxwald.pulse.v1'),
      createEmptyInstance: GetStorageUsageResponse.$_createMessage)
    ..aOM<StorageQuota>(1, _omitFieldNames ? '' : 'global',
        subBuilder: StorageQuota.$_createMessage)
    ..pPM<StorageQuota>(2, _omitFieldNames ? '' : 'perApp',
        subBuilder: StorageQuota.$_createMessage)
    ..aOM<StorageQuota>(3, _omitFieldNames ? '' : 'perUser',
        subBuilder: StorageQuota.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetStorageUsageResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetStorageUsageResponse copyWith(
          void Function(GetStorageUsageResponse) updates) =>
      super.copyWith((message) => updates(message as GetStorageUsageResponse))
          as GetStorageUsageResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetStorageUsageResponse() / GetStorageUsageResponse.new instead')
  static GetStorageUsageResponse create() => GetStorageUsageResponse._();
  static $pb.GeneratedMessage $_createMessage() => GetStorageUsageResponse._();
  @$core.override
  GetStorageUsageResponse createEmptyInstance() => GetStorageUsageResponse._();
  @$core.pragma('dart2js:noInline')
  static GetStorageUsageResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetStorageUsageResponse>(
          GetStorageUsageResponse.$_createMessage);
  static GetStorageUsageResponse? _defaultInstance;

  @$pb.TagNumber(1)
  StorageQuota get global => $_getN(0);
  @$pb.TagNumber(1)
  set global(StorageQuota value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGlobal() => $_has(0);
  @$pb.TagNumber(1)
  void clearGlobal() => $_clearField(1);
  @$pb.TagNumber(1)
  StorageQuota ensureGlobal() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<StorageQuota> get perApp => $_getList(1);

  @$pb.TagNumber(3)
  StorageQuota get perUser => $_getN(2);
  @$pb.TagNumber(3)
  set perUser(StorageQuota value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPerUser() => $_has(2);
  @$pb.TagNumber(3)
  void clearPerUser() => $_clearField(3);
  @$pb.TagNumber(3)
  StorageQuota ensurePerUser() => $_ensure(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
