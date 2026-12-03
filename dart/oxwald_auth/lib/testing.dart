/// Testing utilities for applications integrating `oxwald_auth` without a live server.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;

import 'oxwald_auth.dart';

export 'src/secure_storage.dart' show InMemorySecureStorage;

/// Generates genuinely Ed25519-signed [OfflinePassportData] instances for unit tests.
class FakeOfflinePassportSigner {
  FakeOfflinePassportSigner({
    this.signingKeyId = 'test-key-1',
    Uint8List? seed,
    Ed25519? algorithm,
  })  : _seed = seed,
        _algorithm = algorithm ?? Ed25519();

  final String signingKeyId;
  final Uint8List? _seed;
  final Ed25519 _algorithm;
  SimpleKeyPair? _keyPair;

  Future<SimpleKeyPair> _ensureKeyPair() async {
    if (_keyPair != null) return _keyPair!;
    _keyPair = _seed != null
        ? await _algorithm.newKeyPairFromSeed(_seed)
        : await _algorithm.newKeyPair();
    return _keyPair!;
  }

  /// Returns the 32-byte Ed25519 public key to pass to [OfflinePassportVerifier].
  Future<Uint8List> get publicKeyBytes async {
    final pair = await _ensureKeyPair();
    final pub = await pair.extractPublicKey();
    return Uint8List.fromList(pub.bytes);
  }

  /// Creates an [OfflinePassportVerifier] preconfigured with this signer's public key.
  Future<OfflinePassportVerifier> createVerifier() async {
    final pub = await publicKeyBytes;
    return OfflinePassportVerifier(
      trustedPublicKeysById: <String, Uint8List>{signingKeyId: pub},
      defaultPublicKey: pub,
    );
  }

  /// Signs and returns a valid [OfflinePassportData] verifiable by [OfflinePassportVerifier].
  Future<OfflinePassportData> signPassport({
    required String userId,
    required String deviceId,
    String passportId = 'passport-test-1',
    String email = 'user@example.com',
    String displayName = 'Test User',
    String? familyId,
    List<String> teamIds = const <String>[],
    String appId = 'oxwald.test',
    proto.AppTier appTier = proto.AppTier.APP_TIER_ECOSYSTEM,
    Set<String> scopes = const <String>{'openid', 'profile', 'email'},
    DateTime? issuedAt,
    DateTime? expiresAt,
    Duration ttl = OfflinePassportData.defaultTtl,
  }) async {
    final issued = (issuedAt ?? DateTime.now()).toUtc();
    final expires = (expiresAt ?? issued.add(ttl)).toUtc();
    final payload = OfflinePassportCodec.encodeCanonicalPayload(
      passportId: passportId,
      userId: userId,
      deviceId: deviceId,
      email: email,
      displayName: displayName,
      familyId: familyId,
      teamIds: teamIds,
      appTier: appTier,
      scopes: scopes,
      issuedAt: issued,
      expiresAt: expires,
    );

    final pair = await _ensureKeyPair();
    final signature = await _algorithm.sign(payload, keyPair: pair);

    return OfflinePassportData(
      passportId: passportId,
      userId: userId,
      deviceId: deviceId,
      email: email,
      displayName: displayName,
      familyId: familyId,
      teamIds: teamIds,
      appId: appId,
      appTier: appTier,
      scopes: scopes,
      issuedAt: issued,
      expiresAt: expires,
      payload: payload,
      signature: Uint8List.fromList(signature.bytes),
      signingKeyId: signingKeyId,
    );
  }
}

/// Fake [OxwaldAuth] implementation for unit and widget tests without a running OxwaldId server.
class FakeOxwaldAuth implements OxwaldAuth {
  FakeOxwaldAuth({
    AuthState initialState = const AuthState.unauthenticated(),
    AuthPrincipal? defaultPrincipal,
    String defaultAccessToken = 'fake-access-token',
    this.approveQrResult = true,
  })  : _currentState = initialState,
        _defaultPrincipal = defaultPrincipal ?? _fallbackPrincipal,
        _defaultAccessToken = defaultAccessToken;

  static const AuthPrincipal _fallbackPrincipal = AuthPrincipal(
    userId: 'user-fake-1',
    deviceId: 'device-fake-1',
    appId: 'oxwald.test',
    appTier: proto.AppTier.APP_TIER_ECOSYSTEM,
    email: 'tester@example.com',
    displayName: 'Fake Tester',
    familyId: 'family-1',
    teams: <String, String>{'team-1': 'member'},
    scopes: <String>{'openid', 'profile', 'email'},
  );

  final StreamController<AuthState> _controller =
      StreamController<AuthState>.broadcast();
  AuthState _currentState;
  final AuthPrincipal _defaultPrincipal;
  final String _defaultAccessToken;

