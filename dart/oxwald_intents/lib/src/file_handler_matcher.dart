import 'package:oxwald_proto/oxwald_proto.dart';

/// Specificity scores used to rank matched [FileHandler] entries.
///
/// Exact extension and MIME matches always outrank type wildcards (`text/*`)
/// and catch-all wildcards (`*/*`).
abstract final class MatchScore {
  static const int exactExtensionAndMime = 100;
  static const int exactExtension = 80;
  static const int exactMime = 60;
  static const int wildcardTypeMime = 30;
  static const int catchAllMime = 10;
}

/// A matched [AppManifest] and [FileHandler] with its specificity [score].
class FileHandlerMatch {
  const FileHandlerMatch({
    required this.manifest,
    required this.handler,
    required this.score,
    required this.isInstalled,
    this.matchedExtension,
    this.matchedMimePattern,
  });

  final AppManifest manifest;
  final FileHandler handler;
  final int score;
  final bool isInstalled;
  final String? matchedExtension;
  final String? matchedMimePattern;

  @override
  String toString() =>
      'FileHandlerMatch(appId: ${manifest.appId}, score: $score, installed: $isInstalled, ext: $matchedExtension, mime: $matchedMimePattern)';
}

/// Pure-Dart matcher for evaluating [FileHandler] rules against a filename/URI
/// and optional MIME type.
class FileHandlerMatcher {
  const FileHandlerMatcher();

  /// Evaluates all [FileHandler]s on [manifest] and returns the highest-scoring
  /// match, or `null` if none match.
  FileHandlerMatch? matchManifest(
    AppManifest manifest,
    String filename, {
    String? mimeType,
    required bool isInstalled,
  }) {
    final normalizedExt = extractExtensionOrScheme(filename);
    final normalizedMime = normalizeMimeType(mimeType);

    FileHandlerMatch? best;
    for (final handler in manifest.fileHandlers) {
      final candidate = _matchHandler(
        manifest: manifest,
        handler: handler,
        extensionOrScheme: normalizedExt,
        mimeType: normalizedMime,
        isInstalled: isInstalled,
      );
      if (candidate != null && (best == null || candidate.score > best.score)) {
        best = candidate;
      }
    }
    return best;
  }

  FileHandlerMatch? _matchHandler({
    required AppManifest manifest,
    required FileHandler handler,
    required String? extensionOrScheme,
    required String? mimeType,
    required bool isInstalled,
  }) {
    String? matchedExt;
    if (extensionOrScheme != null) {
      for (final rawPattern in handler.extensions) {
        final pattern = _normalizeExtensionPattern(rawPattern);
        if (pattern.isNotEmpty && pattern == extensionOrScheme) {
          matchedExt = pattern;
          break;
        }
      }
    }

    int mimeScore = 0;
    String? matchedMime;
    if (mimeType != null) {
      for (final rawPattern in handler.mimeTypes) {
        final score = _scoreMimePattern(rawPattern, mimeType);
        if (score > mimeScore) {
          mimeScore = score;
          matchedMime = rawPattern.trim().toLowerCase();
        }
      }
    } else {
      // Even without an explicit MIME type, a catch-all `*/*` handler can
      // still act as a fallback receiver (e.g., universal Dropzone buffer).
      for (final rawPattern in handler.mimeTypes) {
        if (rawPattern.trim() == '*/*') {
          mimeScore = MatchScore.catchAllMime;
          matchedMime = '*/*';
          break;
        }
      }
    }

    final int totalScore;
    if (matchedExt != null && mimeScore == MatchScore.exactMime) {
      totalScore = MatchScore.exactExtensionAndMime;
    } else if (matchedExt != null) {
      totalScore = MatchScore.exactExtension;
    } else if (mimeScore > 0) {
      totalScore = mimeScore;
    } else {
      return null;
    }

    return FileHandlerMatch(
      manifest: manifest,
      handler: handler,
      score: totalScore,
      isInstalled: isInstalled,
      matchedExtension: matchedExt,
      matchedMimePattern: matchedMime,
    );
  }

  /// Extracts a normalized lowercase file extension (e.g. `.oxibook`) or URI
  /// scheme prefix (e.g. `magnet:`) from [input].
  static String? extractExtensionOrScheme(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;

    // Detect URI schemes such as `magnet:?xt=...` (excluding Windows drive letters like `C:\...`).
    final colonIdx = trimmed.indexOf(':');
    if (colonIdx > 1) {
      final beforeColon = trimmed.substring(0, colonIdx);
      final isScheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*$').hasMatch(beforeColon);
      if (isScheme) {
        return '${beforeColon.toLowerCase()}:';
      }
    }

    // Strip query/fragment if present and isolate basename.
    final withoutQuery = trimmed.split('?').first.split('#').first;
    final lastSlash = withoutQuery.lastIndexOf('/');
    final lastBackslash = withoutQuery.lastIndexOf('\\');
    final sepIndex = lastSlash > lastBackslash ? lastSlash : lastBackslash;
    final basename =
        sepIndex >= 0 ? withoutQuery.substring(sepIndex + 1) : withoutQuery;

    final dotIndex = basename.lastIndexOf('.');
    if (dotIndex <= 0 || dotIndex == basename.length - 1) {
      return null;
    }
    return basename.substring(dotIndex).toLowerCase();
  }

  /// Normalizes a MIME type string by stripping parameters (e.g. `; charset=utf-8`).
  static String? normalizeMimeType(String? mimeType) {
    if (mimeType == null) return null;
    final base = mimeType.split(';').first.trim().toLowerCase();
    if (base.isEmpty || !base.contains('/')) return null;
    return base;
  }

  static String _normalizeExtensionPattern(String raw) {
    final trimmed = raw.trim().toLowerCase();
    if (trimmed.isEmpty) return '';
    if (trimmed.endsWith(':')) return trimmed;
    return trimmed.startsWith('.') ? trimmed : '.$trimmed';
  }

  static int _scoreMimePattern(String rawPattern, String mimeType) {
    final pattern = rawPattern.split(';').first.trim().toLowerCase();
    if (pattern.isEmpty) return 0;
    if (pattern == mimeType) {
      return MatchScore.exactMime;
    }
    if (pattern == '*/*') {
      return MatchScore.catchAllMime;
    }
    if (pattern.endsWith('/*')) {
      final prefix = pattern.substring(0, pattern.length - 1); // includes '/'
      if (mimeType.startsWith(prefix)) {
        return MatchScore.wildcardTypeMime;
      }
    }
    return 0;
  }
}
