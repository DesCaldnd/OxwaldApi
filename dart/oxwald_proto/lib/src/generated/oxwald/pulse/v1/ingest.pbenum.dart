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

/// Classification of a Pulse telemetry metric value.
class MetricKind extends $pb.ProtobufEnum {
  static const MetricKind METRIC_KIND_UNSPECIFIED =
      MetricKind._(0, _omitEnumNames ? '' : 'METRIC_KIND_UNSPECIFIED');
  static const MetricKind METRIC_KIND_DURATION_SEC =
      MetricKind._(1, _omitEnumNames ? '' : 'METRIC_KIND_DURATION_SEC');
  static const MetricKind METRIC_KIND_COUNT =
      MetricKind._(2, _omitEnumNames ? '' : 'METRIC_KIND_COUNT');
  static const MetricKind METRIC_KIND_BYTES =
      MetricKind._(3, _omitEnumNames ? '' : 'METRIC_KIND_BYTES');
  static const MetricKind METRIC_KIND_RATIO =
      MetricKind._(4, _omitEnumNames ? '' : 'METRIC_KIND_RATIO');
  static const MetricKind METRIC_KIND_LABEL =
      MetricKind._(5, _omitEnumNames ? '' : 'METRIC_KIND_LABEL');

  static const $core.List<MetricKind> values = <MetricKind>[
    METRIC_KIND_UNSPECIFIED,
    METRIC_KIND_DURATION_SEC,
    METRIC_KIND_COUNT,
    METRIC_KIND_BYTES,
    METRIC_KIND_RATIO,
    METRIC_KIND_LABEL,
  ];

  static final $core.List<MetricKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static MetricKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MetricKind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
