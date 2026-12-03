import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:oxwald_auth/oxwald_auth.dart';
import 'package:test/test.dart';

class _FakeAndroidSsoBridge implements AndroidSsoBridge {
  _FakeAndroidSsoBridge({
    this.installed = true,
    this.certSha256,
    this.result,
  });

  final bool installed;
  final String? certSha256;
  final AndroidSsoResult? result;
  AndroidSsoRequest? lastRequest;

  @override
  Future<bool> isPackageInstalled(String packageName) async => installed;

  @override
  Future<String?> getPackageSigningCertSha256(String packageName) async =>
      certSha256;

  @override
  Future<AndroidSsoResult?> launchSsoIntent(AndroidSsoRequest request) async {
    lastRequest = request;
    return result;
  }
}

class _FakeWindowsPipeTransport implements WindowsPipeTransport {
  _FakeWindowsPipeTransport({
    this.available = true,
    this.responsePayload,
  });

  final bool available;
  final Map<String, Object?>? responsePayload;
  Map<String, Object?>? receivedRequest;

  @override
  Future<bool> isPipeAvailable(String pipeName) async => available;

  @override
  Future<Uint8List?> sendAndReceive(
    String pipeName,
    Uint8List requestFrame,
    Duration timeout,
  ) async {
    receivedRequest = DesktopSsoFraming.decode(requestFrame);
    if (responsePayload == null) return null;
    return DesktopSsoFraming.encode(responsePayload!);
  }
}

