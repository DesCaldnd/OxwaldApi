import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:oxwald_proto/oxwald_proto.dart';

import 'pulse_exceptions.dart';

/// Persistent or in-memory FIFO queue interface for offline [PulseEvent] buffering.
abstract interface class PulseQueueStore {
  /// Appends [event] to the tail of the queue.
  ///
  /// Implementations enforcing a size quota must evict the oldest entries
  /// in FIFO order when the quota would be exceeded.
  Future<void> enqueue(PulseEvent event);

  /// Returns up to [maxCount] oldest events from the head of the queue without
  /// removing them.
  Future<List<PulseEvent>> peekBatch(int maxCount);

  /// Removes up to [count] oldest events from the head of the queue.
  Future<void> removeFirst(int count);

  /// Current encoded queue size in bytes.
  Future<int> get sizeBytes;

  /// Current number of queued events.
  Future<int> get length;

  /// Removes all events from the queue.
  Future<void> clear();
}

/// Persistent JSONL file-backed FIFO queue for [PulseEvent] records.
///
/// Each line is a JSON object containing the base64-encoded protobuf payload
/// (`{"p":"<base64>"}\n`), guaranteeing lossless serialization across process
/// restarts while enforcing a strict [maxSizeBytes] quota (default 10 MB) via
/// FIFO eviction of the oldest entries.
class FilePulseQueueStore implements PulseQueueStore {
  /// Default maximum queue file size: 10 MiB (`10 * 1024 * 1024` bytes).
  static const int defaultMaxSizeBytes = 10 * 1024 * 1024;

  /// Backing JSONL file on disk.
  final File file;

  /// Maximum allowed file size in bytes before oldest entries are evicted FIFO.
  final int maxSizeBytes;

  Future<void> _serial = Future<void>.value();

  /// Creates a file-backed queue stored at [file].
  FilePulseQueueStore(
    this.file, {
    this.maxSizeBytes = defaultMaxSizeBytes,
  }) {
    if (maxSizeBytes <= 0) {
      throw ArgumentError.value(
        maxSizeBytes,
        'maxSizeBytes',
        'must be greater than zero',
      );
    }
  }

  /// Convenience constructor accepting a filesystem [path].
  factory FilePulseQueueStore.fromPath(
    String path, {
    int maxSizeBytes = defaultMaxSizeBytes,
  }) =>
      FilePulseQueueStore(File(path), maxSizeBytes: maxSizeBytes);

