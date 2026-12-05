import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_insights_drivers_usecase.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_insights_overview_usecase.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_pulse_snapshot_usecase.dart';

part 'insights_cubit.freezed.dart';

enum InsightsStatus { initial, loading, loaded, failure }

@freezed
abstract class InsightsState with _$InsightsState {
  const InsightsState._();

  const factory InsightsState({
    @Default(InsightsStatus.initial) InsightsStatus status,

    /// The restaurant's current date (`RestaurantContextCubit`).
    required DateTime today,
    @Default(AppPeriod.month) AppPeriod period,

    /// Set when [period] is [AppPeriod.custom].
    DateTimeRange? customRange,
    InsightsOverview? overview,
    InsightsDrivers? drivers,

    /// Always the last 7 days and today, whatever the period.
    PulseSnapshot? pulse,
    String? message,
  }) = _InsightsState;

  /// Inclusive, in restaurant-local dates.
  DateTimeRange get range =>
      customRange ??
      period.rangeEndingOn(today) ??
      DateTimeRange(start: today, end: today);

  int get days => range.end.difference(range.start).inDays + 1;
}

/// The Insights tab (spec §51): the Pulse and today's alert, then what the
/// period earned and why.
final class InsightsCubit extends Cubit<InsightsState> {
  InsightsCubit(
    this._getOverview,
    this._getDrivers,
    this._getPulse, {
    required DateTime today,
  }) : super(InsightsState(today: today));

  final GetInsightsOverviewUsecase _getOverview;
  final GetInsightsDriversUsecase _getDrivers;
  final GetPulseSnapshotUsecase _getPulse;
  int _version = 0;

  /// [today] lets a refresh follow the restaurant's midnight.
  Future<void> load({DateTime? today}) async {
    final version = ++_version;
    emit(
      state.copyWith(
        today: today ?? state.today,
        status: InsightsStatus.loading,
        message: null,
      ),
    );
    final range = state.range;
    final end = exclusiveEndOf(range);
    final (overview, drivers, pulse) = await (
      _getOverview((
        start: range.start,
        end: end,
        previousStart: previousPeriodStartFor(range),
      )),
      _getDrivers((start: range.start, end: end)),
      _getPulse(state.today),
    ).wait;
    if (isClosed || version != _version) return;

    final failure =
        overview.getLeft().toNullable() ??
        drivers.getLeft().toNullable() ??
        pulse.getLeft().toNullable();
    if (failure != null) {
      emit(
        state.copyWith(
          status: InsightsStatus.failure,
          message: failure.message,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: InsightsStatus.loaded,
        overview: overview.getRight().toNullable(),
        drivers: drivers.getRight().toNullable(),
        pulse: pulse.getRight().toNullable(),
      ),
    );
  }

  Future<void> selectPeriod(AppPeriod period) async {
    if (period == AppPeriod.custom || period == state.period) return;
    emit(state.copyWith(period: period, customRange: null));
    await load();
  }

  Future<void> selectCustomRange(DateTimeRange range) async {
    emit(state.copyWith(period: AppPeriod.custom, customRange: range));
    await load();
  }
}
