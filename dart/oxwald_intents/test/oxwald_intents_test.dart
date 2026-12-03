import 'dart:convert';
import 'dart:io';

import 'package:oxwald_intents/oxwald_intents.dart';
import 'package:oxwald_proto/oxwald_proto.dart';
import 'package:test/test.dart';

class _FakeManifestSource implements ManifestSource {
  _FakeManifestSource(this.manifests);

  List<AppManifest> manifests;
  bool shouldFail = false;
  int listCalls = 0;

  @override
  Future<List<AppManifest>> listApps({
    AppTier? tierFilter,
    DevicePlatform? platformFilter,
  }) async {
    listCalls++;
    if (shouldFail) {
      throw const SocketException('Offline');
    }
    return manifests;
  }

  @override
  Future<AppManifest?> getAppManifest(String appId) async {
    if (shouldFail) throw const SocketException('Offline');
    for (final m in manifests) {
      if (m.appId == appId) return m;
    }
    return null;
  }
}

class _RecordedEvent {
  _RecordedEvent(this.appId, this.eventType, this.payload, this.userId, this.groupId);
  final String appId;
  final String eventType;
  final Map<String, Object?> payload;
  final String? userId;
  final String? groupId;
}

class _FakeActionDispatcher implements ActionDispatcher {
  final List<_RecordedEvent> events = <_RecordedEvent>[];
  bool shouldFail = false;

  @override
  Future<EmitEventResponse> emitEvent({
    required String appId,
    required String eventType,
    required Map<String, Object?> payload,
    String? userId,
    String? groupId,
  }) async {
    if (shouldFail) {
      throw const SocketException('Bus unavailable');
    }
    events.add(_RecordedEvent(appId, eventType, payload, userId, groupId));
    return EmitEventResponse(eventId: 'evt-${events.length}', matchedRules: 1);
  }

  @override
  Future<List<ResolvedFileHandler>> resolveRemoteFileHandlers(
    String filename, {
    String? mimeType,
  }) async =>
      const <ResolvedFileHandler>[];
}

List<AppManifest> _sampleManifests() => <AppManifest>[
      AppManifest(
        appId: 'oxwald.ibook',
        tier: AppTier.APP_TIER_ECOSYSTEM,
        name: 'OxwaldIBook',
        androidPackage: 'ru.oxwald.ibook',
        uriScheme: 'oxwald-ibook://',
        desktopEntryId: 'oxwald-ibook.desktop',
        fileHandlers: <FileHandler>[
          FileHandler(
            extensions: <String>['.oxibook', '.epub', '.fb2'],
            mimeTypes: <String>['application/epub+zip', 'application/x-oxibook'],
            actionId: 'ibook.open',
            label: 'Open in IBook',
          ),
        ],
      ),
      AppManifest(
        appId: 'oxwald.player',
        tier: AppTier.APP_TIER_ECOSYSTEM,
        name: 'OxwaldPlayer',
        androidPackage: 'ru.oxwald.player',
        uriScheme: 'oxwald-player://',
        desktopEntryId: 'oxwald-player.desktop',
        fileHandlers: <FileHandler>[
          FileHandler(
            extensions: <String>['.mp3', '.flac', '.m4b', '.opus'],
            mimeTypes: <String>['audio/mpeg', 'audio/*'],
            actionId: 'player.play',
            label: 'Play in OxwaldPlayer',
          ),
        ],
      ),
      AppManifest(
        appId: 'oxwald.torrent',
        tier: AppTier.APP_TIER_ECOSYSTEM,
        name: 'OxwaldTorrent',
        androidPackage: 'ru.oxwald.torrent',
        uriScheme: 'oxwald-torrent://',
        desktopEntryId: 'oxwald-torrent.desktop',
        fileHandlers: <FileHandler>[
          FileHandler(
            extensions: <String>['.torrent', 'magnet:'],
            mimeTypes: <String>['application/x-bittorrent'],
            actionId: 'torrent.add_task',
            label: 'Add to OxwaldTorrent',
          ),
        ],
      ),
      AppManifest(
        appId: 'oxwald.buffer',
        tier: AppTier.APP_TIER_ECOSYSTEM,
        name: 'OxwaldBuffer',
        androidPackage: 'ru.oxwald.buffer',
        uriScheme: 'oxwald-buffer://',
        desktopEntryId: 'oxwald-buffer.desktop',
        fileHandlers: <FileHandler>[
          FileHandler(
            mimeTypes: <String>['text/*', 'image/*', '*/*'],
            actionId: 'buffer.receive',
            label: 'Save to OxwaldBuffer',
          ),
        ],
      ),
    ];

