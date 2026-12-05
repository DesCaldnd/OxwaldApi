// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/groups.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Distinguishes a single-per-user Family from multi-membership Teams.
class GroupType extends $pb.ProtobufEnum {
  static const GroupType GROUP_TYPE_UNSPECIFIED =
      GroupType._(0, _omitEnumNames ? '' : 'GROUP_TYPE_UNSPECIFIED');
  static const GroupType GROUP_TYPE_FAMILY =
      GroupType._(1, _omitEnumNames ? '' : 'GROUP_TYPE_FAMILY');
  static const GroupType GROUP_TYPE_TEAM =
      GroupType._(2, _omitEnumNames ? '' : 'GROUP_TYPE_TEAM');

  static const $core.List<GroupType> values = <GroupType>[
    GROUP_TYPE_UNSPECIFIED,
    GROUP_TYPE_FAMILY,
    GROUP_TYPE_TEAM,
  ];

  static final $core.List<GroupType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static GroupType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GroupType._(super.value, super.name);
}

/// Role assigned to a member within a Family or Team.
class GroupRole extends $pb.ProtobufEnum {
  static const GroupRole GROUP_ROLE_UNSPECIFIED =
      GroupRole._(0, _omitEnumNames ? '' : 'GROUP_ROLE_UNSPECIFIED');
  static const GroupRole GROUP_ROLE_OWNER =
      GroupRole._(1, _omitEnumNames ? '' : 'GROUP_ROLE_OWNER');
  static const GroupRole GROUP_ROLE_ADMIN =
      GroupRole._(2, _omitEnumNames ? '' : 'GROUP_ROLE_ADMIN');
  static const GroupRole GROUP_ROLE_MEMBER =
      GroupRole._(3, _omitEnumNames ? '' : 'GROUP_ROLE_MEMBER');
  static const GroupRole GROUP_ROLE_GUEST =
      GroupRole._(4, _omitEnumNames ? '' : 'GROUP_ROLE_GUEST');

  static const $core.List<GroupRole> values = <GroupRole>[
    GROUP_ROLE_UNSPECIFIED,
    GROUP_ROLE_OWNER,
    GROUP_ROLE_ADMIN,
    GROUP_ROLE_MEMBER,
    GROUP_ROLE_GUEST,
  ];

  static final $core.List<GroupRole?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static GroupRole? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GroupRole._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
