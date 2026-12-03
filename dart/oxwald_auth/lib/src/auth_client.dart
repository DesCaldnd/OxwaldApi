import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:grpc/grpc.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;

import 'android_sso.dart';
import 'desktop_sso.dart';
import 'device_key_manager.dart';
import 'loopback_oauth.dart';
import 'models.dart';
import 'offline_passport.dart';
import 'pkce.dart';
import 'secure_storage.dart';
import 'token_exchange.dart';

/// Configuration for [OxwaldAuthClient].
@immutable
class OxwaldAuthConfig {
  OxwaldAuthConfig({
    required this.clientId,
    required this.appId,
    Uri? issuerUri,
    this.defaultScopes = const <String>['openid', 'profile', 'email'],
    this.trustedAndroidCertSha256,
    this.androidIdPackageName = defaultOxwaldIdAndroidPackage,
    this.slidingRefreshWindow = TokenPair.slidingRefreshWindow,
    this.offlinePassportTtl = OfflinePassportData.defaultTtl,
    this.storageKeyPrefix = 'oxwald.auth',
    DateTime Function()? clock,
  })  : issuerUri = issuerUri ?? Uri.parse('https://oxwald.ru/pass'),
        clock = clock ?? DateTime.now;

  final Uri issuerUri;
  final String clientId;
  final String appId;
  final List<String> defaultScopes;
  final String? trustedAndroidCertSha256;
  final String androidIdPackageName;
  final Duration slidingRefreshWindow;
  final Duration offlinePassportTtl;
  final String storageKeyPrefix;
  final DateTime Function() clock;
}

/// Thin RPC adapter over `oxwald.id.v1.AuthService` for QR login and OfflinePassport issuance.
abstract interface class OxwaldAuthRpcClient {
  Future<proto.StartQrLoginResponse> startQrLogin(
    proto.StartQrLoginRequest request,
  );

  Stream<proto.PollQrLoginResponse> pollQrLogin(
    proto.PollQrLoginRequest request,
  );

  Future<proto.ApproveQrLoginResponse> approveQrLogin(
    proto.ApproveQrLoginRequest request, {
    String? accessToken,
  });

  Future<proto.IssueOfflinePassportResponse> issueOfflinePassport(
    proto.IssueOfflinePassportRequest request, {
    String? accessToken,
  });
}

/// Production gRPC implementation of [OxwaldAuthRpcClient] backed by [proto.AuthServiceClient].
class GrpcOxwaldAuthRpcClient implements OxwaldAuthRpcClient {
  const GrpcOxwaldAuthRpcClient(this._client);

  final proto.AuthServiceClient _client;

  @override
  Future<proto.StartQrLoginResponse> startQrLogin(
    proto.StartQrLoginRequest request,
  ) =>
      _client.startQrLogin(request);

  @override
  Stream<proto.PollQrLoginResponse> pollQrLogin(
    proto.PollQrLoginRequest request,
  ) =>
      _client.pollQrLogin(request);

  @override
  Future<proto.ApproveQrLoginResponse> approveQrLogin(
    proto.ApproveQrLoginRequest request, {
    String? accessToken,
  }) =>
      _client.approveQrLogin(request, options: _authOptions(accessToken));

  @override
  Future<proto.IssueOfflinePassportResponse> issueOfflinePassport(
    proto.IssueOfflinePassportRequest request, {
    String? accessToken,
  }) =>
      _client.issueOfflinePassport(request, options: _authOptions(accessToken));

  static CallOptions? _authOptions(String? accessToken) {
    if (accessToken == null || accessToken.isEmpty) return null;
    return CallOptions(
      metadata: <String, String>{'authorization': 'Bearer $accessToken'},
    );
  }
}

/// Primary authentication contract consumed by Oxwald Dart/Flutter applications.
abstract interface class OxwaldAuth {
  AuthState get currentState;

  Stream<AuthState> get authStateStream;

  Future<AuthState> signIn({List<String>? scopes});

  Future<AuthState> refreshSession();

  Future<AuthState> restoreSession();

  Future<void> signOut();

  Future<proto.StartQrLoginResponse> startQrLogin({
    required PkceChallenge pkce,
    List<String>? scopes,
    String deviceName = '',
  });

