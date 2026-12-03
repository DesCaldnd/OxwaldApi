# `dart/oxwald_intents` — Agent Guide

## 1. Purpose
Pure-Dart declarative file-handler routing, Share Sheet / Dropzone resolution, and Event -> Action dispatch for Oxwald ecosystem apps. Connect this package whenever an app needs to open ecosystem file formats (e.g. `.oxibook`, `.epub`, `.mp3`, `.torrent`, `magnet:`) in another installed Oxwald app or dispatch cross-app actions without hardcoding app-specific logic.

## 2. Public API (`package:oxwald_intents/oxwald_intents.dart`)
- **Manifest caching & source:**
  - `abstract interface class ManifestSource` (`listApps`, `getAppManifest`)
  - `class GrpcManifestSource implements ManifestSource` (wraps `AppsServiceClient`)
  - `class ManifestCache({File? storageFile, Iterable<AppManifest> initialManifests})` (`load`, `save`, `put`, `getById`, `clear`, `manifests`, `lastSyncedAt`)
- **Platform interfaces & fakes:**
  - `abstract interface class InstalledAppChecker` (`Future<bool> isInstalled(AppManifest manifest)`)
  - `class InMemoryInstalledAppChecker implements InstalledAppChecker` (`markInstalled`, `markUninstalled`)
  - `abstract interface class PlatformIntentLauncher` (`openFileWithApp`, `openUri`)
  - `class MockIntentLauncher implements PlatformIntentLauncher` (`fileCalls`, `uriCalls`, `reset`)
- **Matching & action transport:**
  - `class FileHandlerMatcher` (`matchManifest`, `extractExtensionOrScheme`, `normalizeMimeType`)
  - `class FileHandlerMatch` (`manifest`, `handler`, `score`, `isInstalled`, `matchedExtension`, `matchedMimePattern`)
  - `abstract interface class ActionDispatcher` (`emitEvent`, `resolveRemoteFileHandlers`)
  - `class GrpcActionDispatcher implements ActionDispatcher` (wraps `ActionServiceClient`)
- **Facade:**
  - `class OxwaldIntents`:
    - `Future<List<AppManifest>> syncManifests({AppTier? tierFilter, DevicePlatform? platformFilter})`
    - `Future<List<FileHandlerMatch>> resolveFileHandlers(String filename, {String? mimeType, bool onlyInstalled = true})`
    - `Future<LaunchResult> openFile(String path, {String? mimeType, String? preferredAppId})`
    - `Future<Map<String, List<FileHandlerMatch>>> handleDropzone(Iterable<DropzoneFile> files, {bool onlyInstalled = true})`
    - `Future<ActionDispatchResult> sendAction(String targetAppId, String actionId, Map<String, Object?> payload, {String? userId, String? groupId})`
    - `Future<EmitEventResponse> emitEvent(String appId, String eventType, Map<String, Object?> payload, {String? userId, String? groupId})`
- **Exceptions:** `OxwaldIntentsException`, `NoFileHandlerException`, `ActionDispatchException`.

## 3. Minimal Integration Example
```dart
import 'dart:io';
import 'package:oxwald_intents/oxwald_intents.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

Future<void> main() async {
  final cache = ManifestCache(storageFile: File('/tmp/oxwald_manifests.json'));
  final intents = OxwaldIntents(
    cache: cache,
    installedChecker: InMemoryInstalledAppChecker(appIds: ['oxwald.ibook']),
    launcher: MockIntentLauncher(),
    // In production, pass GrpcManifestSource(appsClient) & GrpcActionDispatcher(actionClient).
  );

  await intents.syncManifests();
  final launch = await intents.openFile('/downloads/book.oxibook');
  print('Opened in ${launch.appId}: ${launch.launched}');
}
```

## 4. Invariants and Constraints
- **Pure Dart only:** Do not import `package:flutter/...` in this package. Platform-specific Android `PackageManager`/`FileProvider` or desktop URI launching must be supplied by implementing `InstalledAppChecker` and `PlatformIntentLauncher` in the host app.
- **No hardcoded app logic:** All routing decisions derive exclusively from `AppManifest.fileHandlers` and `uriScheme`.
- **Specificity ranking:** `exactExtensionAndMime (100) > exactExtension (80) > exactMime (60) > wildcardTypeMime (30) > catchAllMime (10)`. Ties break deterministically by installed status and `appId`.
- **Offline resilience:** `syncManifests()` never throws on transport failure; it falls back to the in-memory / JSON-persisted `ManifestCache`. `sendAction()` optionally falls back to `<uri_scheme>://action/<actionId>?payload=<base64url>` when the gRPC bus is unreachable.

## 5. Extension & Configuration Points
- Implement `InstalledAppChecker` to query Android `PackageManager` (`manifest.androidPackage`), Linux `.desktop` entries (`manifest.desktopEntryId`), or OS URI scheme handlers (`manifest.uriScheme`).
- Implement `PlatformIntentLauncher` to bridge `openFileWithApp` to Android `FileProvider` intents or desktop process/URI launchers.
- Provide `callOptionsProvider` to `GrpcManifestSource` and `GrpcActionDispatcher` to attach Bearer JWT metadata per call.

## 6. Verification and Tests
Run static analysis and pure-Dart unit tests (using `InMemoryInstalledAppChecker` and `MockIntentLauncher` without any external server):
```bash
cd dart/oxwald_intents && dart pub get && dart analyze && dart test
```