void main() {
  group('ManifestCache', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('oxwald_intents_test_');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('persists and reloads manifests from JSON file', () async {
      final cacheFile = File('${tempDir.path}/manifests.json');
      final cache = ManifestCache(storageFile: cacheFile);
      final syncedAt = DateTime.utc(2026, 5, 1, 12, 0, 0);

      await cache.save(_sampleManifests(), syncedAt: syncedAt);
      expect(await cacheFile.exists(), isTrue);

      final reloaded = ManifestCache(storageFile: cacheFile);
      await reloaded.load();

      expect(reloaded.manifests.length, equals(4));
      expect(reloaded.lastSyncedAt, equals(syncedAt));
      expect(reloaded.getById('oxwald.ibook')?.name, equals('OxwaldIBook'));
      expect(
        reloaded.getById('oxwald.ibook')?.fileHandlers.first.extensions,
        contains('.oxibook'),
      );
    });

    test('clear removes in-memory entries and deletes cache file', () async {
      final cacheFile = File('${tempDir.path}/manifests.json');
      final cache = ManifestCache(storageFile: cacheFile);
      await cache.save(_sampleManifests());
      await cache.clear();

      expect(cache.manifests, isEmpty);
      expect(await cacheFile.exists(), isFalse);
    });
  });

  group('InMemoryInstalledAppChecker', () {
    test('matches by androidPackage, uriScheme, and desktopEntryId', () async {
      final manifests = _sampleManifests();
      final checker = InMemoryInstalledAppChecker(
        androidPackages: <String>['ru.oxwald.ibook'],
        uriSchemes: <String>['oxwald-player'],
        desktopEntryIds: <String>['oxwald-torrent.desktop'],
      );

      expect(await checker.isInstalled(manifests[0]), isTrue); // ibook via androidPackage
      expect(await checker.isInstalled(manifests[1]), isTrue); // player via uriScheme
      expect(await checker.isInstalled(manifests[2]), isTrue); // torrent via desktopEntryId
      expect(await checker.isInstalled(manifests[3]), isFalse); // buffer not installed

      checker.markInstalled(appId: 'oxwald.buffer');
      expect(await checker.isInstalled(manifests[3]), isTrue);

      checker.markUninstalled(appId: 'oxwald.buffer');
      expect(await checker.isInstalled(manifests[3]), isFalse);
    });
  });

  group('OxwaldIntents', () {
    late ManifestCache cache;
    late InMemoryInstalledAppChecker checker;
    late MockIntentLauncher launcher;
    late _FakeManifestSource source;
    late _FakeActionDispatcher dispatcher;
    late OxwaldIntents intents;

    setUp(() {
      cache = ManifestCache();
      checker = InMemoryInstalledAppChecker(
        appIds: <String>[
          'oxwald.ibook',
          'oxwald.player',
          'oxwald.torrent',
          'oxwald.buffer',
        ],
      );
      launcher = MockIntentLauncher();
      source = _FakeManifestSource(_sampleManifests());
      dispatcher = _FakeActionDispatcher();
      intents = OxwaldIntents(
        cache: cache,
        installedChecker: checker,
        launcher: launcher,
        manifestSource: source,
        actionDispatcher: dispatcher,
        callerAppId: 'oxwald.hub',
      );
    });

    test('syncManifests caches remote entries and falls back gracefully offline', () async {
      final synced = await intents.syncManifests();
      expect(synced.length, equals(4));
      expect(source.listCalls, equals(1));

      source.shouldFail = true;
      final offline = await intents.syncManifests();
      expect(offline.length, equals(4));
      expect(source.listCalls, equals(2));
    });

    test('resolveFileHandlers ranks exact extension and MIME above wildcards', () async {
      await intents.syncManifests();

      // .oxibook matches oxwald.ibook (exact extension) and oxwald.buffer (*/* catch-all).
      final ibookMatches = await intents.resolveFileHandlers('/books/dune.oxibook');
      expect(ibookMatches.map((m) => m.manifest.appId).toList(), <String>[
        'oxwald.ibook',
        'oxwald.buffer',
      ]);
      expect(ibookMatches.first.score, greaterThan(ibookMatches.last.score));

      // .mp3 with audio/mpeg matches exactExtensionAndMime (100) vs catchAll (10).
      final mp3Matches = await intents.resolveFileHandlers(
        '/music/track.mp3',
        mimeType: 'audio/mpeg',
      );
      expect(mp3Matches.first.manifest.appId, equals('oxwald.player'));
      expect(mp3Matches.first.score, equals(MatchScore.exactExtensionAndMime));

      // Plain text file matches text/* (30) over */* (10).
      final textMatches = await intents.resolveFileHandlers(
        '/notes/readme.txt',
        mimeType: 'text/plain; charset=utf-8',
      );
      expect(textMatches.single.manifest.appId, equals('oxwald.buffer'));
      expect(textMatches.single.score, equals(MatchScore.wildcardTypeMime));

      // Magnet URI matches oxwald.torrent.
      final magnetMatches = await intents.resolveFileHandlers(
        'magnet:?xt=urn:btih:0123456789abcdef',
      );
      expect(magnetMatches.first.manifest.appId, equals('oxwald.torrent'));
      expect(magnetMatches.first.score, equals(MatchScore.exactExtension));
    });

    test('resolveFileHandlers respects onlyInstalled flag', () async {
      await intents.syncManifests();
      checker.markUninstalled(appId: 'oxwald.ibook');

      final installedOnly = await intents.resolveFileHandlers(
        '/books/book.epub',
        mimeType: 'application/epub+zip',
        onlyInstalled: true,
      );
      expect(installedOnly.map((m) => m.manifest.appId), <String>['oxwald.buffer']);

      final all = await intents.resolveFileHandlers(
        '/books/book.epub',
        mimeType: 'application/epub+zip',
        onlyInstalled: false,
      );
      expect(
        all.map((m) => m.manifest.appId).toList(),
        <String>['oxwald.ibook', 'oxwald.buffer'],
      );
      expect(all.first.isInstalled, isFalse);
    });

    test('openFile launches top-ranked installed app or preferredAppId', () async {
      await intents.syncManifests();

      final result = await intents.openFile('/books/story.oxibook');
      expect(result.launched, isTrue);
      expect(result.appId, equals('oxwald.ibook'));
      expect(launcher.fileCalls.single.actionId, equals('ibook.open'));

      final preferred = await intents.openFile(
        '/books/story.oxibook',
        preferredAppId: 'oxwald.buffer',
      );
      expect(preferred.launched, isTrue);
      expect(preferred.appId, equals('oxwald.buffer'));
    });

    test('openFile throws NoFileHandlerException when nothing is installed', () async {
      await intents.syncManifests();
      final emptyIntents = OxwaldIntents(
        cache: cache,
        installedChecker: InMemoryInstalledAppChecker(),
        launcher: launcher,
      );

      await expectLater(
        () => emptyIntents.openFile('/books/story.oxibook'),
        throwsA(isA<NoFileHandlerException>()),
      );
    });

    test('handleDropzone resolves handlers for multiple files', () async {
      await intents.syncManifests();

      final resolved = await intents.handleDropzone(const <DropzoneFile>[
        DropzoneFile(path: '/tmp/a.oxibook'),
        DropzoneFile(path: '/tmp/b.torrent', mimeType: 'application/x-bittorrent'),
        DropzoneFile(path: '/tmp/c.png', mimeType: 'image/png'),
      ]);

      expect(resolved['/tmp/a.oxibook']!.first.manifest.appId, equals('oxwald.ibook'));
      expect(resolved['/tmp/b.torrent']!.first.manifest.appId, equals('oxwald.torrent'));
      expect(resolved['/tmp/c.png']!.first.manifest.appId, equals('oxwald.buffer'));
    });

    test('sendAction dispatches via ActionDispatcher and falls back to deep link when offline', () async {
      await intents.syncManifests();

      final busResult = await intents.sendAction(
        'oxwald.torrent',
        'torrent.add_task',
        <String, Object?>{'magnet': 'magnet:?xt=urn:btih:abc'},
      );
      expect(busResult.viaBus, isTrue);
      expect(busResult.viaDeepLink, isFalse);
      expect(busResult.eventId, equals('evt-1'));
      expect(dispatcher.events.single.eventType, equals('action.oxwald.torrent.torrent.add_task'));

      // Simulate bus failure -> falls back to deep link.
      dispatcher.shouldFail = true;
      final dlResult = await intents.sendAction(
        'oxwald.torrent',
        'torrent.add_task',
        <String, Object?>{'magnet': 'magnet:?xt=urn:btih:def'},
      );
      expect(dlResult.viaBus, isFalse);
      expect(dlResult.viaDeepLink, isTrue);
      expect(launcher.uriCalls.length, equals(1));
      final launchedUri = launcher.uriCalls.single.uri;
      expect(launchedUri.scheme, equals('oxwald-torrent'));
      expect(launchedUri.host, equals('action'));
      expect(launchedUri.pathSegments, equals(<String>['torrent.add_task']));
      final decodedPayload = jsonDecode(
        utf8.decode(base64Url.decode(launchedUri.queryParameters['payload']!)),
      ) as Map<String, Object?>;
      expect(decodedPayload['magnet'], equals('magnet:?xt=urn:btih:def'));
    });

    test('emitEvent forwards event to ActionDispatcher', () async {
      final resp = await intents.emitEvent(
        'oxwald.abook',
        'abook.book_ready',
        <String, Object?>{'book_id': '42'},
      );
      expect(resp.eventId, equals('evt-1'));
      expect(dispatcher.events.single.appId, equals('oxwald.abook'));
      expect(dispatcher.events.single.eventType, equals('abook.book_ready'));
    });
  });
}
