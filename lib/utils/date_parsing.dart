/// Tolerant date coercion for values read back out of Firestore.
///
/// The models write dates as ISO 8601 strings, but a document can hold other
/// shapes: a Firestore `Timestamp` if it was written from the console or with
/// `FieldValue.serverTimestamp()`, an epoch integer, or nothing at all for a
/// field that was never set. `DateTime.parse` throws on every one of those,
/// which turns a single odd document into a crash for the whole screen.
library;

/// Returns [value] as a [DateTime], or null if it cannot be interpreted.
///
/// Accepts a [DateTime], an ISO 8601 [String], epoch milliseconds as an [int],
/// and any object exposing `toDate()` - which covers Firestore's `Timestamp`
/// without making the models depend on cloud_firestore.
DateTime? tryParseDate(Object? value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);

  try {
    final dynamic candidate = value;
    final result = candidate.toDate();
    if (result is DateTime) return result;
  } catch (_) {
    // Not a Timestamp-like object; fall through to null.
  }
  return null;
}

/// Returns [value] as a [DateTime], falling back to [ifMissing] when it cannot
/// be interpreted. Use for fields the model treats as non-nullable.
DateTime parseDate(Object? value, {required DateTime ifMissing}) =>
    tryParseDate(value) ?? ifMissing;
