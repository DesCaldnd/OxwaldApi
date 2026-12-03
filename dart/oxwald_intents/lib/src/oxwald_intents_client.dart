import 'dart:convert';

import 'package:oxwald_proto/oxwald_proto.dart';

import 'action_dispatcher.dart';
import 'exceptions.dart';
import 'file_handler_matcher.dart';
import 'installed_app_checker.dart';
import 'intent_launcher.dart';
import 'manifest_cache.dart';

/// Descriptor of a file dropped into a Share Sheet or Dropzone.
class DropzoneFile {
  const DropzoneFile({
    required this.path,
    this.mimeType,
  });

  final String path;
  final String? mimeType;
}

/// Result of dispatching a named action via [OxwaldIntents.sendAction].
class ActionDispatchResult {
  const ActionDispatchResult({
    required this.targetAppId,
    required this.actionId,
    this.viaBus = false,
    this.viaDeepLink = false,
    this.eventId,
    this.matchedRules,
    this.launchResult,
  });

  final String targetAppId;
  final String actionId;
  final bool viaBus;
  final bool viaDeepLink;
  final String? eventId;
  final int? matchedRules;
  final LaunchResult? launchResult;
}

/// Declarative file-handler router, Dropzone resolver, and Event -> Action
/// client for the Oxwald ecosystem.
class OxwaldIntents {
  OxwaldIntents({
    required ManifestCache cache,
    required InstalledAppChecker installedChecker,
    required PlatformIntentLauncher launcher,
    ManifestSource? manifestSource,
    ActionDispatcher? actionDispatcher,
    FileHandlerMatcher matcher = const FileHandlerMatcher(),
    String callerAppId = '',
    bool enableDeepLinkFallback = true,
  })  : _cache = cache,
        _installedChecker = installedChecker,
        _launcher = launcher,
        _manifestSource = manifestSource,
        _actionDispatcher = actionDispatcher,
        _matcher = matcher,
        _callerAppId = callerAppId,
        _enableDeepLinkFallback = enableDeepLinkFallback;

  final ManifestCache _cache;
  final InstalledAppChecker _installedChecker;
  final PlatformIntentLauncher _launcher;
  final ManifestSource? _manifestSource;
  final ActionDispatcher? _actionDispatcher;
  final FileHandlerMatcher _matcher;
  final String _callerAppId;
  final bool _enableDeepLinkFallback;

  /// Access to the underlying [ManifestCache].
  ManifestCache get cache => _cache;

  /// Refreshes the local [ManifestCache] from [ManifestSource].
  ///
  /// When offline or if the remote catalog call fails, falls back gracefully
  /// to the cached manifests (loading from disk first if not yet loaded).
  Future<List<AppManifest>> syncManifests({
    AppTier? tierFilter,
    DevicePlatform? platformFilter,
  }) async {
    if (!_cache.isLoaded) {
      await _cache.load();
    }
    final source = _manifestSource;
    if (source == null) {
      return _cache.manifests;
    }
    try {
      final fetched = await source.listApps(
        tierFilter: tierFilter,
        platformFilter: platformFilter,
      );
      await _cache.save(fetched);
      return _cache.manifests;
    } catch (_) {
      return _cache.manifests;
    }
  }

