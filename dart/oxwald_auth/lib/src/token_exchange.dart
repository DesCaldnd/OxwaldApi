import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

import 'models.dart';

/// Result of exchanging an authorization code or refresh token with OxwaldId.
@immutable
class TokenExchangeResponse {
  const TokenExchangeResponse({
    required this.tokenPair,
    required this.principal,
    this.offlinePassport,
  });

  final TokenPair tokenPair;
  final AuthPrincipal principal;
  final OfflinePassportData? offlinePassport;
}

/// Abstract OAuth token endpoint client for code exchange, refresh, and revocation.
abstract interface class OxwaldTokenClient {
  Future<TokenExchangeResponse> exchangeAuthorizationCode({
    required String clientId,
    required String code,
    required String codeVerifier,
    required String redirectUri,
    required String deviceId,
    required Uint8List devicePublicKey,
    required Uint8List deviceProofSignature,
  });

  Future<TokenExchangeResponse> refreshToken({
    required String clientId,
    required String refreshToken,
    required String deviceId,
    required Uint8List deviceProofSignature,
  });

  Future<void> revokeSession({
    required String clientId,
    required String refreshToken,
  });
}

/// Pure-Dart HTTP implementation of [OxwaldTokenClient] using `package:http`.
class HttpOxwaldTokenClient implements OxwaldTokenClient {
  HttpOxwaldTokenClient({
    required this.issuerUri,
    http.Client? httpClient,
    this.timeout = const Duration(seconds: 15),
    this.defaultSlidingRefreshWindow = TokenPair.slidingRefreshWindow,
    DateTime Function()? clock,
  })  : _httpClient = httpClient ?? http.Client(),
        _ownsHttpClient = httpClient == null,
        _clock = clock ?? DateTime.now;

  final Uri issuerUri;
  final http.Client _httpClient;
  final bool _ownsHttpClient;
  final Duration timeout;
  final Duration defaultSlidingRefreshWindow;
  final DateTime Function() _clock;

  Uri get tokenEndpoint => _appendPath(issuerUri, 'token');
  Uri get revokeEndpoint => _appendPath(issuerUri, 'revoke');

  @override
  Future<TokenExchangeResponse> exchangeAuthorizationCode({
    required String clientId,
    required String code,
    required String codeVerifier,
    required String redirectUri,
    required String deviceId,
    required Uint8List devicePublicKey,
    required Uint8List deviceProofSignature,
  }) async {
    return _postTokenRequest(
      body: <String, Object?>{
        'grant_type': 'authorization_code',
        'client_id': clientId,
        'code': code,
        'code_verifier': codeVerifier,
        'redirect_uri': redirectUri,
        'device_id': deviceId,
        'device_public_key_ed25519': base64Encode(devicePublicKey),
        'device_proof_ed25519': base64Encode(deviceProofSignature),
      },
      failureCode: AuthErrorCode.tokenExchangeFailed,
    );
  }

  @override
  Future<TokenExchangeResponse> refreshToken({
    required String clientId,
    required String refreshToken,
    required String deviceId,
    required Uint8List deviceProofSignature,
  }) async {
    return _postTokenRequest(
      body: <String, Object?>{
        'grant_type': 'refresh_token',
        'client_id': clientId,
        'refresh_token': refreshToken,
        'device_id': deviceId,
        'device_proof_ed25519': base64Encode(deviceProofSignature),
      },
      failureCode: AuthErrorCode.refreshFailed,
    );
  }

  @override
  Future<void> revokeSession({
    required String clientId,
    required String refreshToken,
  }) async {
    try {
      await _httpClient
          .post(
            revokeEndpoint,
            headers: const <String, String>{
              'content-type': 'application/json',
              'accept': 'application/json',
            },
            body: jsonEncode(<String, Object?>{
              'client_id': clientId,
              'token': refreshToken,
              'token_type_hint': 'refresh_token',
            }),
          )
          .timeout(timeout);
    } on SocketException {
      // Best-effort revocation; local session is still cleared.
    } on http.ClientException {
      // Best-effort revocation; local session is still cleared.
    } on TimeoutException {
      // Best-effort revocation; local session is still cleared.
    }
  }

  Future<TokenExchangeResponse> _postTokenRequest({
    required Map<String, Object?> body,
    required AuthErrorCode failureCode,
  }) async {
    http.Response response;
    try {
      response = await _httpClient
          .post(
            tokenEndpoint,
            headers: const <String, String>{
              'content-type': 'application/json',
              'accept': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(timeout);
    } on SocketException catch (e) {
      throw AuthException(
        AuthErrorCode.networkUnavailable,
        'Identity server unreachable',
        cause: e,
      );
    } on http.ClientException catch (e) {
      throw AuthException(
        AuthErrorCode.networkUnavailable,
        'HTTP transport error contacting identity server',
        cause: e,
      );
    } on TimeoutException catch (e) {
      throw AuthException(
        AuthErrorCode.networkUnavailable,
        'Timed out contacting identity server',
        cause: e,
      );
    }

    if (response.statusCode >= 500) {
      throw AuthException(
        AuthErrorCode.networkUnavailable,
        'Identity server returned HTTP ${response.statusCode}',
      );
    }

    Map<String, Object?> json;
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, Object?>) {
        throw const FormatException('Expected JSON object');
      }
      json = decoded;
    } catch (e) {
      throw AuthException(
        failureCode,
        'Invalid JSON response from token endpoint (HTTP ${response.statusCode})',
        cause: e,
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final description = json['error_description'] ?? json['error'] ?? 'HTTP ${response.statusCode}';
      throw AuthException(failureCode, 'Token request failed: $description');
    }

    final now = _clock().toUtc();
    final accessToken = json['access_token'] as String?;
    final refreshToken = json['refresh_token'] as String?;
    if (accessToken == null ||
        accessToken.isEmpty ||
        refreshToken == null ||
        refreshToken.isEmpty) {
      throw AuthException(
        failureCode,
        'Token endpoint response missing access_token or refresh_token',
      );
    }

    final accessExpiresIn = (json['expires_in'] as num?)?.toInt() ?? 900;
    final refreshExpiresIn = (json['refresh_expires_in'] as num?)?.toInt();
    final refreshExpiresAt = refreshExpiresIn != null
        ? now.add(Duration(seconds: refreshExpiresIn))
        : now.add(defaultSlidingRefreshWindow);

    final rawPrincipal = json['principal'];
    if (rawPrincipal is! Map<String, Object?>) {
      throw AuthException(
        failureCode,
        'Token endpoint response missing principal object',
      );
    }
    final principal = AuthPrincipal.fromJson(rawPrincipal);

    OfflinePassportData? passport;
    final rawPassport = json['offline_passport'];
    if (rawPassport is Map<String, Object?>) {
      passport = OfflinePassportData.fromJson(rawPassport);
    }

    return TokenExchangeResponse(
      tokenPair: TokenPair(
        accessToken: accessToken,
        refreshToken: refreshToken,
        accessExpiresAt: now.add(Duration(seconds: accessExpiresIn)),
        refreshExpiresAt: refreshExpiresAt,
      ),
      principal: principal,
      offlinePassport: passport,
    );
  }

  static Uri _appendPath(Uri base, String segment) {
    final normalized = base.path.endsWith('/')
        ? '${base.path}$segment'
        : '${base.path}/$segment';
    return base.replace(path: normalized);
  }

  void close() {
    if (_ownsHttpClient) {
      _httpClient.close();
    }
  }
}
