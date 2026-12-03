import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:grpc/grpc.dart';
import 'package:oxwald_proto/oxwald_proto.dart';

/// Source for fetching [AppManifest] entries from the OxwaldId catalog.
abstract interface class ManifestSource {
  Future<List<AppManifest>> listApps({
    AppTier? tierFilter,
    DevicePlatform? platformFilter,
  });

  Future<AppManifest?> getAppManifest(String appId);
}

/// gRPC-backed [ManifestSource] wrapping [AppsServiceClient].
class GrpcManifestSource implements ManifestSource {
  GrpcManifestSource(
    this._client, {
    FutureOr<CallOptions?> Function()? callOptionsProvider,
  }) : _callOptionsProvider = callOptionsProvider;

  final AppsServiceClient _client;
  final FutureOr<CallOptions?> Function()? _callOptionsProvider;

  @override
  Future<List<AppManifest>> listApps({
    AppTier? tierFilter,
    DevicePlatform? platformFilter,
  }) async {
    final request = ListAppsRequest();
    if (tierFilter != null) {
      request.tierFilter = tierFilter;
    }
    if (platformFilter != null) {
      request.platformFilter = platformFilter;
    }
    final options = await _callOptionsProvider?.call();
    final response = await _client.listApps(request, options: options);
    return List<AppManifest>.unmodifiable(response.apps);
  }

  @override
  Future<AppManifest?> getAppManifest(String appId) async {
    final options = await _callOptionsProvider?.call();
    final response = await _client.getAppManifest(
      GetAppManifestRequest(appId: appId),
      options: options,
    );
    return response.hasManifest() ? response.manifest : null;
  }
}

/// In-memory cache of [AppManifest] entries with optional JSON file persistence.
class ManifestCache {
  ManifestCache({
    File? storageFile,
    Iterable<AppManifest> initialManifests = const [],
  }) : _storageFile = storageFile {
    for (final manifest in initialManifests) {
      if (manifest.appId.isNotEmpty) {
        _manifests[manifest.appId] = manifest;
      }
    }
  }

  final File? _storageFile;
  final Map<String, AppManifest> _manifests = <String, AppManifest>{};
  DateTime? _lastSyncedAt;
  bool _loadedFromDisk = false;

  /// Timestamp of the last successful manifest synchronization, if any.
  DateTime? get lastSyncedAt => _lastSyncedAt;

  /// Whether [load] has already attempted reading from [storageFile].
  bool get isLoaded => _loadedFromDisk;

  /// All cached manifests as an unmodifiable list.
  List<AppManifest> get manifests =>
      List<AppManifest>.unmodifiable(_manifests.values);

  /// Looks up a cached manifest by its [appId].
  AppManifest? getById(String appId) => _manifests[appId];

  /// Inserts or updates a single manifest in memory (and persists if configured).
  Future<void> put(AppManifest manifest) async {
    if (manifest.appId.isEmpty) {
      throw ArgumentError.value(manifest.appId, 'manifest.appId', 'must not be empty');
    }
    _manifests[manifest.appId] = manifest;
    await _persist();
  }

  /// Replaces the entire cache with [manifests] and persists to disk if configured.
  Future<void> save(
    Iterable<AppManifest> manifests, {
    DateTime? syncedAt,
  }) async {
    _manifests.clear();
    for (final manifest in manifests) {
      if (manifest.appId.isNotEmpty) {
        _manifests[manifest.appId] = manifest;
      }
    }
    _lastSyncedAt = (syncedAt ?? DateTime.now()).toUtc();
    _loadedFromDisk = true;
    await _persist();
  }

  /// Loads cached manifests from the JSON [storageFile], if configured and present.
  Future<void> load() async {
    _loadedFromDisk = true;
    final file = _storageFile;
    if (file == null || !await file.exists()) {
      return;
    }
    final raw = await file.readAsString();
    if (raw.trim().isEmpty) {
      return;
    }
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('Manifest cache JSON root must be an object');
    }
    final syncedRaw = decoded['last_synced_at'];
    if (syncedRaw is String && syncedRaw.isNotEmpty) {
      _lastSyncedAt = DateTime.tryParse(syncedRaw)?.toUtc();
    }
    final items = decoded['manifests'];
    if (items is! List<Object?>) {
      throw const FormatException('Manifest cache "manifests" must be a list');
    }
    _manifests.clear();
    for (final entry in items) {
      if (entry is! Map<String, Object?>) continue;
      final b64 = entry['proto_b64'];
      if (b64 is! String || b64.isEmpty) continue;
      final manifest = AppManifest.fromBuffer(base64Decode(b64));
      if (manifest.appId.isNotEmpty) {
        _manifests[manifest.appId] = manifest;
      }
    }
  }

  /// Clears all cached manifests in memory and removes the persisted file if present.
  Future<void> clear() async {
    _manifests.clear();
    _lastSyncedAt = null;
    final file = _storageFile;
    if (file != null && await file.exists()) {
      await file.delete();
    }
  }

  Future<void> _persist() async {
    final file = _storageFile;
    if (file == null) return;
    await file.parent.create(recursive: true);

    final payload = <String, Object?>{
      'version': 1,
      'last_synced_at': _lastSyncedAt?.toIso8601String(),
      'manifests': _manifests.values
          .map(
            (m) => <String, Object?>{
              'app_id': m.appId,
              'name': m.name,
              'proto_b64': base64Encode(m.writeToBuffer()),
            },
          )
          .toList(growable: false),
    };

    final tempFile = File('${file.path}.tmp');
    await tempFile.writeAsString(jsonEncode(payload), flush: true);
    await tempFile.rename(file.path);
  }
}
