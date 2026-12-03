import 'package:oxwald_proto/oxwald_proto.dart';

/// Result of attempting to launch a file or URI via [PlatformIntentLauncher].
class LaunchResult {
  const LaunchResult({
    required this.launched,
    this.appId,
    this.target,
    this.errorMessage,
  });

  final bool launched;
  final String? appId;
  final String? target;
  final String? errorMessage;

  @override
  String toString() =>
      'LaunchResult(launched: $launched, appId: $appId, target: $target, errorMessage: $errorMessage)';
}

/// Platform-pluggable launcher for opening files (e.g. Android FileProvider
/// Intent or desktop URI/process invocation) and deep-link URIs.
abstract interface class PlatformIntentLauncher {
  Future<LaunchResult> openFileWithApp(
    AppManifest app,
    String path, {
    String? mimeType,
    String? actionId,
  });

  Future<LaunchResult> openUri(
    Uri uri, {
    AppManifest? app,
  });
}

/// Recorded invocation of [MockIntentLauncher.openFileWithApp].
class LaunchedFileCall {
  const LaunchedFileCall({
    required this.app,
    required this.path,
    this.mimeType,
    this.actionId,
  });

  final AppManifest app;
  final String path;
  final String? mimeType;
  final String? actionId;
}

/// Recorded invocation of [MockIntentLauncher.openUri].
class LaunchedUriCall {
  const LaunchedUriCall({
    required this.uri,
    this.app,
  });

  final Uri uri;
  final AppManifest? app;
}

/// In-memory [PlatformIntentLauncher] fake that records all launches for tests.
class MockIntentLauncher implements PlatformIntentLauncher {
  MockIntentLauncher({
    this.shouldSucceed = true,
    this.failureMessage = 'Mock launch failed',
  });

  bool shouldSucceed;
  String failureMessage;

  final List<LaunchedFileCall> fileCalls = <LaunchedFileCall>[];
  final List<LaunchedUriCall> uriCalls = <LaunchedUriCall>[];

  void reset() {
    fileCalls.clear();
    uriCalls.clear();
  }

  @override
  Future<LaunchResult> openFileWithApp(
    AppManifest app,
    String path, {
    String? mimeType,
    String? actionId,
  }) async {
    fileCalls.add(
      LaunchedFileCall(
        app: app,
        path: path,
        mimeType: mimeType,
        actionId: actionId,
      ),
    );
    if (!shouldSucceed) {
      return LaunchResult(
        launched: false,
        appId: app.appId,
        target: path,
        errorMessage: failureMessage,
      );
    }
    return LaunchResult(
      launched: true,
      appId: app.appId,
      target: path,
    );
  }

  @override
  Future<LaunchResult> openUri(
    Uri uri, {
    AppManifest? app,
  }) async {
    uriCalls.add(LaunchedUriCall(uri: uri, app: app));
    if (!shouldSucceed) {
      return LaunchResult(
        launched: false,
        appId: app?.appId,
        target: uri.toString(),
        errorMessage: failureMessage,
      );
    }
    return LaunchResult(
      launched: true,
      appId: app?.appId,
      target: uri.toString(),
    );
  }
}
