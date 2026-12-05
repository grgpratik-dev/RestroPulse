import 'package:flutter/material.dart' show DateTimeRange;

/// The one set of period options used on every analytics screen (spec §51,
/// §50 #10). Ranges are inclusive and end on the restaurant's local date
/// (`RestaurantContextCubit`), never the phone's.
enum AppPeriod {
  today('Today'),
  week('7D'),
  month('1M'),
  quarter('3M'),
  year('1Y'),
  custom('Custom');

  const AppPeriod(this.label);

  final String label;

  /// The presets shown as chips; [custom] is the calendar button.
  static const presets = [today, week, month, quarter, year];

  /// Inclusive range ending on [today]. Months are calendar months to date:
  /// 1M is "this month so far", 3M starts two months earlier, 1Y covers the
  /// twelve months ending with this one. [custom] has no preset range.
  DateTimeRange? rangeEndingOn(DateTime today) {
    final end = DateTime(today.year, today.month, today.day);
    final start = switch (this) {
      AppPeriod.today => end,
      AppPeriod.week => DateTime(end.year, end.month, end.day - 6),
      AppPeriod.month => DateTime(end.year, end.month),
      AppPeriod.quarter => DateTime(end.year, end.month - 2),
      AppPeriod.year => DateTime(end.year, end.month - 11),
      AppPeriod.custom => null,
    };
    return start == null ? null : DateTimeRange(start: start, end: end);
  }
}

/// Start of the equally long period just before [range] (for "vs previous").
DateTime previousPeriodStartFor(DateTimeRange range) {
  final days = range.end.difference(range.start).inDays + 1;
  return DateTime(range.start.year, range.start.month, range.start.day - days);
}

/// The day after [range]'s inclusive end: the exclusive end the database
/// functions take.
DateTime exclusiveEndOf(DateTimeRange range) =>
    DateTime(range.end.year, range.end.month, range.end.day + 1);
