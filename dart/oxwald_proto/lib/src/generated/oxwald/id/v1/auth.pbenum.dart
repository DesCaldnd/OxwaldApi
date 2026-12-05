// This is a generated file - do not edit.
//
// Generated from oxwald/id/v1/auth.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Access tier distinguishing first-party ecosystem apps from external OAuth apps.
class AppTier extends $pb.ProtobufEnum {
  static const AppTier APP_TIER_UNSPECIFIED =
      AppTier._(0, _omitEnumNames ? '' : 'APP_TIER_UNSPECIFIED');
  static const AppTier APP_TIER_ECOSYSTEM =
      AppTier._(1, _omitEnumNames ? '' : 'APP_TIER_ECOSYSTEM');
  static const AppTier APP_TIER_EXTERNAL =
      AppTier._(2, _omitEnumNames ? '' : 'APP_TIER_EXTERNAL');

  static const $core.List<AppTier> values = <AppTier>[
    APP_TIER_UNSPECIFIED,
    APP_TIER_ECOSYSTEM,
    APP_TIER_EXTERNAL,
  ];

  static final $core.List<AppTier?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AppTier? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AppTier._(super.value, super.name);
}

/// Lifecycle state of a QR-based login challenge.
class QrLoginState extends $pb.ProtobufEnum {
  static const QrLoginState QR_LOGIN_STATE_UNSPECIFIED =
      QrLoginState._(0, _omitEnumNames ? '' : 'QR_LOGIN_STATE_UNSPECIFIED');
  static const QrLoginState QR_LOGIN_STATE_PENDING =
      QrLoginState._(1, _omitEnumNames ? '' : 'QR_LOGIN_STATE_PENDING');
  static const QrLoginState QR_LOGIN_STATE_SCANNED =
      QrLoginState._(2, _omitEnumNames ? '' : 'QR_LOGIN_STATE_SCANNED');
  static const QrLoginState QR_LOGIN_STATE_APPROVED =
      QrLoginState._(3, _omitEnumNames ? '' : 'QR_LOGIN_STATE_APPROVED');
  static const QrLoginState QR_LOGIN_STATE_DENIED =
      QrLoginState._(4, _omitEnumNames ? '' : 'QR_LOGIN_STATE_DENIED');
  static const QrLoginState QR_LOGIN_STATE_EXPIRED =
      QrLoginState._(5, _omitEnumNames ? '' : 'QR_LOGIN_STATE_EXPIRED');

  static const $core.List<QrLoginState> values = <QrLoginState>[
    QR_LOGIN_STATE_UNSPECIFIED,
    QR_LOGIN_STATE_PENDING,
    QR_LOGIN_STATE_SCANNED,
    QR_LOGIN_STATE_APPROVED,
    QR_LOGIN_STATE_DENIED,
    QR_LOGIN_STATE_EXPIRED,
  ];

  static final $core.List<QrLoginState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static QrLoginState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const QrLoginState._(super.value, super.name);
}

/// Category of a real-time revocation event.
class RevocationKind extends $pb.ProtobufEnum {
  static const RevocationKind REVOCATION_KIND_UNSPECIFIED =
      RevocationKind._(0, _omitEnumNames ? '' : 'REVOCATION_KIND_UNSPECIFIED');
  static const RevocationKind REVOCATION_KIND_DEVICE =
      RevocationKind._(1, _omitEnumNames ? '' : 'REVOCATION_KIND_DEVICE');
  static const RevocationKind REVOCATION_KIND_SESSION =
      RevocationKind._(2, _omitEnumNames ? '' : 'REVOCATION_KIND_SESSION');
  static const RevocationKind REVOCATION_KIND_USER =
      RevocationKind._(3, _omitEnumNames ? '' : 'REVOCATION_KIND_USER');
  static const RevocationKind REVOCATION_KIND_GROUP_MEMBERSHIP =
      RevocationKind._(
          4, _omitEnumNames ? '' : 'REVOCATION_KIND_GROUP_MEMBERSHIP');

  static const $core.List<RevocationKind> values = <RevocationKind>[
    REVOCATION_KIND_UNSPECIFIED,
    REVOCATION_KIND_DEVICE,
    REVOCATION_KIND_SESSION,
    REVOCATION_KIND_USER,
    REVOCATION_KIND_GROUP_MEMBERSHIP,
  ];

  static final $core.List<RevocationKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static RevocationKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RevocationKind._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
