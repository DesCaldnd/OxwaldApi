import 'dart:math';

import 'package:oxwald_pulse/oxwald_pulse.dart';
import 'package:test/test.dart';

void main() {
  group('UuidV7', () {
    test('generates valid RFC 9562 UUIDv7 strings', () {
      final generator = UuidV7();
      final ids = List.generate(100, (_) => generator.generate());

      for (final id in ids) {
        expect(UuidV7.isValid(id), isTrue, reason: 'Invalid UUIDv7: $id');
        expect(id.length, equals(36));
        expect(id[14], equals('7'));
        expect('89ab'.contains(id[19]), isTrue);
      }

      // All generated IDs must be unique.
      expect(ids.toSet().length, equals(ids.length));
    });

    test('maintains strict monotonic lexicographical order within same ms', () {
      const fixedNow = 1735689600000; // 2025-01-01T00:00:00.000Z
      final generator = UuidV7(
        nowMillis: () => fixedNow,
        random: Random(42),
      );

      final ids = List.generate(2500, (_) => generator.generate());
      for (var i = 1; i < ids.length; i++) {
        expect(
          ids[i - 1].compareTo(ids[i]),
          lessThan(0),
          reason: 'Expected ${ids[i - 1]} < ${ids[i]} at index $i',
        );
      }
    });

    test('handles 12-bit sequence overflow by advancing logical timestamp', () {
      const fixedNow = 1735689600000;
      final generator = UuidV7(
        nowMillis: () => fixedNow,
        random: Random(7),
      );

      // Generating > 4096 IDs in the same ms forces sequence rollover.
      final ids = List.generate(4200, (_) => generator.generate());
      for (var i = 1; i < ids.length; i++) {
        expect(ids[i - 1].compareTo(ids[i]), lessThan(0));
      }

      final firstTs = UuidV7.extractTimestamp(ids.first)!;
      final lastTs = UuidV7.extractTimestamp(ids.last)!;
      expect(
        lastTs.millisecondsSinceEpoch,
        greaterThan(firstTs.millisecondsSinceEpoch),
      );
    });

    test('remains monotonic when wall clock moves backwards', () {
      var now = 1735689605000;
      final generator = UuidV7(
        nowMillis: () => now,
        random: Random(11),
      );

      final first = generator.generate();
      now -= 5000; // Clock skew backwards
      final second = generator.generate();

      expect(first.compareTo(second), lessThan(0));
    });

    test('extractTimestamp decodes embedded UTC timestamp and rejects invalid', () {
      const expectedMs = 1735689601234;
      final generator = UuidV7(
        nowMillis: () => expectedMs,
        random: Random(99),
      );

      final id = generator.generate();
      final extracted = UuidV7.extractTimestamp(id);
      expect(extracted, isNotNull);
      expect(extracted!.isUtc, isTrue);
      expect(extracted.millisecondsSinceEpoch, equals(expectedMs));

      expect(UuidV7.isValid('not-a-uuid'), isFalse);
      expect(
        UuidV7.isValid('550e8400-e29b-41d4-a716-446655440000'), // UUIDv4
        isFalse,
      );
      expect(UuidV7.extractTimestamp('invalid'), isNull);
    });
  });
}
