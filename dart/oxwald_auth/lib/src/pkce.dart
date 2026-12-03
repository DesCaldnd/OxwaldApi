import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:meta/meta.dart';

/// RFC 7636 PKCE challenge pair using S256 (`BASE64URL-ENCODE(SHA256(ASCII(verifier)))`).
@immutable
class PkceChallenge {
  const PkceChallenge({
    required this.codeVerifier,
    required this.codeChallenge,
    this.method = 'S256',
  });

  final String codeVerifier;
  final String codeChallenge;
  final String method;

  /// Generates a cryptographically random PKCE verifier and S256 challenge.
  ///
  /// [byteLength] must be between 32 and 96 bytes (producing 43–128 base64url chars).
  static Future<PkceChallenge> generate({
    int byteLength = 32,
    Random? random,
  }) async {
    if (byteLength < 32 || byteLength > 96) {
      throw RangeError.range(byteLength, 32, 96, 'byteLength');
    }
    final rng = random ?? Random.secure();
    final bytes = Uint8List(byteLength);
    for (var i = 0; i < byteLength; i++) {
      bytes[i] = rng.nextInt(256);
    }
    final verifier = _base64UrlNoPad(bytes);
    return fromVerifier(verifier);
  }

  /// Derives the S256 challenge from an existing RFC 7636 verifier string.
  static Future<PkceChallenge> fromVerifier(String verifier) async {
    if (verifier.length < 43 || verifier.length > 128) {
      throw ArgumentError.value(
        verifier.length,
        'verifier',
        'RFC 7636 code_verifier length must be between 43 and 128 characters',
      );
    }
    final hash = await Sha256().hash(ascii.encode(verifier));
    return PkceChallenge(
      codeVerifier: verifier,
      codeChallenge: _base64UrlNoPad(hash.bytes),
      method: 'S256',
    );
  }

  /// Generates a cryptographically random OAuth `state` nonce.
  static String generateState({int byteLength = 24, Random? random}) {
    final rng = random ?? Random.secure();
    final bytes = Uint8List(byteLength);
    for (var i = 0; i < byteLength; i++) {
      bytes[i] = rng.nextInt(256);
    }
    return _base64UrlNoPad(bytes);
  }

  static String _base64UrlNoPad(List<int> bytes) =>
      base64Url.encode(bytes).replaceAll('=', '');
}
