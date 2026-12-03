import 'dart:async';
import 'dart:io';

import 'package:meta/meta.dart';

import 'models.dart';
import 'pkce.dart';

/// Callback that opens the given OAuth authorization URL in a system browser or Custom Tab.
typedef BrowserLauncher = Future<void> Function(Uri authorizationUrl);

/// Result captured by the RFC 8252 loopback HTTP callback server.
@immutable
class LoopbackOAuthResult {
  const LoopbackOAuthResult({
    required this.authorizationCode,
    required this.state,
    required this.redirectUri,
  });

  final String authorizationCode;
  final String state;
  final Uri redirectUri;
}

/// Pure-Dart RFC 8252 loopback HTTP OAuth fallback bound to `127.0.0.1:0` (ephemeral port).
class LoopbackOAuthFallback {
  const LoopbackOAuthFallback({
    required this.authorizationEndpoint,
    required this.browserLauncher,
    this.callbackPath = '/callback',
    this.timeout = const Duration(minutes: 3),
    this.successHtml = _defaultSuccessHtml,
    this.errorHtml = _defaultErrorHtml,
  });

  final Uri authorizationEndpoint;
  final BrowserLauncher browserLauncher;
  final String callbackPath;
  final Duration timeout;
  final String successHtml;
  final String errorHtml;

  static const String _defaultSuccessHtml =
      '<!doctype html><html><body><h2>Authentication complete</h2>'
      '<p>You may close this window and return to the application.</p></body></html>';

  static const String _defaultErrorHtml =
      '<!doctype html><html><body><h2>Authentication failed</h2>'
      '<p>You may close this window and retry in the application.</p></body></html>';

  /// Starts a local loopback HTTP server on `127.0.0.1:0`, invokes [browserLauncher],
  /// validates the returned OAuth `state`, and captures the authorization `code`.
  Future<LoopbackOAuthResult> authorize({
    required String clientId,
    required PkceChallenge pkce,
    required List<String> scopes,
    required String state,
  }) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final redirectUri = Uri(
      scheme: 'http',
      host: '127.0.0.1',
      port: server.port,
      path: callbackPath,
    );

    final authUri = authorizationEndpoint.replace(
      queryParameters: <String, String>{
        ...authorizationEndpoint.queryParameters,
        'response_type': 'code',
        'client_id': clientId,
        'redirect_uri': redirectUri.toString(),
        'code_challenge': pkce.codeChallenge,
        'code_challenge_method': pkce.method,
        'scope': scopes.join(' '),
        'state': state,
      },
    );

    final completer = Completer<LoopbackOAuthResult>();
    final sub = server.listen((HttpRequest request) async {
      if (request.uri.path != callbackPath) {
        request.response
          ..statusCode = HttpStatus.notFound
          ..write('Not Found');
        await request.response.close();
        return;
      }

      final params = request.uri.queryParameters;
      final error = params['error'];
      if (error != null && error.isNotEmpty) {
        request.response
          ..statusCode = HttpStatus.badRequest
          ..headers.contentType = ContentType.html
          ..write(errorHtml);
        await request.response.close();
        if (!completer.isCompleted) {
          completer.completeError(
            AuthException(
              error == 'access_denied'
                  ? AuthErrorCode.cancelled
                  : AuthErrorCode.tokenExchangeFailed,
              'OAuth authorization failed: ${params['error_description'] ?? error}',
            ),
          );
        }
        return;
      }

      final returnedState = params['state'];
      if (returnedState != state) {
        request.response
          ..statusCode = HttpStatus.badRequest
          ..headers.contentType = ContentType.html
          ..write(errorHtml);
        await request.response.close();
        if (!completer.isCompleted) {
          completer.completeError(
            const AuthException(
              AuthErrorCode.invalidState,
              'Loopback OAuth callback received mismatched state parameter',
            ),
          );
        }
        return;
      }

      final code = params['code'];
      if (code == null || code.isEmpty) {
        request.response
          ..statusCode = HttpStatus.badRequest
          ..headers.contentType = ContentType.html
          ..write(errorHtml);
        await request.response.close();
        if (!completer.isCompleted) {
          completer.completeError(
            const AuthException(
              AuthErrorCode.tokenExchangeFailed,
              'Loopback OAuth callback missing authorization code',
            ),
          );
        }
        return;
      }

      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.html
        ..write(successHtml);
      await request.response.close();

      if (!completer.isCompleted) {
        completer.complete(
          LoopbackOAuthResult(
            authorizationCode: code,
            state: returnedState!,
            redirectUri: redirectUri,
          ),
        );
      }
    });

    final resultFuture = completer.future.timeout(
      timeout,
      onTimeout: () => throw const AuthException(
        AuthErrorCode.cancelled,
        'Loopback OAuth sign-in timed out waiting for browser callback',
      ),
    );
    // Attach an error handler eagerly so errors completed while browserLauncher
    // is still awaiting do not surface as unhandled zone exceptions.
    unawaited(resultFuture.then<void>((_) {}, onError: (_) {}));

    try {
      await browserLauncher(authUri);
      return await resultFuture;
    } finally {
      await sub.cancel();
      await server.close(force: true);
    }
  }
}
