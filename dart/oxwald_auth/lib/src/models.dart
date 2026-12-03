import 'dart:convert';
import 'dart:typed_data';

import 'package:meta/meta.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;

/// Categorized error codes produced by the Oxwald authentication SDK.
enum AuthErrorCode {
  cancelled,
  invalidState,
  ssoUnavailable,
  untrustedSigner,
  tokenExchangeFailed,
  refreshFailed,
  networkUnavailable,
  invalidPassport,
  expiredPassport,
  qrLoginFailed,
  storageError,
}

/// Exception thrown by authentication operations.
class AuthException implements Exception {
  const AuthException(
    this.code,
    this.message, {
    this.cause,
  });

  final AuthErrorCode code;
  final String message;
  final Object? cause;

  @override
  String toString() => 'AuthException(${code.name}): $message';
}

/// Authenticated identity principal extracted from tokens or an offline passport.
@immutable
class AuthPrincipal {
  const AuthPrincipal({
    required this.userId,
    required this.deviceId,
    required this.appId,
    required this.appTier,
    required this.email,
    this.displayName = '',
    this.familyId,
    this.teams = const <String, String>{},
    this.scopes = const <String>{},
  });

  final String userId;
  final String deviceId;
  final String appId;
  final proto.AppTier appTier;
  final String email;
  final String displayName;
  final String? familyId;

  /// Team membership map: `teamId -> role`.
  final Map<String, String> teams;

  /// Granted OAuth scopes.
  final Set<String> scopes;

  Set<String> get teamIds => teams.keys.toSet();

  bool hasScope(String scope) => scopes.contains(scope);

  bool get isEcosystemTier => appTier == proto.AppTier.APP_TIER_ECOSYSTEM;

  Map<String, Object?> toJson() => <String, Object?>{
        'user_id': userId,
        'device_id': deviceId,
        'app_id': appId,
        'app_tier': appTier.value,
        'email': email,
        'display_name': displayName,
        'family_id': familyId,
        'teams': teams,
        'scopes': scopes.toList()..sort(),
      };

  factory AuthPrincipal.fromJson(Map<String, Object?> json) {
    final rawTeams = json['teams'];
    final teams = <String, String>{};
    if (rawTeams is Map) {
      for (final entry in rawTeams.entries) {
        teams[entry.key.toString()] = entry.value.toString();
      }
    }
    final rawScopes = json['scopes'];
    final scopes = <String>{};
    if (rawScopes is Iterable) {
      for (final item in rawScopes) {
        scopes.add(item.toString());
      }
    }
    final rawTier = json['app_tier'];
    final tier = rawTier is int
        ? (proto.AppTier.valueOf(rawTier) ?? proto.AppTier.APP_TIER_UNSPECIFIED)
        : _parseTierString(rawTier?.toString());

    return AuthPrincipal(
      userId: (json['user_id'] ?? '').toString(),
      deviceId: (json['device_id'] ?? '').toString(),
      appId: (json['app_id'] ?? '').toString(),
      appTier: tier,
      email: (json['email'] ?? '').toString(),
      displayName: (json['display_name'] ?? '').toString(),
      familyId: json['family_id'] == null || json['family_id'] == ''
          ? null
          : json['family_id'].toString(),
      teams: Map<String, String>.unmodifiable(teams),
      scopes: Set<String>.unmodifiable(scopes),
    );
  }

  static proto.AppTier _parseTierString(String? value) {
    switch (value?.toUpperCase()) {
      case 'ECOSYSTEM':
      case 'APP_TIER_ECOSYSTEM':
        return proto.AppTier.APP_TIER_ECOSYSTEM;
      case 'EXTERNAL':
      case 'APP_TIER_EXTERNAL':
        return proto.AppTier.APP_TIER_EXTERNAL;
      default:
        return proto.AppTier.APP_TIER_UNSPECIFIED;
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AuthPrincipal) return false;
    return userId == other.userId &&
        deviceId == other.deviceId &&
        appId == other.appId &&
        appTier == other.appTier &&
        email == other.email &&
        displayName == other.displayName &&
        familyId == other.familyId &&
        _mapEquals(teams, other.teams) &&
        _setEquals(scopes, other.scopes);
  }

  @override
  int get hashCode => Object.hash(
        userId,
        deviceId,
        appId,
        appTier,
        email,
        displayName,
        familyId,
        Object.hashAllUnordered(
          teams.entries.map((e) => Object.hash(e.key, e.value)),
        ),
        Object.hashAllUnordered(scopes),
      );

  @override
  String toString() =>
      'AuthPrincipal(userId: $userId, deviceId: $deviceId, appId: $appId, tier: ${appTier.name})';
}

