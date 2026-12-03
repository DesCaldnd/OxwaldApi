# `dart/oxwald_auth` — AGENTS.md

## 1. Purpose

Pure-Dart authentication SDK for Oxwald ecosystem applications (Android, Linux, Windows, macOS, CLI/headless). Provides 1-click device SSO (`ru.oxwald.id` Android Intent and Desktop IPC), RFC 8252 loopback OAuth fallback, PKCE S256, Ed25519 device-bound 180-day sliding refresh sessions, QR login with number matching, and 30-day Ed25519-signed `OfflinePassport` verification.

## 2. Public API

Import `package:oxwald_auth/oxwald_auth.dart` (runtime) and `package:oxwald_auth/testing.dart` (unit tests).

- **Models & State:**
  - `AuthPrincipal { userId, deviceId, appId, appTier, email, displayName, familyId, teams, scopes }` (`hasScope`, `isEcosystemTier`, `teamIds`)
  - `AuthState` (sealed): `AuthState.unauthenticated()`, `AuthState.authenticated(principal, accessToken)`, `AuthState.offlineAuthenticated(principal, passport)`
  - `TokenPair { accessToken, refreshToken, accessExpiresAt, refreshExpiresAt }` (`slidingRefreshWindow = 180d`)
  - `OfflinePassportData { passportId, userId, deviceId, familyId, teamIds, issuedAt, expiresAt, payload, signature, signingKeyId }` (`defaultTtl = 30d`, `toProto()`, `fromProto()`)
  - `AuthException(AuthErrorCode, String)`
- **Client & Interfaces:**
  - `OxwaldAuth` / `OxwaldAuthClient(config, storage, tokenClient, passportVerifier, {deviceKeyManager, androidSsoBridge, desktopSsoBroker, loopbackFallback, rpcClient, grpcAuthClient})`
    - `AuthState get currentState`, `Stream<AuthState> get authStateStream`
    - `Future<AuthState> signIn({List<String>? scopes})`
    - `Future<AuthState> refreshSession()`
    - `Future<AuthState> restoreSession()`
    - `Future<void> signOut()`
    - `Future<StartQrLoginResponse> startQrLogin({required PkceChallenge pkce, List<String>? scopes, String deviceName = ''})`
    - `Stream<QrLoginStatus> pollQrLogin(String challengeId)`
    - `Future<bool> approveQrLogin({required String challengeId, required int selectedNumber, bool approve = true})`
    - `Future<AuthState> completeAuthorizationCodeSignIn({required String authorizationCode, required PkceChallenge pkce, String redirectUri})`
- **Transports, Crypto & Storage:**
  - `SecureStorage` + `InMemorySecureStorage`
  - `PkceChallenge.generate()` / `PkceChallenge.fromVerifier()` / `PkceChallenge.generateState()`
  - `DeviceKeyManager` (Ed25519 keypair + device ID persistence and signing)
  - `OfflinePassportVerifier` + `OfflinePassportCodec`
  - `AndroidSsoBridge` + `AndroidSsoCoordinator` (`ru.oxwald.id` + APK SHA-256 verification)
  - `DesktopSsoBroker` + `UnixSocketSsoBroker` (`$XDG_RUNTIME_DIR/oxwald-id/sso.sock`) + `WindowsNamedPipeSsoBroker` (`\\.\pipe\oxwald-id-sso`)
  - `LoopbackOAuthFallback` (RFC 8252 `127.0.0.1:0` HTTP server + `BrowserLauncher`)
  - `OxwaldTokenClient` + `HttpOxwaldTokenClient`
  - `OxwaldAuthRpcClient` + `GrpcOxwaldAuthRpcClient`
- **Testing (`package:oxwald_auth/testing.dart`):**
  - `FakeOxwaldAuth` (`simulateSignIn`, `simulateOfflineMode`, `simulateTokenRefresh`, `simulateSignOut`)
  - `FakeOfflinePassportSigner` (`signPassport`, `createVerifier`, `publicKeyBytes`)

## 3. Minimal Integration Example

```dart
import 'dart:typed_data';
import 'package:oxwald_auth/oxwald_auth.dart';

Future<OxwaldAuthClient> createAuthClient({
  required SecureStorage secureStorage,
  required Uint8List serverPassportEd25519PubKey,
  required BrowserLauncher openBrowser,
}) async {
  final issuer = Uri.parse('https://oxwald.ru/pass');
  final client = OxwaldAuthClient(
    config: OxwaldAuthConfig(
      issuerUri: issuer,
      clientId: 'oxwald.myapp',
      appId: 'oxwald.myapp',
      defaultScopes: const ['openid', 'profile', 'email'],
    ),
    storage: secureStorage,
    tokenClient: HttpOxwaldTokenClient(issuerUri: issuer),
    passportVerifier: OfflinePassportVerifier(
      defaultPublicKey: serverPassportEd25519PubKey,
    ),
    desktopSsoBroker: UnixSocketSsoBroker(),
    loopbackFallback: LoopbackOAuthFallback(
      authorizationEndpoint: issuer.replace(path: '${issuer.path}/authorize'),
      browserLauncher: openBrowser,
    ),
  );
  await client.restoreSession();
  return client;
}
```

## 4. Invariants and Constraints

- **Pure Dart only:** Zero dependency on Flutter SDK. Platform integrations (Keystore/Keychain, Android Intent, system browser, Windows Named Pipe) MUST be injected via interfaces.
- **No forced logout when offline:** If the identity server is unreachable during `refreshSession()` or `restoreSession()` and a valid unexpired `OfflinePassportData` (30-day TTL, verified Ed25519 signature, matching `deviceId`) exists, the client MUST transition to `AuthState.offlineAuthenticated` instead of clearing credentials.
- **Android SSO trust check:** `AndroidSsoCoordinator` MUST NOT launch `ru.oxwald.id.ACTION_SSO_AUTH` unless `ru.oxwald.id` is installed AND its APK SHA-256 certificate matches `trustedAndroidCertSha256`.
- **CSRF & PKCE:** Every SSO and loopback flow enforces PKCE `S256` and strict `state` equality.
- **Sliding refresh:** Device-bound refresh tokens use a 180-day sliding window; expired refresh tokens clear local token storage.
- **Lifecycle:** Always call `dispose()` when tearing down `OxwaldAuthClient` to close `authStateStream`.

## 5. Extension & Configuration Points

- **Secure storage:** Implement `SecureStorage` backed by `flutter_secure_storage` (Android Keystore, Linux libsecret, Windows DPAPI, macOS Keychain).
- **Android 1-click SSO:** Implement `AndroidSsoBridge` via MethodChannel/Pigeon and set `OxwaldAuthConfig.trustedAndroidCertSha256`.
- **Windows IPC SSO:** Implement `WindowsPipeTransport` with Win32 Named Pipe FFI and pass `WindowsNamedPipeSsoBroker`.
- **Browser launch:** Provide `BrowserLauncher` (e.g. `url_launcher` or Chrome Custom Tabs) to `LoopbackOAuthFallback`.
- **gRPC QR login & Passport RPC:** Pass a `proto.AuthServiceClient` via `grpcAuthClient` or a custom `OxwaldAuthRpcClient`.

## 6. Verification and Tests

Run static analysis and unit tests from `dart/oxwald_auth`:

```bash
dart analyze && dart test
```

For downstream app tests without a live identity server, inject `FakeOxwaldAuth` and `FakeOfflinePassportSigner` from `package:oxwald_auth/testing.dart`.
