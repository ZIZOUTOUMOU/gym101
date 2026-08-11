import 'package:flutter_test/flutter_test.dart';
import 'package:gym101/utils/date_parsing.dart';

/// Stands in for a Firestore `Timestamp`, which exposes `toDate()`. The helper
/// duck-types on that method so the models need no cloud_firestore dependency.
class _FakeTimestamp {
  _FakeTimestamp(this._value);
  final DateTime _value;
  DateTime toDate() => _value;
}

/// An object with a `toDate()` that returns something useless.
class _WrongShape {
  String toDate() => 'not a date';
}

void main() {
  final reference = DateTime(2026, 3, 1, 18, 30);

  group('tryParseDate', () {
    test('passes a DateTime straight through', () {
      expect(tryParseDate(reference), reference);
    });

    test('parses an ISO 8601 string', () {
      expect(tryParseDate(reference.toIso8601String()), reference);
    });

    test('parses epoch milliseconds', () {
      expect(
        tryParseDate(reference.millisecondsSinceEpoch),
        reference,
      );
    });

    test('unwraps a Firestore Timestamp', () {
      expect(tryParseDate(_FakeTimestamp(reference)), reference);
    });

    test('returns null for a missing value', () {
      expect(tryParseDate(null), isNull);
    });

    test('returns null for an unparseable string instead of throwing', () {
      expect(tryParseDate('last tuesday'), isNull);
      expect(tryParseDate(''), isNull);
    });

    test('returns null for an unrelated object instead of throwing', () {
      expect(tryParseDate(const Object()), isNull);
      expect(tryParseDate(_WrongShape()), isNull);
      expect(tryParseDate(const {'seconds': 1}), isNull);
    });

    test('preserves the UTC flag of an ISO string', () {
      final utc = DateTime.utc(2026, 3, 1, 18, 30);
      final parsed = tryParseDate(utc.toIso8601String());
      expect(parsed!.isUtc, isTrue);
      expect(parsed, utc);
    });
  });

  group('parseDate', () {
    test('returns the parsed value when readable', () {
      expect(
        parseDate(reference.toIso8601String(), ifMissing: DateTime(2000)),
        reference,
      );
    });

    test('falls back when the value is missing', () {
      final fallback = DateTime(2000);
      expect(parseDate(null, ifMissing: fallback), fallback);
    });

    test('falls back when the value is unreadable', () {
      final fallback = DateTime(2000);
      expect(parseDate('nonsense', ifMissing: fallback), fallback);
      expect(parseDate(const Object(), ifMissing: fallback), fallback);
    });
  });
}