/// Device-bound OAuth token pair with sliding 180-day refresh lifetime.
@immutable
class TokenPair {
  const TokenPair({
    required this.accessToken,
    required this.refreshToken,
    required this.accessExpiresAt,
    required this.refreshExpiresAt,
  });

  /// Default sliding lifetime for ecosystem device-bound refresh tokens.
  static const Duration slidingRefreshWindow = Duration(days: 180);

  final String accessToken;
  final String refreshToken;
  final DateTime accessExpiresAt;
  final DateTime refreshExpiresAt;

  bool isAccessExpired(
    DateTime now, {
    Duration leeway = const Duration(seconds: 30),
  }) =>
      !now.toUtc().add(leeway).isBefore(accessExpiresAt.toUtc());

  bool isRefreshExpired(DateTime now) =>
      !now.toUtc().isBefore(refreshExpiresAt.toUtc());

  Map<String, Object?> toJson() => <String, Object?>{
        'access_token': accessToken,
        'refresh_token': refreshToken,
        'access_expires_at': accessExpiresAt.toUtc().toIso8601String(),
        'refresh_expires_at': refreshExpiresAt.toUtc().toIso8601String(),
      };

  factory TokenPair.fromJson(Map<String, Object?> json) => TokenPair(
        accessToken: json['access_token']! as String,
        refreshToken: json['refresh_token']! as String,
        accessExpiresAt:
            DateTime.parse(json['access_expires_at']! as String).toUtc(),
        refreshExpiresAt:
            DateTime.parse(json['refresh_expires_at']! as String).toUtc(),
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TokenPair &&
        accessToken == other.accessToken &&
        refreshToken == other.refreshToken &&
        accessExpiresAt.toUtc() == other.accessExpiresAt.toUtc() &&
        refreshExpiresAt.toUtc() == other.refreshExpiresAt.toUtc();
  }

  @override
  int get hashCode => Object.hash(
        accessToken,
        refreshToken,
        accessExpiresAt.toUtc(),
        refreshExpiresAt.toUtc(),
      );
}

/// Server-signed Ed25519 certificate enabling offline authentication (30-day TTL).
@immutable
class OfflinePassportData {
  OfflinePassportData({
    required this.passportId,
    required this.userId,
    required this.deviceId,
    required this.issuedAt,
    required this.expiresAt,
    required this.payload,
    required this.signature,
    this.email = '',
    this.displayName = '',
    this.familyId,
    List<String> teamIds = const <String>[],
    this.appId = '',
    this.appTier = proto.AppTier.APP_TIER_ECOSYSTEM,
    Set<String> scopes = const <String>{},
    this.signingKeyId = '',
  })  : teamIds = List<String>.unmodifiable(teamIds),
        scopes = Set<String>.unmodifiable(scopes);

  static const Duration defaultTtl = Duration(days: 30);

  final String passportId;
  final String userId;
  final String deviceId;
  final String email;
  final String displayName;
  final String? familyId;
  final List<String> teamIds;
  final String appId;
  final proto.AppTier appTier;
  final Set<String> scopes;
  final DateTime issuedAt;
  final DateTime expiresAt;
  final Uint8List payload;
  final Uint8List signature;
  final String signingKeyId;

  bool isExpired(DateTime now) => !now.toUtc().isBefore(expiresAt.toUtc());

  AuthPrincipal toPrincipal({String? overrideAppId}) => AuthPrincipal(
        userId: userId,
        deviceId: deviceId,
        appId: overrideAppId ?? appId,
        appTier: appTier,
        email: email,
        displayName: displayName,
        familyId: familyId,
        teams: Map<String, String>.unmodifiable(<String, String>{
          for (final id in teamIds) id: 'member',
        }),
        scopes: scopes,
      );

  proto.OfflinePassport toProto() => proto.OfflinePassport(
        passportId: passportId,
        userId: userId,
        deviceId: deviceId,
        email: email,
        displayName: displayName,
        familyId: familyId ?? '',
        teamIds: teamIds,
        appTier: appTier,
        scopes: scopes.toList()..sort(),
        issuedAt: proto.Timestamp.fromDateTime(issuedAt.toUtc()),
        expiresAt: proto.Timestamp.fromDateTime(expiresAt.toUtc()),
        payload: payload,
        serverSignatureEd25519: signature,
        signingKeyId: signingKeyId,
      );

  factory OfflinePassportData.fromProto(
    proto.OfflinePassport p, {
    String appId = '',
  }) =>
      OfflinePassportData(
        passportId: p.passportId,
        userId: p.userId,
        deviceId: p.deviceId,
        email: p.email,
        displayName: p.displayName,
        familyId: p.familyId.isEmpty ? null : p.familyId,
        teamIds: List<String>.from(p.teamIds),
        appId: appId,
        appTier: p.appTier,
        scopes: Set<String>.from(p.scopes),
        issuedAt: p.issuedAt.toDateTime(toLocal: false).toUtc(),
        expiresAt: p.expiresAt.toDateTime(toLocal: false).toUtc(),
        payload: Uint8List.fromList(p.payload),
        signature: Uint8List.fromList(p.serverSignatureEd25519),
        signingKeyId: p.signingKeyId,
      );

