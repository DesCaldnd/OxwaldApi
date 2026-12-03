import 'package:oxwald_proto/oxwald_proto.dart';

/// Platform-pluggable interface for checking whether an ecosystem application
/// described by [AppManifest] is installed on the current device.
///
/// Implementations inspect `androidPackage` (Android PackageManager),
/// `uriScheme` (macOS/Windows/Linux URI registry), or `desktopEntryId`
/// (Linux `.desktop` files / Windows AUMID).
abstract interface class InstalledAppChecker {
  Future<bool> isInstalled(AppManifest manifest);
}

/// In-memory [InstalledAppChecker] for deterministic unit tests and fakes.
class InMemoryInstalledAppChecker implements InstalledAppChecker {
  InMemoryInstalledAppChecker({
    Iterable<String> appIds = const [],
    Iterable<String> androidPackages = const [],
    Iterable<String> uriSchemes = const [],
    Iterable<String> desktopEntryIds = const [],
  })  : _appIds = Set<String>.from(appIds),
        _androidPackages = Set<String>.from(androidPackages),
        _uriSchemes = uriSchemes.map(_normalizeScheme).toSet(),
        _desktopEntryIds = Set<String>.from(desktopEntryIds);

  final Set<String> _appIds;
  final Set<String> _androidPackages;
  final Set<String> _uriSchemes;
  final Set<String> _desktopEntryIds;

  /// Marks an application as installed by any of its platform identifiers.
  void markInstalled({
    String? appId,
    String? androidPackage,
    String? uriScheme,
    String? desktopEntryId,
  }) {
    if (appId != null && appId.isNotEmpty) _appIds.add(appId);
    if (androidPackage != null && androidPackage.isNotEmpty) {
      _androidPackages.add(androidPackage);
    }
    if (uriScheme != null && uriScheme.isNotEmpty) {
      _uriSchemes.add(_normalizeScheme(uriScheme));
    }
    if (desktopEntryId != null && desktopEntryId.isNotEmpty) {
      _desktopEntryIds.add(desktopEntryId);
    }
  }

  /// Removes platform identifiers from the installed set.
  void markUninstalled({
    String? appId,
    String? androidPackage,
    String? uriScheme,
    String? desktopEntryId,
  }) {
    if (appId != null) _appIds.remove(appId);
    if (androidPackage != null) _androidPackages.remove(androidPackage);
    if (uriScheme != null) _uriSchemes.remove(_normalizeScheme(uriScheme));
    if (desktopEntryId != null) _desktopEntryIds.remove(desktopEntryId);
  }

  @override
  Future<bool> isInstalled(AppManifest manifest) async {
    if (manifest.appId.isNotEmpty && _appIds.contains(manifest.appId)) {
      return true;
    }
    if (manifest.androidPackage.isNotEmpty &&
        _androidPackages.contains(manifest.androidPackage)) {
      return true;
    }
    if (manifest.uriScheme.isNotEmpty &&
        _uriSchemes.contains(_normalizeScheme(manifest.uriScheme))) {
      return true;
    }
    if (manifest.desktopEntryId.isNotEmpty &&
        _desktopEntryIds.contains(manifest.desktopEntryId)) {
      return true;
    }
    return false;
  }

  static String _normalizeScheme(String scheme) {
    final trimmed = scheme.trim().toLowerCase();
    if (trimmed.endsWith('://')) {
      return trimmed.substring(0, trimmed.length - 3);
    }
    if (trimmed.endsWith(':')) {
      return trimmed.substring(0, trimmed.length - 1);
    }
    return trimmed;
  }
}
