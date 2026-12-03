import 'dart:math';
import 'dart:typed_data';

/// Pure-Dart RFC 9562 UUIDv7 generator with monotonic millisecond ordering.
///
/// Generated identifiers embed a 48-bit Unix epoch timestamp in milliseconds
/// followed by a 12-bit monotonic sub-millisecond counter (`rand_a`) and
/// 62 bits of cryptographically secure randomness (`rand_b`).
class UuidV7 {
  static final RegExp _uuidV7Pattern = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
  );

  final int Function() _nowMillis;
  final Random _random;

  int _lastTimestampMs = -1;
  int _sequence = 0;

  /// Creates a UUIDv7 generator.
  ///
  /// Optional [nowMillis] and [random] providers may be injected for
  /// deterministic testing.
  UuidV7({
    int Function()? nowMillis,
    Random? random,
  })  : _nowMillis = nowMillis ?? _defaultNowMillis,
        _random = random ?? Random.secure();

  static int _defaultNowMillis() => DateTime.now().toUtc().millisecondsSinceEpoch;

  /// Generates a new canonical lowercase RFC 9562 UUIDv7 string.
  String generate() {
    var timestampMs = _nowMillis();

    if (timestampMs <= _lastTimestampMs) {
      // Same millisecond or clock moved backwards: increment monotonic counter.
      _sequence = (_sequence + 1) & 0x0FFF;
      if (_sequence == 0) {
        // 12-bit counter overflowed; advance logical timestamp by 1 ms.
        _lastTimestampMs += 1;
      }
      timestampMs = _lastTimestampMs;
    } else {
      _lastTimestampMs = timestampMs;
      // Seed 12-bit sequence with random value in [0, 0x07FF] to leave headroom
      // for bursts within the same millisecond while retaining unpredictability.
      _sequence = _random.nextInt(0x0800);
    }

    final bytes = Uint8List(16);

    // 48-bit big-endian Unix timestamp in milliseconds (bytes 0..5).
    bytes[0] = (timestampMs >> 40) & 0xFF;
    bytes[1] = (timestampMs >> 32) & 0xFF;
    bytes[2] = (timestampMs >> 24) & 0xFF;
    bytes[3] = (timestampMs >> 16) & 0xFF;
    bytes[4] = (timestampMs >> 8) & 0xFF;
    bytes[5] = timestampMs & 0xFF;

    // Version 7 (0111) + high 4 bits of 12-bit sequence (byte 6).
    bytes[6] = 0x70 | ((_sequence >> 8) & 0x0F);
    // Low 8 bits of 12-bit sequence (byte 7).
    bytes[7] = _sequence & 0xFF;

    // Variant (10xxxxxx) + 6 random bits (byte 8).
    bytes[8] = 0x80 | _random.nextInt(0x40);

    // Remaining 56 random bits (bytes 9..15).
    for (var i = 9; i < 16; i++) {
      bytes[i] = _random.nextInt(256);
    }

    return _formatUuid(bytes);
  }

  /// Returns `true` if [value] is a canonical lowercase RFC 9562 UUIDv7 string.
  static bool isValid(String value) => _uuidV7Pattern.hasMatch(value);

  /// Extracts the embedded UTC millisecond timestamp from a valid UUIDv7,
  /// or returns `null` if [value] is not a valid UUIDv7.
  static DateTime? extractTimestamp(String value) {
    if (!isValid(value)) {
      return null;
    }
    final hex = '${value.substring(0, 8)}${value.substring(9, 13)}';
    final millis = int.parse(hex, radix: 16);
    return DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);
  }

  static String _formatUuid(Uint8List bytes) {
    final buffer = StringBuffer();
    for (var i = 0; i < 16; i++) {
      if (i == 4 || i == 6 || i == 8 || i == 10) {
        buffer.write('-');
      }
      buffer.write(bytes[i].toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
