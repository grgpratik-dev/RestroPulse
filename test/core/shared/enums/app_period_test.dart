import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';

void main() {
  final today = DateTime(2026, 12, 4);

  test('presets end on the restaurant date', () {
    expect(
      AppPeriod.today.rangeEndingOn(today),
      DateTimeRange(start: today, end: today),
    );
    expect(AppPeriod.week.rangeEndingOn(today)!.start, DateTime(2026, 11, 28));
    expect(AppPeriod.month.rangeEndingOn(today)!.start, DateTime(2026, 12));
    expect(AppPeriod.quarter.rangeEndingOn(today)!.start, DateTime(2026, 10));
    expect(AppPeriod.year.rangeEndingOn(today)!.start, DateTime(2026));
    expect(AppPeriod.custom.rangeEndingOn(today), isNull);
  });

  test('year and quarter cross the year boundary', () {
    final january = DateTime(2027, 1, 10);
    expect(AppPeriod.quarter.rangeEndingOn(january)!.start, DateTime(2026, 11));
    expect(AppPeriod.year.rangeEndingOn(january)!.start, DateTime(2026, 2));
  });

  test('previous period and exclusive end', () {
    final week = AppPeriod.week.rangeEndingOn(today)!;
    expect(previousPeriodStartFor(week), DateTime(2026, 11, 21));
    expect(exclusiveEndOf(week), DateTime(2026, 12, 5));
  });
}
