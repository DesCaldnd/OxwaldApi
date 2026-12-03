import 'package:meta/meta.dart';

import 'models.dart';

/// Standard Android package name for the OxwaldId hub application.
const String defaultOxwaldIdAndroidPackage = 'ru.oxwald.id';

/// Android Intent action for 1-click ecosystem SSO.
const String oxwaldAndroidSsoAction = 'ru.oxwald.id.ACTION_SSO_AUTH';

/// Parameters passed to the Android `ru.oxwald.id.ACTION_SSO_AUTH` Intent.
@immutable
class AndroidSsoRequest {
  const AndroidSsoRequest({
    required this.clientId,
    required this.codeChallenge,
    required this.scopes,
    required this.state,
    this.codeChallengeMethod = 'S256',
    this.packageName = defaultOxwaldIdAndroidPackage,
    this.action = oxwaldAndroidSsoAction,
  });

  final String clientId;
  final String codeChallenge;
  final String codeChallengeMethod;
  final List<String> scopes;
  final String state;
  final String packageName;
  final String action;
}

/// Result returned from the Android 1-click SSO Intent.
@immutable
class AndroidSsoResult {
  const AndroidSsoResult({
    required this.authorizationCode,
    required this.state,
    this.redirectUri = 'oxwald-sso://android',
  });

  final String authorizationCode;
  final String state;
  final String redirectUri;
}

/// Pluggable platform bridge for Android 1-click SSO via `ru.oxwald.id`.
///
/// Pure Dart defines the contract; Android Flutter apps implement this using
/// a MethodChannel/Pigeon calling `PackageManager` and `startActivityForResult`.
abstract interface class AndroidSsoBridge {
  /// Returns `true` if [packageName] (default `ru.oxwald.id`) is installed.
  Future<bool> isPackageInstalled(String packageName);

  /// Returns the SHA-256 fingerprint of the APK signing certificate for [packageName],
  /// or `null` if unavailable. Colons and casing are normalized by [AndroidSsoCoordinator].
  Future<String?> getPackageSigningCertSha256(String packageName);

  /// Launches `ru.oxwald.id.ACTION_SSO_AUTH` with PKCE parameters and returns the
  /// authorization code, or `null` if the user cancelled or the intent could not be resolved.
  Future<AndroidSsoResult?> launchSsoIntent(AndroidSsoRequest request);
}

/// Validates package presence and trusted APK signing certificate before invoking [AndroidSsoBridge].
class AndroidSsoCoordinator {
  const AndroidSsoCoordinator({
    required this.bridge,
    required this.trustedCertSha256,
    this.packageName = defaultOxwaldIdAndroidPackage,
  });

  final AndroidSsoBridge bridge;
  final String trustedCertSha256;
  final String packageName;

  /// Normalizes SHA-256 fingerprints by removing colons/whitespace and lowercasing.
  static String normalizeSha256(String fingerprint) =>
      fingerprint.replaceAll(RegExp(r'[:\s-]'), '').toLowerCase();

  /// Returns `true` only when `ru.oxwald.id` is installed AND its APK SHA-256
  /// certificate fingerprint matches [trustedCertSha256].
  Future<bool> isTrustedSsoAvailable() async {
    final installed = await bridge.isPackageInstalled(packageName);
    if (!installed) return false;
    final actualCert = await bridge.getPackageSigningCertSha256(packageName);
    if (actualCert == null || actualCert.isEmpty) return false;
    return normalizeSha256(actualCert) == normalizeSha256(trustedCertSha256);
  }

  /// Attempts Android 1-click SSO.
  ///
  /// Returns `null` when the OxwaldId app is absent or untrusted so the caller
  /// can fall back to browser/Custom Tabs OAuth. Throws [AuthException] on state mismatch.
  Future<AndroidSsoResult?> tryAuthorize(AndroidSsoRequest request) async {
    if (!await isTrustedSsoAvailable()) {
      return null;
    }
    final result = await bridge.launchSsoIntent(request);
    if (result == null) return null;
    if (result.state != request.state) {
      throw const AuthException(
        AuthErrorCode.invalidState,
        'Android SSO returned mismatched OAuth state',
      );
    }
    return result;
  }
}
