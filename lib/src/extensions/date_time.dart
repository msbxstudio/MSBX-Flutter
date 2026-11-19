import 'dart:core';

extension DateTimeExtensions on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  DateTime get date => DateTime(year, month, day);

  DateTime get time =>
      DateTime(0, 1, 1, hour, minute, second, millisecond, microsecond);
}
