// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/user.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Preferred color scheme mode for ecosystem applications.
class ThemeMode extends $pb.ProtobufEnum {
  static const ThemeMode THEME_MODE_UNSPECIFIED =
      ThemeMode._(0, _omitEnumNames ? '' : 'THEME_MODE_UNSPECIFIED');
  static const ThemeMode THEME_MODE_SYSTEM =
      ThemeMode._(1, _omitEnumNames ? '' : 'THEME_MODE_SYSTEM');
  static const ThemeMode THEME_MODE_DARK =
      ThemeMode._(2, _omitEnumNames ? '' : 'THEME_MODE_DARK');
  static const ThemeMode THEME_MODE_LIGHT =
      ThemeMode._(3, _omitEnumNames ? '' : 'THEME_MODE_LIGHT');

  static const $core.List<ThemeMode> values = <ThemeMode>[
    THEME_MODE_UNSPECIFIED,
    THEME_MODE_SYSTEM,
    THEME_MODE_DARK,
    THEME_MODE_LIGHT,
  ];

  static final $core.List<ThemeMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ThemeMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ThemeMode._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