  Stream<proto.QrLoginStatus> pollQrLogin(String challengeId);

  Future<bool> approveQrLogin({
    required String challengeId,
    required int selectedNumber,
    bool approve = true,
  });

  Future<void> dispose();
}

/// Full pure-Dart implementation of [OxwaldAuth] supporting 1-click Android/Desktop SSO,
/// RFC 8252 loopback OAuth fallback, Ed25519 device-bound sessions, QR login, and OfflinePassport.
class OxwaldAuthClient implements OxwaldAuth {
  OxwaldAuthClient({
    required this.config,
    required SecureStorage storage,
    required OxwaldTokenClient tokenClient,
    required OfflinePassportVerifier passportVerifier,
    DeviceKeyManager? deviceKeyManager,
    AndroidSsoBridge? androidSsoBridge,
    DesktopSsoBroker? desktopSsoBroker,
    LoopbackOAuthFallback? loopbackFallback,
    OxwaldAuthRpcClient? rpcClient,
    proto.AuthServiceClient? grpcAuthClient,
  })  : _storage = storage,
        _tokenClient = tokenClient,
        _passportVerifier = passportVerifier,
        _deviceKeyManager = deviceKeyManager ??
            DeviceKeyManager(
              storage: storage,
              keyPrefix: '${config.storageKeyPrefix}.device',
            ),
        _androidSsoCoordinator = (androidSsoBridge != null &&
                config.trustedAndroidCertSha256 != null &&
                config.trustedAndroidCertSha256!.isNotEmpty)
            ? AndroidSsoCoordinator(
                bridge: androidSsoBridge,
                trustedCertSha256: config.trustedAndroidCertSha256!,
                packageName: config.androidIdPackageName,
              )
            : null,
        _desktopSsoBroker = desktopSsoBroker,
        _loopbackFallback = loopbackFallback,
        _rpcClient = rpcClient ??
            (grpcAuthClient != null
                ? GrpcOxwaldAuthRpcClient(grpcAuthClient)
                : null);

  final OxwaldAuthConfig config;
  final SecureStorage _storage;
  final OxwaldTokenClient _tokenClient;
  final OfflinePassportVerifier _passportVerifier;
  final DeviceKeyManager _deviceKeyManager;
  final AndroidSsoCoordinator? _androidSsoCoordinator;
  final DesktopSsoBroker? _desktopSsoBroker;
  final LoopbackOAuthFallback? _loopbackFallback;
  final OxwaldAuthRpcClient? _rpcClient;

  final StreamController<AuthState> _stateController =
      StreamController<AuthState>.broadcast();
  AuthState _currentState = const AuthState.unauthenticated();

  String get _tokensKey => '${config.storageKeyPrefix}.tokens';
  String get _principalKey => '${config.storageKeyPrefix}.principal';
  String get _passportKey => '${config.storageKeyPrefix}.offline_passport';

  @override
  AuthState get currentState => _currentState;

  @override
  Stream<AuthState> get authStateStream => _stateController.stream;

  void _emit(AuthState state) {
    _currentState = state;
    if (!_stateController.isClosed) {
      _stateController.add(state);
    }
  }