  Future<T> _synchronized<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _serial = _serial.then((_) async {
      try {
        completer.complete(await action());
      } catch (error, stackTrace) {
        completer.completeError(error, stackTrace);
      }
    });
    return completer.future;
  }

  @override
  Future<void> enqueue(PulseEvent event) {
    return _synchronized(() async {
      final line = _encodeLine(event);
      final lineBytes = utf8.encode(line);

      if (lineBytes.length > maxSizeBytes) {
        throw PulseQueueException(
          'Single event (${lineBytes.length} bytes) exceeds maxSizeBytes '
          '($maxSizeBytes bytes)',
        );
      }

      await _ensureParentDirectory();

      final currentSize = await _fileLength();
      if (currentSize + lineBytes.length <= maxSizeBytes) {
        await file.writeAsBytes(
          lineBytes,
          mode: FileMode.append,
          flush: true,
        );
        return;
      }

      // Quota exceeded: load existing lines and evict oldest entries FIFO.
      final lines = await _readRawLines();
      lines.add(line);

      var totalBytes = lines.fold<int>(
        0,
        (sum, entry) => sum + utf8.encode(entry).length,
      );

      while (lines.length > 1 && totalBytes > maxSizeBytes) {
        final removed = lines.removeAt(0);
        totalBytes -= utf8.encode(removed).length;
      }

      await _rewriteLines(lines);
    });
  }

  @override
  Future<List<PulseEvent>> peekBatch(int maxCount) {
    if (maxCount <= 0) {
      return Future.value(const <PulseEvent>[]);
    }
    return _synchronized(() async {
      final lines = await _readRawLines();
      final result = <PulseEvent>[];
      for (final line in lines) {
        if (result.length >= maxCount) {
          break;
        }
        final event = _tryDecodeLine(line);
        if (event != null) {
          result.add(event);
        }
      }
      return result;
    });
  }

  @override
  Future<void> removeFirst(int count) {
    if (count <= 0) {
      return Future<void>.value();
    }
    return _synchronized(() async {
      final lines = await _readRawLines();
      if (lines.isEmpty) {
        return;
      }
      if (count >= lines.length) {
        await _rewriteLines(const <String>[]);
        return;
      }
      await _rewriteLines(lines.sublist(count));
    });
  }

  @override
  Future<int> get sizeBytes => _synchronized(_fileLength);

  @override
  Future<int> get length => _synchronized(() async {
        final lines = await _readRawLines();
        return lines.length;
      });

  @override
  Future<void> clear() {
    return _synchronized(() async {
      if (await file.exists()) {
        await file.delete();
      }
    });
  }

  Future<void> _ensureParentDirectory() async {
    final parent = file.parent;
    if (!await parent.exists()) {
      await parent.create(recursive: true);
    }
  }

  Future<int> _fileLength() async {
    if (!await file.exists()) {
      return 0;
    }
    return file.length();
  }

  Future<List<String>> _readRawLines() async {
    if (!await file.exists()) {
      return <String>[];
    }
    final content = await file.readAsString();
    if (content.isEmpty) {
      return <String>[];
    }
    final lines = <String>[];
    for (final raw in const LineSplitter().convert(content)) {
      if (raw.trim().isEmpty) {
        continue;
      }
      lines.add('$raw\n');
    }
    return lines;
  }

  Future<void> _rewriteLines(List<String> lines) async {
    if (lines.isEmpty) {
      if (await file.exists()) {
        await file.delete();
      }
      return;
    }
    await _ensureParentDirectory();
    final tempFile = File('${file.path}.tmp');
    final buffer = StringBuffer();
    for (final line in lines) {
      buffer.write(line);
    }
    await tempFile.writeAsString(buffer.toString(), flush: true);
    await tempFile.rename(file.path);
  }

  static String _encodeLine(PulseEvent event) {
    final payload = base64Encode(event.writeToBuffer());
    return '${jsonEncode(<String, String>{'p': payload})}\n';
  }

  static PulseEvent? _tryDecodeLine(String line) {
    try {
      final decoded = jsonDecode(line);
      if (decoded is! Map<String, dynamic>) {
        return null;
      }
      final payload = decoded['p'];
      if (payload is! String || payload.isEmpty) {
        return null;
      }
      return PulseEvent.fromBuffer(base64Decode(payload));
    } catch (_) {
      return null;
    }
  }
}

/// Lightweight in-memory FIFO implementation of [PulseQueueStore], useful for
/// unit tests or ephemeral telemetry sessions.
class InMemoryPulseQueueStore implements PulseQueueStore {
  /// Maximum allowed serialized size in bytes.
  final int maxSizeBytes;

  final List<({PulseEvent event, int size})> _entries = [];
  int _totalBytes = 0;

  InMemoryPulseQueueStore({
    this.maxSizeBytes = FilePulseQueueStore.defaultMaxSizeBytes,
  }) {
    if (maxSizeBytes <= 0) {
      throw ArgumentError.value(
        maxSizeBytes,
        'maxSizeBytes',
        'must be greater than zero',
      );
    }
  }

  @override
  Future<void> enqueue(PulseEvent event) async {
    final encoded = event.writeToBuffer();
    final size = encoded.length;
    if (size > maxSizeBytes) {
      throw PulseQueueException(
        'Single event ($size bytes) exceeds maxSizeBytes ($maxSizeBytes bytes)',
      );
    }
    _entries.add((event: PulseEvent.fromBuffer(encoded), size: size));
    _totalBytes += size;
    while (_entries.length > 1 && _totalBytes > maxSizeBytes) {
      final removed = _entries.removeAt(0);
      _totalBytes -= removed.size;
    }
  }

  @override
  Future<List<PulseEvent>> peekBatch(int maxCount) async {
    if (maxCount <= 0 || _entries.isEmpty) {
      return const <PulseEvent>[];
    }
    final take = maxCount < _entries.length ? maxCount : _entries.length;
    return [
      for (var i = 0; i < take; i++)
        PulseEvent.fromBuffer(_entries[i].event.writeToBuffer()),
    ];
  }

  @override
  Future<void> removeFirst(int count) async {
    if (count <= 0 || _entries.isEmpty) {
      return;
    }
    final drop = count < _entries.length ? count : _entries.length;
    for (var i = 0; i < drop; i++) {
      _totalBytes -= _entries[i].size;
    }
    _entries.removeRange(0, drop);
  }

  @override
  Future<int> get sizeBytes async => _totalBytes;

  @override
  Future<int> get length async => _entries.length;

  @override
  Future<void> clear() async {
    _entries.clear();
    _totalBytes = 0;
  }
}
