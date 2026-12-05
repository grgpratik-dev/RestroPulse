/// `YYYY-MM-DD` for a restaurant-local calendar date.
String dbDate(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}-'
    '${value.month.toString().padLeft(2, '0')}-'
    '${value.day.toString().padLeft(2, '0')}';

/// A database date or local timestamp, read as wall-clock time (no zone).
DateTime localDateTime(String value) {
  final parsed = DateTime.parse(value);
  return DateTime(
    parsed.year,
    parsed.month,
    parsed.day,
    parsed.hour,
    parsed.minute,
    parsed.second,
  );
}
