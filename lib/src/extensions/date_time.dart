import 'dart:core';

/// Provides calendar-day comparisons and local date and time projections.
extension DateTimeExtensions on DateTime {
  /// Whether this value's calendar fields match the current local date.
  ///
  /// Compares year, month, and day without converting this value to local time.
  /// For a UTC value, call `toLocal()` first if a local-day comparison is needed.
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// A local midnight constructed from this value's year, month, and day.
  ///
  /// Does not preserve [DateTime.isUtc] or convert the source value's time zone.
  DateTime get date => DateTime(year, month, day);

  /// A local [DateTime] with this value's time fields on January 1 of year 0.
  ///
  /// Preserves microsecond precision, but not [DateTime.isUtc]. The result is
  /// a date-time value with an arbitrary reference date, rather than a duration.
  DateTime get time =>
      DateTime(0, 1, 1, hour, minute, second, millisecond, microsecond);
}