  @override
  Future<AuthState> signIn({List<String>? scopes}) async {
    final effectiveScopes = scopes ?? config.defaultScopes;
    final pkce = await PkceChallenge.generate();
    final state = PkceChallenge.generateState();

    String? authCode;
    String? redirectUri;

    // 1. Try Android 1-click SSO via trusted ru.oxwald.id APK.
    if (_androidSsoCoordinator != null) {
      final androidResult = await _androidSsoCoordinator.tryAuthorize(
        AndroidSsoRequest(
          clientId: config.clientId,
          codeChallenge: pkce.codeChallenge,
          codeChallengeMethod: pkce.method,
          scopes: effectiveScopes,
          state: state,
          packageName: config.androidIdPackageName,
        ),
      );
      if (androidResult != null) {
        authCode = androidResult.authorizationCode;
        redirectUri = androidResult.redirectUri;
      }
    }

    // 2. Try Desktop IPC SSO broker (Unix Domain Socket / Windows Named Pipe).
    if (authCode == null && _desktopSsoBroker != null) {
      if (await _desktopSsoBroker.isAvailable()) {
        final desktopResult = await _desktopSsoBroker.requestAuthorization(
          DesktopSsoRequest(
            clientId: config.clientId,
            codeChallenge: pkce.codeChallenge,
            codeChallengeMethod: pkce.method,
            scopes: effectiveScopes,
            state: state,
            appName: config.appId,
          ),
        );
        if (desktopResult != null) {
          authCode = desktopResult.authorizationCode;
          redirectUri = desktopResult.redirectUri;
        }
      }
    }

    // 3. Fallback to RFC 8252 loopback HTTP + system browser / Custom Tabs.
    if (authCode == null) {
      if (_loopbackFallback == null) {
        throw const AuthException(
          AuthErrorCode.ssoUnavailable,
          'No SSO broker or loopback OAuth fallback is configured',
        );
      }
      final loopbackResult = await _loopbackFallback.authorize(
        clientId: config.clientId,
        pkce: pkce,
        scopes: effectiveScopes,
        state: state,
      );
      authCode = loopbackResult.authorizationCode;
      redirectUri = loopbackResult.redirectUri.toString();
    }

    return _exchangeCodeAndPersist(
      code: authCode,
      codeVerifier: pkce.codeVerifier,
      redirectUri: redirectUri!,
    );
  }

  /// Completes sign-in using an authorization code obtained externally (e.g. from QR login).
  Future<AuthState> completeAuthorizationCodeSignIn({
    required String authorizationCode,
    required PkceChallenge pkce,
    String redirectUri = 'oxwald-sso://qr',
  }) =>
      _exchangeCodeAndPersist(
        code: authorizationCode,
        codeVerifier: pkce.codeVerifier,
        redirectUri: redirectUri,
      );