  Map<String, Object?> toJson() => <String, Object?>{
        'passport_id': passportId,
        'user_id': userId,
        'device_id': deviceId,
        'email': email,
        'display_name': displayName,
        'family_id': familyId,
        'team_ids': teamIds,
        'app_id': appId,
        'app_tier': appTier.value,
        'scopes': scopes.toList()..sort(),
        'issued_at': issuedAt.toUtc().toIso8601String(),
        'expires_at': expiresAt.toUtc().toIso8601String(),
        'payload': base64Encode(payload),
        'signature': base64Encode(signature),
        'signing_key_id': signingKeyId,
      };

  factory OfflinePassportData.fromJson(Map<String, Object?> json) {
    final rawTier = json['app_tier'];
    final tier = rawTier is int
        ? (proto.AppTier.valueOf(rawTier) ?? proto.AppTier.APP_TIER_UNSPECIFIED)
        : AuthPrincipal._parseTierString(rawTier?.toString());
    return OfflinePassportData(
      passportId: (json['passport_id'] ?? '').toString(),
      userId: (json['user_id'] ?? '').toString(),
      deviceId: (json['device_id'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      displayName: (json['display_name'] ?? '').toString(),
      familyId: json['family_id'] == null || json['family_id'] == ''
          ? null
          : json['family_id'].toString(),
      teamIds: (json['team_ids'] as List<Object?>? ?? const <Object?>[])
          .map((e) => e.toString())
          .toList(),
      appId: (json['app_id'] ?? '').toString(),
      appTier: tier,
      scopes: (json['scopes'] as List<Object?>? ?? const <Object?>[])
          .map((e) => e.toString())
          .toSet(),
      issuedAt: DateTime.parse(json['issued_at']! as String).toUtc(),
      expiresAt: DateTime.parse(json['expires_at']! as String).toUtc(),
      payload: Uint8List.fromList(base64Decode(json['payload']! as String)),
      signature: Uint8List.fromList(base64Decode(json['signature']! as String)),
      signingKeyId: (json['signing_key_id'] ?? '').toString(),
    );
  }
}

/// Sealed authentication state emitted by [OxwaldAuth].
@immutable
sealed class AuthState {
  const AuthState();

  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  const factory AuthState.authenticated({
    required AuthPrincipal principal,
    required String accessToken,
  }) = AuthAuthenticated;

  const factory AuthState.offlineAuthenticated({
    required AuthPrincipal principal,
    required OfflinePassportData passport,
  }) = AuthOfflineAuthenticated;

  bool get isAuthenticated => this is! AuthUnauthenticated;
  bool get isOnline => this is AuthAuthenticated;
  bool get isOffline => this is AuthOfflineAuthenticated;

  AuthPrincipal? get principalOrNull => switch (this) {
        AuthUnauthenticated() => null,
        AuthAuthenticated(:final principal) => principal,
        AuthOfflineAuthenticated(:final principal) => principal,
      };
}

/// No active session.
final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();

  @override
  bool operator ==(Object other) => other is AuthUnauthenticated;

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'AuthState.unauthenticated()';
}

/// Online authenticated session with an active access token.
final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated({
    required this.principal,
    required this.accessToken,
  });

  final AuthPrincipal principal;
  final String accessToken;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthAuthenticated &&
          principal == other.principal &&
          accessToken == other.accessToken);

  @override
  int get hashCode => Object.hash(principal, accessToken);

  @override
  String toString() => 'AuthState.authenticated(userId: ${principal.userId})';
}

/// Offline authenticated session backed by a verified [OfflinePassportData].
final class AuthOfflineAuthenticated extends AuthState {
  const AuthOfflineAuthenticated({
    required this.principal,
    required this.passport,
  });

  final AuthPrincipal principal;
  final OfflinePassportData passport;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthOfflineAuthenticated &&
          principal == other.principal &&
          passport.passportId == other.passport.passportId);

  @override
  int get hashCode => Object.hash(principal, passport.passportId);

  @override
  String toString() =>
      'AuthState.offlineAuthenticated(userId: ${principal.userId}, expiresAt: ${passport.expiresAt.toUtc().toIso8601String()})';
}

bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
  if (a.length != b.length) return false;
  for (final entry in a.entries) {
    if (!b.containsKey(entry.key) || b[entry.key] != entry.value) return false;
  }
  return true;
}

bool _setEquals<T>(Set<T> a, Set<T> b) =>
    a.length == b.length && a.containsAll(b);
