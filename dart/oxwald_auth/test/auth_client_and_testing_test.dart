import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:oxwald_auth/oxwald_auth.dart';
import 'package:oxwald_auth/testing.dart';
import 'package:test/test.dart';

class _StubAndroidBridge implements AndroidSsoBridge {
  _StubAndroidBridge({
    this.installed = true,
    this.certSha256 = 'trusted-cert',
    this.code = 'android-code',
  });

  final bool installed;
  final String certSha256;
  final String code;

  @override
  Future<bool> isPackageInstalled(String packageName) async => installed;

  @override
  Future<String?> getPackageSigningCertSha256(String packageName) async =>
      certSha256;

  @override
  Future<AndroidSsoResult?> launchSsoIntent(AndroidSsoRequest request) async =>
      AndroidSsoResult(authorizationCode: code, state: request.state);
}

class _StubTokenClient implements OxwaldTokenClient {
  _StubTokenClient({
    required this.onExchange,
    required this.onRefresh,
  });

  Future<TokenExchangeResponse> Function(String code, String deviceId)
      onExchange;
  Future<TokenExchangeResponse> Function(String refreshToken, String deviceId)
      onRefresh;

  int revokeCount = 0;

  @override
  Future<TokenExchangeResponse> exchangeAuthorizationCode({
    required String clientId,
    required String code,
    required String codeVerifier,
    required String redirectUri,
    required String deviceId,
    required Uint8List devicePublicKey,
    required Uint8List deviceProofSignature,
  }) =>
      onExchange(code, deviceId);

  @override
  Future<TokenExchangeResponse> refreshToken({
    required String clientId,
    required String refreshToken,
    required String deviceId,
    required Uint8List deviceProofSignature,
  }) =>
      onRefresh(refreshToken, deviceId);

  @override
  Future<void> revokeSession({
    required String clientId,
    required String refreshToken,
  }) async {
    revokeCount++;
  }
}

class _StubRpcClient implements OxwaldAuthRpcClient {
  _StubRpcClient({this.passportToIssue});

  OfflinePassport? passportToIssue;
  ApproveQrLoginRequest? lastApproveRequest;
  String? lastAccessToken;

  @override
  Future<StartQrLoginResponse> startQrLogin(StartQrLoginRequest request) async =>
      StartQrLoginResponse(
        challengeId: 'qr-chal-1',
        qrPayload: 'oxwald://qr/qr-chal-1',
        numberMatchingChoices: <int>[14, 53, 91],
        expectedNumber: 53,
      );

  @override
  Stream<PollQrLoginResponse> pollQrLogin(PollQrLoginRequest request) =>
      Stream<PollQrLoginResponse>.fromIterable(<PollQrLoginResponse>[
        PollQrLoginResponse(
          status: QrLoginStatus(
            challengeId: request.challengeId,
            state: QrLoginState.QR_LOGIN_STATE_SCANNED,
          ),
        ),
        PollQrLoginResponse(
          status: QrLoginStatus(
            challengeId: request.challengeId,
            state: QrLoginState.QR_LOGIN_STATE_APPROVED,
            authorizationCode: 'qr-approved-code',
          ),
        ),
      ]);

  @override
  Future<ApproveQrLoginResponse> approveQrLogin(
    ApproveQrLoginRequest request, {
    String? accessToken,
  }) async {
    lastApproveRequest = request;
    lastAccessToken = accessToken;
    return ApproveQrLoginResponse(approved: request.approve);
  }

  @override
  Future<IssueOfflinePassportResponse> issueOfflinePassport(
    IssueOfflinePassportRequest request, {
    String? accessToken,
  }) async {
    lastAccessToken = accessToken;
    return IssueOfflinePassportResponse(passport: passportToIssue);
  }
}

