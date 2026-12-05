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

import 'package:protobuf/protobuf.dart' as $pb;

/// Aggregation bucket granularity for time-series queries.
class TimeBucket extends $pb.ProtobufEnum {
  static const TimeBucket TIME_BUCKET_UNSPECIFIED =
      TimeBucket._(0, _omitEnumNames ? '' : 'TIME_BUCKET_UNSPECIFIED');
  static const TimeBucket TIME_BUCKET_HOUR =
      TimeBucket._(1, _omitEnumNames ? '' : 'TIME_BUCKET_HOUR');
  static const TimeBucket TIME_BUCKET_DAY =
      TimeBucket._(2, _omitEnumNames ? '' : 'TIME_BUCKET_DAY');
  static const TimeBucket TIME_BUCKET_WEEK =
      TimeBucket._(3, _omitEnumNames ? '' : 'TIME_BUCKET_WEEK');
  static const TimeBucket TIME_BUCKET_MONTH =
      TimeBucket._(4, _omitEnumNames ? '' : 'TIME_BUCKET_MONTH');

  static const $core.List<TimeBucket> values = <TimeBucket>[
    TIME_BUCKET_UNSPECIFIED,
    TIME_BUCKET_HOUR,
    TIME_BUCKET_DAY,
    TIME_BUCKET_WEEK,
    TIME_BUCKET_MONTH,
  ];

  static final $core.List<TimeBucket?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static TimeBucket? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TimeBucket._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
