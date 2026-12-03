import 'dart:typed_data';

import 'package:oxwald_auth/oxwald_auth.dart';
import 'package:test/test.dart';

void main() {
  group('PkceChallenge', () {
    test('generates valid RFC 7636 verifier and S256 challenge', () async {
      final pkce = await PkceChallenge.generate();
      expect(pkce.method, equals('S256'));
      expect(pkce.codeVerifier.length, inInclusiveRange(43, 128));
      expect(pkce.codeChallenge, isNotEmpty);
      expect(pkce.codeChallenge.contains('='), isFalse);
      expect(pkce.codeVerifier.contains('='), isFalse);

      final recomputed = await PkceChallenge.fromVerifier(pkce.codeVerifier);
      expect(recomputed.codeChallenge, equals(pkce.codeChallenge));
    });

    test('matches RFC 7636 Appendix B S256 test vector', () async {
      const verifier = 'dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk';
      const expectedChallenge = 'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM';

      final pkce = await PkceChallenge.fromVerifier(verifier);
      expect(pkce.codeChallenge, equals(expectedChallenge));
    });

    test('rejects out-of-range byteLength and verifier length', () async {
      expect(() => PkceChallenge.generate(byteLength: 16), throwsRangeError);
      expect(() => PkceChallenge.generate(byteLength: 100), throwsRangeError);
      expect(() => PkceChallenge.fromVerifier('short'), throwsArgumentError);
    });

    test('generateState produces unique URL-safe nonces', () {
      final s1 = PkceChallenge.generateState();
      final s2 = PkceChallenge.generateState();
      expect(s1, isNot(equals(s2)));
      expect(s1.contains('='), isFalse);
    });
  });

  group('Models', () {
    test('AuthPrincipal JSON round-trip and helpers', () {
      const principal = AuthPrincipal(
        userId: 'usr-1',
        deviceId: 'dev-1',
        appId: 'oxwald.player',
        appTier: AppTier.APP_TIER_ECOSYSTEM,
        email: 'alex@oxwald.ru',
        displayName: 'Alex',
        familyId: 'fam-1',
        teams: <String, String>{'team-a': 'owner', 'team-b': 'member'},
        scopes: <String>{'openid', 'pulse:write'},
      );

      final roundTripped = AuthPrincipal.fromJson(principal.toJson());
      expect(roundTripped, equals(principal));
      expect(roundTripped.hashCode, equals(principal.hashCode));
      expect(roundTripped.isEcosystemTier, isTrue);
      expect(roundTripped.hasScope('pulse:write'), isTrue);
      expect(roundTripped.hasScope('vault:rw'), isFalse);
      expect(roundTripped.teamIds, equals(<String>{'team-a', 'team-b'}));
      expect(roundTripped.toString(), contains('usr-1'));

      final fromStringTier = AuthPrincipal.fromJson(<String, Object?>{
        'user_id': 'usr-2',
        'device_id': 'dev-2',
        'app_id': 'ext.app',
        'app_tier': 'EXTERNAL',
        'email': 'ext@example.com',
      });
      expect(fromStringTier.appTier, equals(AppTier.APP_TIER_EXTERNAL));
      expect(fromStringTier.isEcosystemTier, isFalse);
    });

    test('TokenPair JSON round-trip and expiration checks', () {
      final now = DateTime.utc(2026, 5, 1, 12, 0, 0);
      final pair = TokenPair(
        accessToken: 'acc-123',
        refreshToken: 'ref-456',
        accessExpiresAt: now.add(const Duration(minutes: 15)),
        refreshExpiresAt: now.add(TokenPair.slidingRefreshWindow),
      );

      final restored = TokenPair.fromJson(pair.toJson());
      expect(restored, equals(pair));
      expect(restored.hashCode, equals(pair.hashCode));
      expect(restored.isAccessExpired(now), isFalse);
      expect(
        restored.isAccessExpired(now.add(const Duration(minutes: 15))),
        isTrue,
      );
      expect(
        restored.isRefreshExpired(now.add(const Duration(days: 179))),
        isFalse,
      );
      expect(
        restored.isRefreshExpired(now.add(const Duration(days: 180))),
        isTrue,
      );
    });

    test('OfflinePassportData JSON and Protobuf round-trip', () {
      final issued = DateTime.utc(2026, 5, 1, 10, 0, 0);
      final expires = issued.add(OfflinePassportData.defaultTtl);
      final passport = OfflinePassportData(
        passportId: 'pass-1',
        userId: 'usr-1',
        deviceId: 'dev-1',
        email: 'alex@oxwald.ru',
        displayName: 'Alex',
        familyId: 'fam-1',
        teamIds: const <String>['team-1', 'team-2'],
        appId: 'oxwald.food',
        appTier: AppTier.APP_TIER_ECOSYSTEM,
        scopes: const <String>{'openid', 'food:write'},
        issuedAt: issued,
        expiresAt: expires,
        payload: Uint8List.fromList(<int>[1, 2, 3]),
        signature: Uint8List(64),
        signingKeyId: 'k1',
      );

      final fromJson = OfflinePassportData.fromJson(passport.toJson());
      expect(fromJson.passportId, equals(passport.passportId));
      expect(fromJson.teamIds, equals(passport.teamIds));
      expect(fromJson.scopes, equals(passport.scopes));
      expect(fromJson.familyId, equals('fam-1'));
      expect(fromJson.isExpired(issued.add(const Duration(days: 29))), isFalse);
      expect(fromJson.isExpired(issued.add(const Duration(days: 30))), isTrue);

      final fromProto = OfflinePassportData.fromProto(
        passport.toProto(),
        appId: 'oxwald.food',
      );
      expect(fromProto.userId, equals('usr-1'));
      expect(fromProto.deviceId, equals('dev-1'));
      expect(fromProto.signingKeyId, equals('k1'));

      final principal = fromProto.toPrincipal();
      expect(principal.userId, equals('usr-1'));
      expect(principal.teamIds, equals(<String>{'team-1', 'team-2'}));
    });

    test('AuthState variants expose status flags and principalOrNull', () {
      const principal = AuthPrincipal(
        userId: 'u1',
        deviceId: 'd1',
        appId: 'oxwald.audio',
        appTier: AppTier.APP_TIER_ECOSYSTEM,
        email: 'u1@example.com',
      );
      final passport = OfflinePassportData(
        passportId: 'p1',
        userId: 'u1',
        deviceId: 'd1',
        issuedAt: DateTime.utc(2026, 5, 1),
        expiresAt: DateTime.utc(2026, 5, 31),
        payload: Uint8List(0),
        signature: Uint8List(64),
      );

      const unauth = AuthState.unauthenticated();
      const online = AuthState.authenticated(
        principal: principal,
        accessToken: 'tok',
      );
      final offline = AuthState.offlineAuthenticated(
        principal: principal,
        passport: passport,
      );

      expect(unauth.isAuthenticated, isFalse);
      expect(unauth.principalOrNull, isNull);
      expect(unauth.toString(), contains('unauthenticated'));

      expect(online.isAuthenticated, isTrue);
      expect(online.isOnline, isTrue);
      expect(online.isOffline, isFalse);
      expect(online.principalOrNull, equals(principal));
      expect(online.toString(), contains('u1'));

      expect(offline.isAuthenticated, isTrue);
      expect(offline.isOnline, isFalse);
      expect(offline.isOffline, isTrue);
      expect(offline.principalOrNull, equals(principal));
      expect(offline.toString(), contains('offlineAuthenticated'));
    });

    test('InMemorySecureStorage supports CRUD and deleteAll', () async {
      final storage = InMemorySecureStorage();
      expect(await storage.read('k'), isNull);
      await storage.write('k', 'v1');
      expect(await storage.read('k'), equals('v1'));
      expect(storage.snapshot, equals(<String, String>{'k': 'v1'}));
      await storage.delete('k');
      expect(await storage.read('k'), isNull);
      await storage.write('a', '1');
      await storage.write('b', '2');
      await storage.deleteAll();
      expect(storage.snapshot, isEmpty);
    });
  });
}