  int signInCalls = 0;
  int refreshCalls = 0;
  int restoreCalls = 0;
  int signOutCalls = 0;

  Exception? failNextSignIn;
  Exception? failNextRefresh;
  bool approveQrResult;
  proto.StartQrLoginResponse? nextQrStartResponse;
  Stream<proto.QrLoginStatus>? nextQrStatusStream;

  @override
  AuthState get currentState => _currentState;

  @override
  Stream<AuthState> get authStateStream => _controller.stream;

  void _emit(AuthState state) {
    _currentState = state;
    if (!_controller.isClosed) {
      _controller.add(state);
    }
  }

  /// Directly transitions into [AuthState.authenticated].
  AuthState simulateSignIn({
    AuthPrincipal? principal,
    String? accessToken,
  }) {
    final state = AuthState.authenticated(
      principal: principal ?? _defaultPrincipal,
      accessToken: accessToken ?? _defaultAccessToken,
    );
    _emit(state);
    return state;
  }

  /// Directly transitions into [AuthState.offlineAuthenticated].
  AuthState simulateOfflineMode({
    AuthPrincipal? principal,
    OfflinePassportData? passport,
  }) {
    final effectivePrincipal = principal ?? _currentState.principalOrNull ?? _defaultPrincipal;
    final now = DateTime.now().toUtc();
    final effectivePassport = passport ??
        OfflinePassportData(
          passportId: 'fake-passport-1',
          userId: effectivePrincipal.userId,
          deviceId: effectivePrincipal.deviceId,
          email: effectivePrincipal.email,
          displayName: effectivePrincipal.displayName,
          familyId: effectivePrincipal.familyId,
          teamIds: effectivePrincipal.teamIds.toList(),
          appId: effectivePrincipal.appId,
          appTier: effectivePrincipal.appTier,
          scopes: effectivePrincipal.scopes,
          issuedAt: now,
          expiresAt: now.add(OfflinePassportData.defaultTtl),
          payload: Uint8List(0),
          signature: Uint8List(64),
          signingKeyId: 'fake-key',
        );
    final state = AuthState.offlineAuthenticated(
      principal: effectivePrincipal,
      passport: effectivePassport,
    );
    _emit(state);
    return state;
  }

  /// Directly transitions into [AuthState.unauthenticated].
  void simulateSignOut() {
    _emit(const AuthState.unauthenticated());
  }

  /// Simulates refreshing the access token while keeping the current principal.
  AuthState simulateTokenRefresh({String? newAccessToken}) {
    final principal = _currentState.principalOrNull ?? _defaultPrincipal;
    final token = newAccessToken ?? 'fake-access-token-refreshed-${++refreshCalls}';
    final state = AuthState.authenticated(
      principal: principal,
      accessToken: token,
    );
    _emit(state);
    return state;
  }

  @override
  Future<AuthState> signIn({List<String>? scopes}) async {
    signInCalls++;
    if (failNextSignIn != null) {
      final err = failNextSignIn!;
      failNextSignIn = null;
      throw err;
    }
    return simulateSignIn();
  }

  @override
  Future<AuthState> refreshSession() async {
    if (failNextRefresh != null) {
      final err = failNextRefresh!;
      failNextRefresh = null;
      throw err;
    }
    if (_currentState is AuthUnauthenticated) {
      return _currentState;
    }
    return simulateTokenRefresh();
  }

  @override
  Future<AuthState> restoreSession() async {
    restoreCalls++;
    _emit(_currentState);
    return _currentState;
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
    simulateSignOut();
  }

  @override
  Future<proto.StartQrLoginResponse> startQrLogin({
    required PkceChallenge pkce,
    List<String>? scopes,
    String deviceName = '',
  }) async {
    return nextQrStartResponse ??
        proto.StartQrLoginResponse(
          challengeId: 'fake-qr-challenge-1',
          qrPayload: 'oxwald://qr/fake-qr-challenge-1',
          numberMatchingChoices: <int>[12, 42, 87],
          expectedNumber: 42,
        );
  }

  @override
  Stream<proto.QrLoginStatus> pollQrLogin(String challengeId) {
    return nextQrStatusStream ??
        Stream<proto.QrLoginStatus>.fromIterable(<proto.QrLoginStatus>[
          proto.QrLoginStatus(
            challengeId: challengeId,
            state: proto.QrLoginState.QR_LOGIN_STATE_PENDING,
          ),
          proto.QrLoginStatus(
            challengeId: challengeId,
            state: proto.QrLoginState.QR_LOGIN_STATE_APPROVED,
            authorizationCode: 'fake-qr-auth-code',
          ),
        ]);
  }

  @override
  Future<bool> approveQrLogin({
    required String challengeId,
    required int selectedNumber,
    bool approve = true,
  }) async =>
      approve && approveQrResult;

  @override
  Future<void> dispose() async {
    await _controller.close();
  }
}
