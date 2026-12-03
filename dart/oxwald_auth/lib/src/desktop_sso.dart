import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:meta/meta.dart';

import 'models.dart';

/// Default Windows Named Pipe path for the OxwaldId desktop SSO broker.
const String defaultWindowsSsoPipeName = r'\\.\pipe\oxwald-id-sso';

/// Maximum IPC message payload size (64 KiB).
const int maxDesktopSsoMessageBytes = 64 * 1024;

/// PKCE authorization request sent to the local desktop OxwaldId SSO broker.
@immutable
class DesktopSsoRequest {
  const DesktopSsoRequest({
    required this.clientId,
    required this.codeChallenge,
    required this.scopes,
    required this.state,
    this.codeChallengeMethod = 'S256',
    this.appName = '',
  });

  final String clientId;
  final String codeChallenge;
  final String codeChallengeMethod;
  final List<String> scopes;
  final String state;
  final String appName;

  Map<String, Object?> toJson() => <String, Object?>{
        'client_id': clientId,
        'code_challenge': codeChallenge,
        'code_challenge_method': codeChallengeMethod,
        'scopes': scopes,
        'state': state,
        if (appName.isNotEmpty) 'app_name': appName,
      };

  factory DesktopSsoRequest.fromJson(Map<String, Object?> json) =>
      DesktopSsoRequest(
        clientId: json['client_id']! as String,
        codeChallenge: json['code_challenge']! as String,
        codeChallengeMethod:
            (json['code_challenge_method'] ?? 'S256').toString(),
        scopes: (json['scopes'] as List<Object?>? ?? const <Object?>[])
            .map((e) => e.toString())
            .toList(),
        state: json['state']! as String,
        appName: (json['app_name'] ?? '').toString(),
      );
}

/// Authorization response returned by the local desktop OxwaldId SSO broker.
@immutable
class DesktopSsoResult {
  const DesktopSsoResult({
    required this.authorizationCode,
    required this.state,
    this.redirectUri = 'oxwald-sso://desktop',
  });

  final String authorizationCode;
  final String state;
  final String redirectUri;

  Map<String, Object?> toJson() => <String, Object?>{
        'authorization_code': authorizationCode,
        'state': state,
        'redirect_uri': redirectUri,
      };

  factory DesktopSsoResult.fromJson(Map<String, Object?> json) =>
      DesktopSsoResult(
        authorizationCode: json['authorization_code']! as String,
        state: json['state']! as String,
        redirectUri:
            (json['redirect_uri'] ?? 'oxwald-sso://desktop').toString(),
      );
}

/// Length-prefixed JSON wire codec shared by Unix Domain Socket and Windows Named Pipe brokers.
class DesktopSsoFraming {
  const DesktopSsoFraming._();

  /// Encodes a JSON map into a 4-byte big-endian length-prefixed UTF-8 frame.
  static Uint8List encode(Map<String, Object?> payload) {
    final body = utf8.encode(jsonEncode(payload));
    if (body.length > maxDesktopSsoMessageBytes) {
      throw const AuthException(
        AuthErrorCode.ssoUnavailable,
        'Desktop SSO message exceeds maximum frame size',
      );
    }
    final frame = Uint8List(4 + body.length);
    final header = ByteData.sublistView(frame, 0, 4);
    header.setUint32(0, body.length, Endian.big);
    frame.setRange(4, frame.length, body);
    return frame;
  }

  /// Decodes a complete 4-byte big-endian length-prefixed UTF-8 JSON frame.
  static Map<String, Object?> decode(Uint8List frame) {
    if (frame.length < 4) {
      throw const AuthException(
        AuthErrorCode.ssoUnavailable,
        'Truncated desktop SSO response header',
      );
    }
    final length = ByteData.sublistView(frame, 0, 4).getUint32(0, Endian.big);
    if (length == 0 || length > maxDesktopSsoMessageBytes) {
      throw const AuthException(
        AuthErrorCode.ssoUnavailable,
        'Invalid desktop SSO response length',
      );
    }
    if (frame.length < 4 + length) {
      throw const AuthException(
        AuthErrorCode.ssoUnavailable,
        'Truncated desktop SSO response body',
      );
    }
    final decoded = jsonDecode(utf8.decode(frame.sublist(4, 4 + length)));
    if (decoded is! Map<String, Object?>) {
      throw const AuthException(
        AuthErrorCode.ssoUnavailable,
        'Desktop SSO response is not a JSON object',
      );
    }
    return decoded;
  }
}

/// Abstract desktop IPC SSO broker interface (Linux/macOS Unix socket, Windows Named Pipe).
abstract interface class DesktopSsoBroker {
  /// Returns `true` if the local OxwaldId IPC broker appears reachable.
  Future<bool> isAvailable();

  /// Sends a PKCE authorization request to the local broker.
  ///
  /// Returns `null` if the broker is unavailable so the caller can fall back to loopback OAuth.
  Future<DesktopSsoResult?> requestAuthorization(DesktopSsoRequest request);
}

/// Pure-Dart Unix Domain Socket implementation of [DesktopSsoBroker].
///
/// Connects to `$XDG_RUNTIME_DIR/oxwald-id/sso.sock` (or a custom [socketPath])
/// using 4-byte big-endian length-prefixed JSON messages.
class UnixSocketSsoBroker implements DesktopSsoBroker {
  UnixSocketSsoBroker({
    String? socketPath,
    this.timeout = const Duration(seconds: 30),
    Map<String, String>? environment,
  }) : socketPath = socketPath ?? resolveDefaultSocketPath(environment);

  final String socketPath;
  final Duration timeout;