void main() {
  group('AndroidSsoCoordinator', () {
    const trustedFingerprint = 'AA:BB:CC:DD:EE:FF:00:11:22:33';

    test('authorizes when ru.oxwald.id is installed with matching cert',
        () async {
      final bridge = _FakeAndroidSsoBridge(
        installed: true,
        certSha256: 'aabbccddeeff00112233',
        result: const AndroidSsoResult(
          authorizationCode: 'android-code-1',
          state: 'st-1',
        ),
      );
      final coordinator = AndroidSsoCoordinator(
        bridge: bridge,
        trustedCertSha256: trustedFingerprint,
      );

      final res = await coordinator.tryAuthorize(
        const AndroidSsoRequest(
          clientId: 'oxwald.food',
          codeChallenge: 'chal-1',
          scopes: <String>['openid'],
          state: 'st-1',
        ),
      );

      expect(res, isNotNull);
      expect(res!.authorizationCode, equals('android-code-1'));
      expect(bridge.lastRequest?.action, equals(oxwaldAndroidSsoAction));
    });

    test('returns null on APK signing certificate mismatch', () async {
      final bridge = _FakeAndroidSsoBridge(
        installed: true,
        certSha256: 'deadbeef',
        result: const AndroidSsoResult(
          authorizationCode: 'should-not-use',
          state: 'st-1',
        ),
      );
      final coordinator = AndroidSsoCoordinator(
        bridge: bridge,
        trustedCertSha256: trustedFingerprint,
      );

      final res = await coordinator.tryAuthorize(
        const AndroidSsoRequest(
          clientId: 'oxwald.food',
          codeChallenge: 'chal-1',
          scopes: <String>['openid'],
          state: 'st-1',
        ),
      );

      expect(res, isNull);
      expect(bridge.lastRequest, isNull);
    });

    test('returns null when package is not installed', () async {
      final bridge = _FakeAndroidSsoBridge(installed: false);
      final coordinator = AndroidSsoCoordinator(
        bridge: bridge,
        trustedCertSha256: trustedFingerprint,
      );
      expect(await coordinator.isTrustedSsoAvailable(), isFalse);
    });

    test('throws invalidState when Android SSO returns mismatched state',
        () async {
      final bridge = _FakeAndroidSsoBridge(
        installed: true,
        certSha256: trustedFingerprint,
        result: const AndroidSsoResult(
          authorizationCode: 'code-1',
          state: 'wrong-state',
        ),
      );
      final coordinator = AndroidSsoCoordinator(
        bridge: bridge,
        trustedCertSha256: trustedFingerprint,
      );

      expect(
        () => coordinator.tryAuthorize(
          const AndroidSsoRequest(
            clientId: 'oxwald.food',
            codeChallenge: 'chal-1',
            scopes: <String>['openid'],
            state: 'expected-state',
          ),
        ),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            AuthErrorCode.invalidState,
          ),
        ),
      );
    });
  });

  group('UnixSocketSsoBroker (real Unix Domain Socket)', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('oxwald_sso_test_');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('resolveDefaultSocketPath respects XDG_RUNTIME_DIR', () {
      expect(
        UnixSocketSsoBroker.resolveDefaultSocketPath(
          <String, String>{'XDG_RUNTIME_DIR': '/run/user/1000/'},
        ),
        equals('/run/user/1000/oxwald-id/sso.sock'),
      );
      expect(
        UnixSocketSsoBroker.resolveDefaultSocketPath(<String, String>{}),
        equals('/tmp/oxwald-id/sso.sock'),
      );
    });

    test('exchanges length-prefixed PKCE JSON over real Unix socket', () async {
      final socketPath = '${tempDir.path}/sso.sock';
      final server = await ServerSocket.bind(
        InternetAddress(socketPath, type: InternetAddressType.unix),
        0,
      );

      DesktopSsoRequest? receivedReq;
      final serverSub = server.listen((Socket client) async {
        final builder = BytesBuilder(copy: false);
        await for (final chunk in client) {
          builder.add(chunk);
          final bytes = builder.toBytes();
          if (bytes.length >= 4) {
            final len = ByteData.sublistView(bytes, 0, 4).getUint32(0, Endian.big);
            if (bytes.length >= 4 + len) {
              receivedReq = DesktopSsoRequest.fromJson(
                DesktopSsoFraming.decode(bytes),
              );
              final responseFrame = DesktopSsoFraming.encode(<String, Object?>{
                'authorization_code': 'unix-auth-code-42',
                'state': receivedReq!.state,
                'redirect_uri': 'oxwald-sso://desktop',
              });
              // Write in two chunks to verify stream reassembly.
              client.add(responseFrame.sublist(0, 6));
              await client.flush();
              client.add(responseFrame.sublist(6));
              await client.flush();
              await client.close();
              break;
            }
          }
        }
      });

      try {
        final broker = UnixSocketSsoBroker(socketPath: socketPath);
        expect(await broker.isAvailable(), isTrue);

        final result = await broker.requestAuthorization(
          const DesktopSsoRequest(
            clientId: 'oxwald.player',
            codeChallenge: 'pkce-challenge-xyz',
            scopes: <String>['openid', 'profile'],
            state: 'state-unix-1',
            appName: 'oxwald.player',
          ),
        );

        expect(result, isNotNull);
        expect(result!.authorizationCode, equals('unix-auth-code-42'));
        expect(result.state, equals('state-unix-1'));
        expect(receivedReq?.clientId, equals('oxwald.player'));
        expect(receivedReq?.codeChallenge, equals('pkce-challenge-xyz'));
      } finally {
        await serverSub.cancel();
        await server.close();
      }
    });

    test('handles broker access_denied and missing socket cleanly', () async {
      final missingBroker = UnixSocketSsoBroker(
        socketPath: '${tempDir.path}/does_not_exist.sock',
      );
      expect(await missingBroker.isAvailable(), isFalse);
      expect(
        await missingBroker.requestAuthorization(
          const DesktopSsoRequest(
            clientId: 'c',
            codeChallenge: 'ch',
            scopes: <String>['openid'],
            state: 's',
          ),
        ),
        isNull,
      );

      final socketPath = '${tempDir.path}/deny.sock';
      final server = await ServerSocket.bind(
        InternetAddress(socketPath, type: InternetAddressType.unix),
        0,
      );
      final sub = server.listen((Socket client) async {
        client.listen((_) {});
        client.add(
          DesktopSsoFraming.encode(<String, Object?>{
            'error': 'access_denied',
            'error_description': 'User dismissed dialog',
          }),
        );
        await client.flush();
        await client.close();
      });

      try {
        final broker = UnixSocketSsoBroker(socketPath: socketPath);
        await expectLater(
          () => broker.requestAuthorization(
            const DesktopSsoRequest(
              clientId: 'c',
              codeChallenge: 'ch',
              scopes: <String>['openid'],
              state: 's',
            ),
          ),
          throwsA(
            isA<AuthException>().having(
              (e) => e.code,
              'code',
              AuthErrorCode.cancelled,
            ),
          ),
        );
      } finally {
        await sub.cancel();
        await server.close();
      }
    });
  });

  group('WindowsNamedPipeSsoBroker', () {
    test('sends framed request and validates state over pipe transport',
        () async {
      final transport = _FakeWindowsPipeTransport(
        available: true,
        responsePayload: <String, Object?>{
          'authorization_code': 'win-code-99',
          'state': 'win-state-1',
        },
      );
      final broker = WindowsNamedPipeSsoBroker(transport: transport);
      expect(await broker.isAvailable(), isTrue);

      final result = await broker.requestAuthorization(
        const DesktopSsoRequest(
          clientId: 'oxwald.torrent',
          codeChallenge: 'chal',
          scopes: <String>['openid'],
          state: 'win-state-1',
        ),
      );
      expect(result?.authorizationCode, equals('win-code-99'));
      expect(transport.receivedRequest?['client_id'], equals('oxwald.torrent'));
    });

    test('returns null when pipe is unavailable', () async {
      final broker = WindowsNamedPipeSsoBroker(
        transport: _FakeWindowsPipeTransport(available: false),
      );
      expect(
        await broker.requestAuthorization(
          const DesktopSsoRequest(
            clientId: 'c',
            codeChallenge: 'ch',
            scopes: <String>['openid'],
            state: 's',
          ),
        ),
        isNull,
      );
    });
  });

  group('LoopbackOAuthFallback (real RFC 8252 loopback HTTP server)', () {
    test('captures authorization code and validates state', () async {
      final pkce = await PkceChallenge.generate();
      const state = 'loopback-state-1';
      Uri? launchedUri;

      final fallback = LoopbackOAuthFallback(
        authorizationEndpoint: Uri.parse('https://oxwald.ru/pass/authorize'),
        browserLauncher: (Uri authUri) async {
          launchedUri = authUri;
          final redirectUri = Uri.parse(authUri.queryParameters['redirect_uri']!);
          // Also verify 404 on unknown path does not break the flow.
          final notFoundResp = await http.get(redirectUri.replace(path: '/other'));
          expect(notFoundResp.statusCode, equals(404));

          final callbackUri = redirectUri.replace(
            queryParameters: <String, String>{
              'code': 'loopback-code-123',
              'state': state,
            },
          );
          final resp = await http.get(callbackUri);
          expect(resp.statusCode, equals(200));
        },
      );

      final result = await fallback.authorize(
        clientId: 'oxwald.ibook',
        pkce: pkce,
        scopes: const <String>['openid', 'profile'],
        state: state,
      );

      expect(result.authorizationCode, equals('loopback-code-123'));
      expect(result.state, equals(state));
      expect(result.redirectUri.host, equals('127.0.0.1'));
      expect(result.redirectUri.port, greaterThan(0));
      expect(
        launchedUri?.queryParameters['code_challenge'],
        equals(pkce.codeChallenge),
      );
      expect(
        launchedUri?.queryParameters['code_challenge_method'],
        equals('S256'),
      );
    });

    test('rejects mismatched state with HTTP 400 and AuthErrorCode.invalidState',
        () async {
      final pkce = await PkceChallenge.generate();
      int? callbackStatus;

      final fallback = LoopbackOAuthFallback(
        authorizationEndpoint: Uri.parse('https://oxwald.ru/pass/authorize'),
        browserLauncher: (Uri authUri) async {
          final redirectUri = Uri.parse(authUri.queryParameters['redirect_uri']!);
          final resp = await http.get(
            redirectUri.replace(
              queryParameters: <String, String>{
                'code': 'code-1',
                'state': 'tampered-state',
              },
            ),
          );
          callbackStatus = resp.statusCode;
        },
      );

      await expectLater(
        () => fallback.authorize(
          clientId: 'oxwald.ibook',
          pkce: pkce,
          scopes: const <String>['openid'],
          state: 'expected-state',
        ),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            AuthErrorCode.invalidState,
          ),
        ),
      );
      expect(callbackStatus, equals(400));
    });

    test('maps access_denied error query parameter to AuthErrorCode.cancelled',
        () async {
      final pkce = await PkceChallenge.generate();
      final fallback = LoopbackOAuthFallback(
        authorizationEndpoint: Uri.parse('https://oxwald.ru/pass/authorize'),
        browserLauncher: (Uri authUri) async {
          final redirectUri = Uri.parse(authUri.queryParameters['redirect_uri']!);
          await http.get(
            redirectUri.replace(
              queryParameters: <String, String>{
                'error': 'access_denied',
                'error_description': 'User cancelled',
              },
            ),
          );
        },
      );

      await expectLater(
        () => fallback.authorize(
          clientId: 'oxwald.ibook',
          pkce: pkce,
          scopes: const <String>['openid'],
          state: 'st-1',
        ),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            AuthErrorCode.cancelled,
          ),
        ),
      );
    });
  });
}