void main() {
  group('HttpOxwaldTokenClient', () {
    test('exchanges code, refreshes token with 180-day window, and revokes',
        () async {
      final now = DateTime.utc(2026, 7, 1, 10, 0, 0);
      final signer = FakeOfflinePassportSigner();
      final passport = await signer.signPassport(
        userId: 'u1',
        deviceId: 'd1',
        issuedAt: now,
      );

      final requests = <Uri>[];
      final mockHttp = MockClient((http.Request req) async {
        requests.add(req.url);
        if (req.url.path.endsWith('/revoke')) {
          return http.Response('', 204);
        }
        final body = jsonDecode(req.body) as Map<String, Object?>;
        final grantType = body['grant_type'];
        return http.Response(
          jsonEncode(<String, Object?>{
            'access_token':
                grantType == 'refresh_token' ? 'acc-refreshed' : 'acc-initial',
            'refresh_token':
                grantType == 'refresh_token' ? 'ref-rotated' : 'ref-initial',
            'expires_in': 900,
            'principal': const AuthPrincipal(
              userId: 'u1',
              deviceId: 'd1',
              appId: 'oxwald.player',
              appTier: AppTier.APP_TIER_ECOSYSTEM,
              email: 'u1@oxwald.ru',
            ).toJson(),
            'offline_passport': passport.toJson(),
          }),
          200,
        );
      });

      final client = HttpOxwaldTokenClient(
        issuerUri: Uri.parse('https://oxwald.ru/pass'),
        httpClient: mockHttp,
        clock: () => now,
      );

      final exchanged = await client.exchangeAuthorizationCode(
        clientId: 'oxwald.player',
        code: 'code-1',
        codeVerifier: 'verifier-1',
        redirectUri: 'http://127.0.0.1:9999/callback',
        deviceId: 'd1',
        devicePublicKey: Uint8List(32),
        deviceProofSignature: Uint8List(64),
      );
      expect(exchanged.tokenPair.accessToken, equals('acc-initial'));
      expect(
        exchanged.tokenPair.refreshExpiresAt,
        equals(now.add(const Duration(days: 180))),
      );
      expect(exchanged.offlinePassport?.passportId, equals(passport.passportId));

      final refreshed = await client.refreshToken(
        clientId: 'oxwald.player',
        refreshToken: 'ref-initial',
        deviceId: 'd1',
        deviceProofSignature: Uint8List(64),
      );
      expect(refreshed.tokenPair.accessToken, equals('acc-refreshed'));
      expect(refreshed.tokenPair.refreshToken, equals('ref-rotated'));

      await client.revokeSession(
        clientId: 'oxwald.player',
        refreshToken: 'ref-rotated',
      );
      expect(requests.last.path, equals('/pass/revoke'));
    });

    test('maps SocketException and HTTP 503 to AuthErrorCode.networkUnavailable',
        () async {
      final offlineHttp = MockClient(
        (_) async => throw const SocketException('Network unreachable'),
      );
      final client = HttpOxwaldTokenClient(
        issuerUri: Uri.parse('https://oxwald.ru/pass'),
        httpClient: offlineHttp,
      );

      await expectLater(
        () => client.refreshToken(
          clientId: 'c',
          refreshToken: 'r',
          deviceId: 'd',
          deviceProofSignature: Uint8List(64),
        ),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            AuthErrorCode.networkUnavailable,
          ),
        ),
      );

      final unavailableHttp = MockClient(
        (_) async => http.Response('Service Unavailable', 503),
      );
      final client503 = HttpOxwaldTokenClient(
        issuerUri: Uri.parse('https://oxwald.ru/pass'),
        httpClient: unavailableHttp,
      );
      await expectLater(
        () => client503.refreshToken(
          clientId: 'c',
          refreshToken: 'r',
          deviceId: 'd',
          deviceProofSignature: Uint8List(64),
        ),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            AuthErrorCode.networkUnavailable,
          ),
        ),
      );
    });
  });

  group('OxwaldAuthClient orchestration, sliding refresh & OfflinePassport', () {
    late FakeOfflinePassportSigner signer;
    late OfflinePassportVerifier verifier;
    late InMemorySecureStorage storage;
    late DateTime currentTime;

    setUp(() async {
      signer = FakeOfflinePassportSigner(signingKeyId: 'k-test');
      verifier = await signer.createVerifier();
      storage = InMemorySecureStorage();
      currentTime = DateTime.utc(2026, 8, 1, 12, 0, 0);
    });

    AuthPrincipal makePrincipal(String deviceId) => AuthPrincipal(
          userId: 'user-42',
          deviceId: deviceId,
          appId: 'oxwald.food',
          appTier: AppTier.APP_TIER_ECOSYSTEM,
          email: 'user42@oxwald.ru',
          familyId: 'fam-42',
          teams: const <String, String>{'team-1': 'admin'},
          scopes: const <String>{'openid', 'profile', 'food:write'},
        );

    test('signIn via Android SSO, sliding 180-day refresh, and offline fallback',
        () async {
      bool serverReachable = true;
      int refreshCounter = 0;

      final tokenClient = _StubTokenClient(
        onExchange: (String code, String deviceId) async {
          expect(code, equals('android-sso-code'));
          final passport = await signer.signPassport(
            userId: 'user-42',
            deviceId: deviceId,
            familyId: 'fam-42',
            teamIds: const <String>['team-1'],
            appId: 'oxwald.food',
            issuedAt: currentTime,
          );
          return TokenExchangeResponse(
            tokenPair: TokenPair(
              accessToken: 'acc-1',
              refreshToken: 'ref-1',
              accessExpiresAt: currentTime.add(const Duration(minutes: 15)),
              refreshExpiresAt: currentTime.add(const Duration(days: 180)),
            ),
            principal: makePrincipal(deviceId),
            offlinePassport: passport,
          );
        },
        onRefresh: (String refreshToken, String deviceId) async {
          if (!serverReachable) {
            throw const SocketException('Host unreachable');
          }
          refreshCounter++;
          final passport = await signer.signPassport(
            passportId: 'pass-refreshed-$refreshCounter',
            userId: 'user-42',
            deviceId: deviceId,
            familyId: 'fam-42',
            teamIds: const <String>['team-1'],
            appId: 'oxwald.food',
            issuedAt: currentTime,
          );
          return TokenExchangeResponse(
            tokenPair: TokenPair(
              accessToken: 'acc-refreshed-$refreshCounter',
              refreshToken: 'ref-rotated-$refreshCounter',
              accessExpiresAt: currentTime.add(const Duration(minutes: 15)),
              refreshExpiresAt: currentTime.add(const Duration(days: 180)),
            ),
            principal: makePrincipal(deviceId),
            offlinePassport: passport,
          );
        },
      );

      final client = OxwaldAuthClient(
        config: OxwaldAuthConfig(
          clientId: 'oxwald.food',
          appId: 'oxwald.food',
          trustedAndroidCertSha256: 'trusted-cert',
          clock: () => currentTime,
        ),
        storage: storage,
        tokenClient: tokenClient,
        passportVerifier: verifier,
        androidSsoBridge: _StubAndroidBridge(
          installed: true,
          certSha256: 'trusted-cert',
          code: 'android-sso-code',
        ),
      );

      final emitted = <AuthState>[];
      final sub = client.authStateStream.listen(emitted.add);

      // 1. Online sign-in via Android 1-click SSO.
      final signedIn = await client.signIn();
      expect(signedIn, isA<AuthAuthenticated>());
      expect((signedIn as AuthAuthenticated).accessToken, equals('acc-1'));

      // 2. Advance 100 days (within 180-day window) and refresh online -> slides window +180 days.
      currentTime = currentTime.add(const Duration(days: 100));
      final refreshed = await client.refreshSession();
      expect(refreshed, isA<AuthAuthenticated>());
      expect(
        (refreshed as AuthAuthenticated).accessToken,
        equals('acc-refreshed-1'),
      );

      // 3. Advance 10 days (passport valid for 30 days) and lose network -> offlineAuthenticated!
      currentTime = currentTime.add(const Duration(days: 10));
      serverReachable = false;
      final offlineState = await client.refreshSession();
      expect(offlineState, isA<AuthOfflineAuthenticated>());
      expect(client.currentState.isOffline, isTrue);
      expect(client.currentState.principalOrNull?.userId, equals('user-42'));

      // 4. Cold restart (restoreSession) while still offline -> stays offlineAuthenticated.
      final restoredOffline = await client.restoreSession();
      expect(restoredOffline, isA<AuthOfflineAuthenticated>());

      // 5. Advance past 30-day passport TTL while still offline -> cannot authenticate offline.
      currentTime = currentTime.add(const Duration(days: 25));
      await expectLater(
        () => client.refreshSession(),
        throwsA(isA<SocketException>()),
      );

      // 6. Sign out clears everything.
      await client.signOut();
      await pumpEventQueue();
      expect(client.currentState, isA<AuthUnauthenticated>());
      expect(tokenClient.revokeCount, equals(1));
      expect(emitted.last, isA<AuthUnauthenticated>());

      await sub.cancel();
      await client.dispose();
    });

    test('falls back from untrusted Android cert to loopback OAuth and issues passport via RPC',
        () async {
      final deviceKeyManager = DeviceKeyManager(storage: storage);
      final deviceId = await deviceKeyManager.getOrCreateDeviceId();
      final rpcPassport = await signer.signPassport(
        userId: 'user-42',
        deviceId: deviceId,
        appId: 'oxwald.food',
        issuedAt: currentTime,
      );
      final rpcClient = _StubRpcClient(passportToIssue: rpcPassport.toProto());

      final tokenClient = _StubTokenClient(
        onExchange: (String code, String devId) async {
          expect(code, equals('loopback-fallback-code'));
          return TokenExchangeResponse(
            tokenPair: TokenPair(
              accessToken: 'acc-loopback',
              refreshToken: 'ref-loopback',
              accessExpiresAt: currentTime.add(const Duration(minutes: 15)),
              refreshExpiresAt: currentTime.add(const Duration(days: 180)),
            ),
            principal: makePrincipal(devId),
          );
        },
        onRefresh: (_, __) => throw UnimplementedError(),
      );

      final loopback = LoopbackOAuthFallback(
        authorizationEndpoint: Uri.parse('https://oxwald.ru/pass/authorize'),
        browserLauncher: (Uri authUri) async {
          final redirectUri = Uri.parse(authUri.queryParameters['redirect_uri']!);
          final state = authUri.queryParameters['state']!;
          await http.get(
            redirectUri.replace(
              queryParameters: <String, String>{
                'code': 'loopback-fallback-code',
                'state': state,
              },
            ),
          );
        },
      );

      final client = OxwaldAuthClient(
        config: OxwaldAuthConfig(
          clientId: 'oxwald.food',
          appId: 'oxwald.food',
          trustedAndroidCertSha256: 'expected-trusted-cert',
          clock: () => currentTime,
        ),
        storage: storage,
        tokenClient: tokenClient,
        passportVerifier: verifier,
        deviceKeyManager: deviceKeyManager,
        androidSsoBridge: _StubAndroidBridge(
          installed: true,
          certSha256: 'untrusted-cert',
        ),
        loopbackFallback: loopback,
        rpcClient: rpcClient,
      );

      final state = await client.signIn();
      expect(state, isA<AuthAuthenticated>());
      expect(rpcClient.lastAccessToken, equals('acc-loopback'));

      // Restore session with non-expired access token succeeds without network.
      final restored = await client.restoreSession();
      expect(restored, isA<AuthAuthenticated>());
      await client.dispose();
    });

    test('QR login start, poll, approve with Ed25519 signature, and code exchange',
        () async {
      final deviceKeyManager = DeviceKeyManager(storage: storage);
      final rpcClient = _StubRpcClient();
      final tokenClient = _StubTokenClient(
        onExchange: (String code, String devId) async {
          expect(code, equals('qr-approved-code'));
          return TokenExchangeResponse(
            tokenPair: TokenPair(
              accessToken: 'acc-qr',
              refreshToken: 'ref-qr',
              accessExpiresAt: currentTime.add(const Duration(minutes: 15)),
              refreshExpiresAt: currentTime.add(const Duration(days: 180)),
            ),
            principal: makePrincipal(devId),
          );
        },
        onRefresh: (_, __) => throw UnimplementedError(),
      );

      final client = OxwaldAuthClient(
        config: OxwaldAuthConfig(
          clientId: 'oxwald.player',
          appId: 'oxwald.player',
          clock: () => currentTime,
        ),
        storage: storage,
        tokenClient: tokenClient,
        passportVerifier: verifier,
        deviceKeyManager: deviceKeyManager,
        rpcClient: rpcClient,
      );

      final pkce = await PkceChallenge.generate();
      final started = await client.startQrLogin(
        pkce: pkce,
        deviceName: 'Living Room PC',
      );
      expect(started.challengeId, equals('qr-chal-1'));
      expect(started.expectedNumber, equals(53));

      final approved = await client.approveQrLogin(
        challengeId: started.challengeId,
        selectedNumber: 53,
      );
      expect(approved, isTrue);

      // Verify the Ed25519 signature sent in ApproveQrLoginRequest.
      final req = rpcClient.lastApproveRequest!;
      final pubKey = await deviceKeyManager.getPublicKeyBytes();
      final expectedMsg = OxwaldAuthClient.buildQrApprovalMessage(
        challengeId: started.challengeId,
        selectedNumber: 53,
        approverDeviceId: req.approverDeviceId,
        approve: true,
      );
      expect(
        await deviceKeyManager.verify(
          message: expectedMsg,
          signature: req.deviceSignatureEd25519,
          publicKeyBytes: pubKey,
        ),
        isTrue,
      );

      final statuses = await client.pollQrLogin(started.challengeId).toList();
      expect(statuses.last.state, equals(QrLoginState.QR_LOGIN_STATE_APPROVED));

      final authed = await client.completeAuthorizationCodeSignIn(
        authorizationCode: statuses.last.authorizationCode,
        pkce: pkce,
      );
      expect(authed, isA<AuthAuthenticated>());
      await client.dispose();
    });
  });

  group('FakeOxwaldAuth (testing.dart)', () {
    test('simulates online login, token refresh, offline mode, QR, and sign-out',
        () async {
      final fake = FakeOxwaldAuth();
      final states = <AuthState>[];
      final sub = fake.authStateStream.listen(states.add);

      expect(fake.currentState, isA<AuthUnauthenticated>());

      final signedIn = await fake.signIn();
      expect(signedIn, isA<AuthAuthenticated>());
      expect(fake.signInCalls, equals(1));

      final refreshed = await fake.refreshSession();
      expect(
        (refreshed as AuthAuthenticated).accessToken,
        contains('refreshed'),
      );

      final offline = fake.simulateOfflineMode();
      expect(offline, isA<AuthOfflineAuthenticated>());
      expect(fake.currentState.isOffline, isTrue);

      final restored = await fake.restoreSession();
      expect(restored, isA<AuthOfflineAuthenticated>());
      expect(fake.restoreCalls, equals(1));

      final pkce = await PkceChallenge.generate();
      final qr = await fake.startQrLogin(pkce: pkce);
      expect(qr.challengeId, isNotEmpty);
      final qrStatuses = await fake.pollQrLogin(qr.challengeId).toList();
      expect(qrStatuses.last.state, equals(QrLoginState.QR_LOGIN_STATE_APPROVED));
      expect(
        await fake.approveQrLogin(challengeId: qr.challengeId, selectedNumber: 42),
        isTrue,
      );

      await fake.signOut();
      expect(fake.currentState, isA<AuthUnauthenticated>());
      expect(fake.signOutCalls, equals(1));
      expect(states.length, greaterThanOrEqualTo(5));

      fake.failNextSignIn = const AuthException(AuthErrorCode.cancelled, 'nope');
      await expectLater(() => fake.signIn(), throwsA(isA<AuthException>()));

      await sub.cancel();
      await fake.dispose();
    });
  });
}