  /// Resolves `$XDG_RUNTIME_DIR/oxwald-id/sso.sock`, falling back to `/tmp/oxwald-id/sso.sock`.
  static String resolveDefaultSocketPath([Map<String, String>? environment]) {
    final env = environment ?? Platform.environment;
    final runtimeDir = env['XDG_RUNTIME_DIR'];
    if (runtimeDir != null && runtimeDir.isNotEmpty) {
      final trimmed = runtimeDir.endsWith('/')
          ? runtimeDir.substring(0, runtimeDir.length - 1)
          : runtimeDir;
      return '$trimmed/oxwald-id/sso.sock';
    }
    return '/tmp/oxwald-id/sso.sock';
  }

  @override
  Future<bool> isAvailable() async {
    if (socketPath.isEmpty) return false;
    final type = await FileSystemEntity.type(socketPath);
    return type != FileSystemEntityType.notFound;
  }

  @override
  Future<DesktopSsoResult?> requestAuthorization(
    DesktopSsoRequest request,
  ) async {
    if (!await isAvailable()) {
      return null;
    }
    Socket? socket;
    try {
      socket = await Socket.connect(
        InternetAddress(socketPath, type: InternetAddressType.unix),
        0,
        timeout: timeout,
      );
      socket.add(DesktopSsoFraming.encode(request.toJson()));
      await socket.flush();

      final responseMap = await _readFramedJson(socket).timeout(timeout);
      return _parseAndValidateResponse(responseMap, request.state);
    } on SocketException {
      return null;
    } on TimeoutException catch (e) {
      throw AuthException(
        AuthErrorCode.ssoUnavailable,
        'Desktop Unix socket SSO timed out',
        cause: e,
      );
    } finally {
      await socket?.close();
    }
  }

  Future<Map<String, Object?>> _readFramedJson(Socket socket) async {
    final buffer = BytesBuilder(copy: false);
    int? expectedLength;
    final completer = Completer<Map<String, Object?>>();

    late final StreamSubscription<Uint8List> sub;
    sub = socket.listen(
      (Uint8List chunk) {
        buffer.add(chunk);
        final current = buffer.toBytes();
        if (expectedLength == null && current.length >= 4) {
          expectedLength =
              ByteData.sublistView(current, 0, 4).getUint32(0, Endian.big);
          if (expectedLength == 0 ||
              expectedLength! > maxDesktopSsoMessageBytes) {
            if (!completer.isCompleted) {
              completer.completeError(
                const AuthException(
                  AuthErrorCode.ssoUnavailable,
                  'Invalid desktop SSO response length',
                ),
              );
            }
            sub.cancel();
            return;
          }
        }
        if (expectedLength != null && current.length >= 4 + expectedLength!) {
          if (!completer.isCompleted) {
            try {
              completer.complete(DesktopSsoFraming.decode(current));
            } catch (err, st) {
              completer.completeError(err, st);
            }
          }
          sub.cancel();
        }
      },
      onError: (Object err, StackTrace st) {
        if (!completer.isCompleted) {
          completer.completeError(err, st);
        }
      },
      onDone: () {
        if (!completer.isCompleted) {
          completer.completeError(
            const AuthException(
              AuthErrorCode.ssoUnavailable,
              'Desktop SSO socket closed before response completed',
            ),
          );
        }
      },
      cancelOnError: true,
    );

    return completer.future;
  }
}

/// Pluggable low-level transport for Windows Named Pipe IPC (`\\.\pipe\oxwald-id-sso`).
///
/// Windows applications can implement this using `dart:ffi` Win32 APIs
/// (`CreateFileW` / `TransactNamedPipe`) with DACL verification.
abstract interface class WindowsPipeTransport {
  Future<bool> isPipeAvailable(String pipeName);

  /// Sends a length-prefixed request frame and returns the complete response frame.
  Future<Uint8List?> sendAndReceive(
    String pipeName,
    Uint8List requestFrame,
    Duration timeout,
  );
}

/// Windows Named Pipe adapter implementing [DesktopSsoBroker] over a [WindowsPipeTransport].
class WindowsNamedPipeSsoBroker implements DesktopSsoBroker {
  const WindowsNamedPipeSsoBroker({
    required this.transport,
    this.pipeName = defaultWindowsSsoPipeName,
    this.timeout = const Duration(seconds: 30),
  });

  final WindowsPipeTransport transport;
  final String pipeName;
  final Duration timeout;

  @override
  Future<bool> isAvailable() => transport.isPipeAvailable(pipeName);

  @override
  Future<DesktopSsoResult?> requestAuthorization(
    DesktopSsoRequest request,
  ) async {
    if (!await isAvailable()) return null;
    final requestFrame = DesktopSsoFraming.encode(request.toJson());
    final responseFrame =
        await transport.sendAndReceive(pipeName, requestFrame, timeout);
    if (responseFrame == null) return null;
    final responseMap = DesktopSsoFraming.decode(responseFrame);
    return _parseAndValidateResponse(responseMap, request.state);
  }
}

DesktopSsoResult _parseAndValidateResponse(
  Map<String, Object?> response,
  String expectedState,
) {
  final error = response['error'];
  if (error != null && error.toString().isNotEmpty) {
    final errorCode = error.toString() == 'access_denied'
        ? AuthErrorCode.cancelled
        : AuthErrorCode.ssoUnavailable;
    throw AuthException(
      errorCode,
      'Desktop SSO broker error: ${response['error_description'] ?? error}',
    );
  }
  final result = DesktopSsoResult.fromJson(response);
  if (result.state != expectedState) {
    throw const AuthException(
      AuthErrorCode.invalidState,
      'Desktop SSO returned mismatched OAuth state',
    );
  }
  return result;
}