  /// Resolves ecosystem applications capable of handling [filename] / [mimeType].
  ///
  /// Results are ranked by specificity: exact extension/MIME matches always
  /// precede type wildcards (`text/*`, `image/*`) and catch-all (`*/*`).
  Future<List<FileHandlerMatch>> resolveFileHandlers(
    String filename, {
    String? mimeType,
    bool onlyInstalled = true,
  }) async {
    if (!_cache.isLoaded) {
      await _cache.load();
    }
    final matches = <FileHandlerMatch>[];
    for (final manifest in _cache.manifests) {
      final installed = await _installedChecker.isInstalled(manifest);
      if (onlyInstalled && !installed) {
        continue;
      }
      final match = _matcher.matchManifest(
        manifest,
        filename,
        mimeType: mimeType,
        isInstalled: installed,
      );
      if (match != null) {
        matches.add(match);
      }
    }

    matches.sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      if (a.isInstalled != b.isInstalled) {
        return a.isInstalled ? -1 : 1;
      }
      return a.manifest.appId.compareTo(b.manifest.appId);
    });
    return List<FileHandlerMatch>.unmodifiable(matches);
  }

  /// Resolves the best installed ecosystem application for [path] and launches
  /// it via [PlatformIntentLauncher].
  ///
  /// If [preferredAppId] is provided and matches an installed handler, it is
  /// chosen over higher-scoring alternatives. Throws [NoFileHandlerException]
  /// if no installed application can open the file.
  Future<LaunchResult> openFile(
    String path, {
    String? mimeType,
    String? preferredAppId,
  }) async {
    final matches = await resolveFileHandlers(
      path,
      mimeType: mimeType,
      onlyInstalled: true,
    );
    if (matches.isEmpty) {
      throw NoFileHandlerException(path, mimeType: mimeType);
    }

    FileHandlerMatch selected = matches.first;
    if (preferredAppId != null && preferredAppId.isNotEmpty) {
      for (final match in matches) {
        if (match.manifest.appId == preferredAppId) {
          selected = match;
          break;
        }
      }
    }

    return _launcher.openFileWithApp(
      selected.manifest,
      path,
      mimeType: mimeType,
      actionId:
          selected.handler.actionId.isNotEmpty ? selected.handler.actionId : null,
    );
  }

  /// Resolves candidate handlers for each file dropped into a Share Sheet or
  /// Dropzone, keyed by [DropzoneFile.path].
  Future<Map<String, List<FileHandlerMatch>>> handleDropzone(
    Iterable<DropzoneFile> files, {
    bool onlyInstalled = true,
  }) async {
    final results = <String, List<FileHandlerMatch>>{};
    for (final file in files) {
      results[file.path] = await resolveFileHandlers(
        file.path,
        mimeType: file.mimeType,
        onlyInstalled: onlyInstalled,
      );
    }
    return Map<String, List<FileHandlerMatch>>.unmodifiable(results);
  }

  /// Dispatches a named action to [targetAppId] via [ActionDispatcher],
  /// optionally falling back to a local deep link when configured.
  Future<ActionDispatchResult> sendAction(
    String targetAppId,
    String actionId,
    Map<String, Object?> payload, {
    String? userId,
    String? groupId,
  }) async {
    if (!_cache.isLoaded) {
      await _cache.load();
    }

    Object? busError;
    final dispatcher = _actionDispatcher;
    if (dispatcher != null) {
      try {
        final response = await dispatcher.emitEvent(
          appId: _callerAppId.isNotEmpty ? _callerAppId : targetAppId,
          eventType: 'action.$targetAppId.$actionId',
          payload: <String, Object?>{
            'target_app_id': targetAppId,
            'action_id': actionId,
            'payload': payload,
          },
          userId: userId,
          groupId: groupId,
        );
        return ActionDispatchResult(
          targetAppId: targetAppId,
          actionId: actionId,
          viaBus: true,
          eventId: response.eventId,
          matchedRules: response.matchedRules,
        );
      } catch (e) {
        busError = e;
        if (!_enableDeepLinkFallback) {
          throw ActionDispatchException(
            targetAppId,
            actionId,
            'Event bus dispatch failed and deep-link fallback is disabled',
            e,
          );
        }
      }
    }

    if (!_enableDeepLinkFallback) {
      throw ActionDispatchException(
        targetAppId,
        actionId,
        'No ActionDispatcher configured and deep-link fallback is disabled',
      );
    }

    final manifest = _cache.getById(targetAppId);
    if (manifest == null || manifest.uriScheme.isEmpty) {
      throw ActionDispatchException(
        targetAppId,
        actionId,
        'Target app manifest with uri_scheme not found in local cache',
        busError,
      );
    }
    final installed = await _installedChecker.isInstalled(manifest);
    if (!installed) {
      throw ActionDispatchException(
        targetAppId,
        actionId,
        'Target app "$targetAppId" is not installed on this device',
        busError,
      );
    }

    final uri = _buildActionDeepLink(manifest.uriScheme, actionId, payload);
    final launchResult = await _launcher.openUri(uri, app: manifest);
    if (!launchResult.launched) {
      throw ActionDispatchException(
        targetAppId,
        actionId,
        launchResult.errorMessage ?? 'Deep-link launch returned false',
        busError,
      );
    }

    return ActionDispatchResult(
      targetAppId: targetAppId,
      actionId: actionId,
      viaDeepLink: true,
      launchResult: launchResult,
    );
  }

  /// Emits an application event on the Oxwald Event -> Action bus.
  Future<EmitEventResponse> emitEvent(
    String appId,
    String eventType,
    Map<String, Object?> payload, {
    String? userId,
    String? groupId,
  }) async {
    final dispatcher = _actionDispatcher;
    if (dispatcher == null) {
      throw StateError('Cannot emitEvent without an ActionDispatcher');
    }
    return dispatcher.emitEvent(
      appId: appId,
      eventType: eventType,
      payload: payload,
      userId: userId,
      groupId: groupId,
    );
  }

  static Uri _buildActionDeepLink(
    String rawScheme,
    String actionId,
    Map<String, Object?> payload,
  ) {
    var scheme = rawScheme.trim();
    if (scheme.endsWith('://')) {
      scheme = scheme.substring(0, scheme.length - 3);
    } else if (scheme.endsWith(':')) {
      scheme = scheme.substring(0, scheme.length - 1);
    }
    final encodedPayload = base64UrlEncode(utf8.encode(jsonEncode(payload)));
    return Uri(
      scheme: scheme,
      host: 'action',
      pathSegments: <String>[actionId],
      queryParameters: <String, String>{'payload': encodedPayload},
    );
  }
}