  Future<AuthState> _exchangeCodeAndPersist({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) async {
    final deviceId = await _deviceKeyManager.getOrCreateDeviceId();
    final devicePubKey = await _deviceKeyManager.getPublicKeyBytes();
    final proofMessage = DeviceKeyManager.buildProofMessage(
      action: 'exchange',
      deviceId: deviceId,
      clientId: config.clientId,
      bindingValue: code,
    );
    final proofSignature = await _deviceKeyManager.sign(proofMessage);

    final response = await _tokenClient.exchangeAuthorizationCode(
      clientId: config.clientId,
      code: code,
      codeVerifier: codeVerifier,
      redirectUri: redirectUri,
      deviceId: deviceId,
      devicePublicKey: devicePubKey,
      deviceProofSignature: proofSignature,
    );

    final passport = await _resolveAndVerifyPassport(
      candidate: response.offlinePassport,
      deviceId: deviceId,
      accessToken: response.tokenPair.accessToken,
    );

    await _persistSession(
      tokens: response.tokenPair,
      principal: response.principal,
      passport: passport,
    );

    final nextState = AuthState.authenticated(
      principal: response.principal,
      accessToken: response.tokenPair.accessToken,
    );
    _emit(nextState);
    return nextState;
  }

  @override
  Future<AuthState> refreshSession() async {
    final now = config.clock().toUtc();
    final tokens = await _readStoredTokens();
    if (tokens == null) {
      final offlineState = await _tryEnterOfflineState(now);
      if (offlineState != null) return offlineState;
      _emit(const AuthState.unauthenticated());
      return _currentState;
    }

    if (tokens.isRefreshExpired(now)) {
      await _clearSessionStorage();
      _emit(const AuthState.unauthenticated());
      return _currentState;
    }

    final deviceId = await _deviceKeyManager.getOrCreateDeviceId();
    final proofMessage = DeviceKeyManager.buildProofMessage(
      action: 'refresh',
      deviceId: deviceId,
      clientId: config.clientId,
      bindingValue: tokens.refreshToken,
    );
    final proofSignature = await _deviceKeyManager.sign(proofMessage);

    try {
      final response = await _tokenClient.refreshToken(
        clientId: config.clientId,
        refreshToken: tokens.refreshToken,
        deviceId: deviceId,
        deviceProofSignature: proofSignature,
      );

      final existingPassport = await _readStoredPassport();
      final updatedPassport = await _resolveAndVerifyPassport(
            candidate: response.offlinePassport,
            deviceId: deviceId,
            accessToken: response.tokenPair.accessToken,
          ) ??
          existingPassport;

      await _persistSession(
        tokens: response.tokenPair,
        principal: response.principal,
        passport: updatedPassport,
      );

      final nextState = AuthState.authenticated(
        principal: response.principal,
        accessToken: response.tokenPair.accessToken,
      );
      _emit(nextState);
      return nextState;
    } catch (error) {
      if (_isNetworkUnreachable(error)) {
        final offlineState = await _tryEnterOfflineState(now);
        if (offlineState != null) {
          return offlineState;
        }
      }
      rethrow;
    }
  }

  @override
  Future<AuthState> restoreSession() async {
    final now = config.clock().toUtc();
    final tokens = await _readStoredTokens();
    final principal = await _readStoredPrincipal();

    if (tokens != null && principal != null && !tokens.isAccessExpired(now)) {
      final state = AuthState.authenticated(
        principal: principal,
        accessToken: tokens.accessToken,
      );
      _emit(state);
      return state;
    }

    if (tokens != null && !tokens.isRefreshExpired(now)) {
      try {
        return await refreshSession();
      } catch (error) {
        if (_isNetworkUnreachable(error)) {
          final offlineState = await _tryEnterOfflineState(now);
          if (offlineState != null) return offlineState;
        }
        await _clearSessionStorage();
        _emit(const AuthState.unauthenticated());
        return _currentState;
      }
    }

    final offlineState = await _tryEnterOfflineState(now);
    if (offlineState != null) {
      return offlineState;
    }

    _emit(const AuthState.unauthenticated());
    return _currentState;
  }

  @override
  Future<void> signOut() async {
    final tokens = await _readStoredTokens();
    if (tokens != null) {
      try {
        await _tokenClient.revokeSession(
          clientId: config.clientId,
          refreshToken: tokens.refreshToken,
        );
      } catch (_) {
        // Best-effort server revocation; always clear local state.
      }
    }
    await _clearSessionStorage();
    _emit(const AuthState.unauthenticated());
  }

  @override
  Future<proto.StartQrLoginResponse> startQrLogin({
    required PkceChallenge pkce,
    List<String>? scopes,
    String deviceName = '',
  }) async {
    final rpc = _requireRpcClient();
    try {
      return await rpc.startQrLogin(
        proto.StartQrLoginRequest(
          clientId: config.clientId,
          codeChallenge: pkce.codeChallenge,
          codeChallengeMethod: pkce.method,
          scopes: scopes ?? config.defaultScopes,
          deviceName: deviceName,
        ),
      );
    } catch (e) {
      throw AuthException(
        AuthErrorCode.qrLoginFailed,
        'Failed to start QR login',
        cause: e,
      );
    }
  }

  @override
  Stream<proto.QrLoginStatus> pollQrLogin(String challengeId) {
    final rpc = _requireRpcClient();
    return rpc
        .pollQrLogin(proto.PollQrLoginRequest(challengeId: challengeId))
        .map((response) => response.status);
  }

  @override
  Future<bool> approveQrLogin({
    required String challengeId,
    required int selectedNumber,
    bool approve = true,
  }) async {
    final rpc = _requireRpcClient();
    final deviceId = await _deviceKeyManager.getOrCreateDeviceId();
    final approvalPayload = buildQrApprovalMessage(
      challengeId: challengeId,
      selectedNumber: selectedNumber,
      approverDeviceId: deviceId,
      approve: approve,
    );
    final signature = await _deviceKeyManager.sign(approvalPayload);

    final accessToken = switch (_currentState) {
      AuthAuthenticated(:final accessToken) => accessToken,
      _ => (await _readStoredTokens())?.accessToken,
    };

    try {
      final response = await rpc.approveQrLogin(
        proto.ApproveQrLoginRequest(
          challengeId: challengeId,
          selectedNumber: selectedNumber,
          approverDeviceId: deviceId,
          deviceSignatureEd25519: signature,
          approve: approve,
        ),
        accessToken: accessToken,
      );
      return response.approved;
    } catch (e) {
      throw AuthException(
        AuthErrorCode.qrLoginFailed,
        'Failed to approve QR login challenge',
        cause: e,
      );
    }
  }

  /// Builds the canonical message signed by the approver device's Ed25519 key during QR login.
  static Uint8List buildQrApprovalMessage({
    required String challengeId,
    required int selectedNumber,
    required String approverDeviceId,
    required bool approve,
  }) =>
      Uint8List.fromList(
        utf8.encode(
          'oxwald-qr-approve:v1:$challengeId:$selectedNumber:$approverDeviceId:${approve ? 'approve' : 'deny'}',
        ),
      );

  @override
  Future<void> dispose() async {
    await _stateController.close();
  }

  OxwaldAuthRpcClient _requireRpcClient() {
    final rpc = _rpcClient;
    if (rpc == null) {
      throw const AuthException(
        AuthErrorCode.qrLoginFailed,
        'No gRPC AuthService client configured for QR login',
      );
    }
    return rpc;
  }

  Future<OfflinePassportData?> _resolveAndVerifyPassport({
    required OfflinePassportData? candidate,
    required String deviceId,
    required String accessToken,
  }) async {
    var passport = candidate;
    if (passport == null && _rpcClient != null) {
      try {
        final response = await _rpcClient.issueOfflinePassport(
          proto.IssueOfflinePassportRequest(
            deviceId: deviceId,
            appId: config.appId,
          ),
          accessToken: accessToken,
        );
        if (response.hasPassport()) {
          passport = OfflinePassportData.fromProto(
            response.passport,
            appId: config.appId,
          );
        }
      } catch (_) {
        // Passport issuance is best-effort during online login/refresh.
      }
    }
    if (passport == null) return null;
    final verification = await _passportVerifier.verify(
      passport,
      now: config.clock().toUtc(),
      expectedDeviceId: deviceId,
    );
    return verification.isValid ? passport : null;
  }

  Future<AuthState?> _tryEnterOfflineState(DateTime now) async {
    final passport = await _readStoredPassport();
    if (passport == null) return null;

    final deviceId = await _deviceKeyManager.getOrCreateDeviceId();
    final verification = await _passportVerifier.verify(
      passport,
      now: now,
      expectedDeviceId: deviceId,
    );
    if (!verification.isValid) {
      return null;
    }

    final storedPrincipal = await _readStoredPrincipal();
    final principal = storedPrincipal ??
        passport.toPrincipal(
          overrideAppId: passport.appId.isEmpty ? config.appId : null,
        );
    final offlineState = AuthState.offlineAuthenticated(
      principal: principal,
      passport: passport,
    );
    _emit(offlineState);
    return offlineState;
  }

  Future<void> _persistSession({
    required TokenPair tokens,
    required AuthPrincipal principal,
    OfflinePassportData? passport,
  }) async {
    await _storage.write(_tokensKey, jsonEncode(tokens.toJson()));
    await _storage.write(_principalKey, jsonEncode(principal.toJson()));
    if (passport != null) {
      await _storage.write(_passportKey, jsonEncode(passport.toJson()));
    }
  }

  Future<void> _clearSessionStorage() async {
    await _storage.delete(_tokensKey);
    await _storage.delete(_principalKey);
    await _storage.delete(_passportKey);
  }

  Future<TokenPair?> _readStoredTokens() async {
    final raw = await _storage.read(_tokensKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, Object?>) return null;
      return TokenPair.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<AuthPrincipal?> _readStoredPrincipal() async {
    final raw = await _storage.read(_principalKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, Object?>) return null;
      return AuthPrincipal.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<OfflinePassportData?> _readStoredPassport() async {
    final raw = await _storage.read(_passportKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, Object?>) return null;
      return OfflinePassportData.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  static bool _isNetworkUnreachable(Object error) {
    if (error is AuthException &&
        error.code == AuthErrorCode.networkUnavailable) {
      return true;
    }
    if (error is SocketException ||
        error is http.ClientException ||
        error is TimeoutException) {
      return true;
    }
    if (error is GrpcError &&
        (error.code == StatusCode.unavailable ||
            error.code == StatusCode.deadlineExceeded)) {
      return true;
    }
    return false;
  }
}
