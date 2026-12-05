import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_wastage_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_by_reason_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_page_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_summary_usecase.dart';

part 'wastage_cubit.freezed.dart';

enum WastageStatus { initial, loading, loaded, failure }

@freezed
abstract class WastageState with _$WastageState {
  const WastageState._();

  const factory WastageState({
    @Default(WastageStatus.initial) WastageStatus status,

    /// The restaurant's current date (`RestaurantContextCubit`).
    required DateTime today,
    @Default(AppPeriod.month) AppPeriod period,

    /// Set when [period] is [AppPeriod.custom].
    DateTimeRange? customRange,
    WastageSummary? summary,
    @Default(<WastageReasonTotal>[]) List<WastageReasonTotal> reasons,
    @Default(<WastageEntry>[]) List<WastageEntry> entries,
    @Default(false) bool hasMore,
    @Default(false) bool loadingMore,
    String? message,
  }) = _WastageState;

  /// Inclusive, in restaurant-local dates.
  DateTimeRange get range =>
      customRange ??
      period.rangeEndingOn(today) ??
      DateTimeRange(start: today, end: today);

  int get days => range.end.difference(range.start).inDays + 1;

  bool get hasWastage => (summary?.count ?? 0) > 0;
}

/// The Wastage side of the Costs tab (spec §51): totals and reasons for the
/// whole period from the database, entries a page at a time.
final class WastageCubit extends Cubit<WastageState> {
  WastageCubit(
    this._getSummary,
    this._getByReason,
    this._getPage,
    this._delete, {
    required DateTime today,
  }) : super(WastageState(today: today));

  static const pageSize = 30;

  final GetWastageSummaryUsecase _getSummary;
  final GetWastageByReasonUsecase _getByReason;
  final GetWastagePageUsecase _getPage;
  final DeleteWastageUsecase _delete;
  int _version = 0;

  /// [today] lets a refresh follow the restaurant's midnight.
  Future<void> load({DateTime? today}) async {
    final version = ++_version;
    emit(
      state.copyWith(
        today: today ?? state.today,
        status: WastageStatus.loading,
        message: null,
      ),
    );
    final range = state.range;
    final end = exclusiveEndOf(range);
    final (summary, reasons, page) = await (
      _getSummary((
        start: range.start,
        end: end,
        previousStart: previousPeriodStartFor(range),
      )),
      _getByReason((start: range.start, end: end)),
      _page(offset: 0),
    ).wait;
    if (isClosed || version != _version) return;

    final failure =
        summary.getLeft().toNullable() ??
        reasons.getLeft().toNullable() ??
        page.getLeft().toNullable();
    if (failure != null) {
      emit(
        state.copyWith(status: WastageStatus.failure, message: failure.message),
      );
      return;
    }
    final entries = page.getRight().toNullable() ?? const <WastageEntry>[];
    emit(
      state.copyWith(
        status: WastageStatus.loaded,
        summary: summary.getRight().toNullable(),
        reasons: reasons.getRight().toNullable() ?? const [],
        entries: entries,
        hasMore: entries.length == pageSize,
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

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore) return;
    if (state.status != WastageStatus.loaded) return;
    final version = _version;
    emit(state.copyWith(loadingMore: true));
    final result = await _page(offset: state.entries.length);
    if (isClosed || version != _version) return;
    emit(
      result.fold(
        (failure) =>
            state.copyWith(loadingMore: false, message: failure.message),
        (page) => state.copyWith(
          loadingMore: false,
          entries: [...state.entries, ...page],
          hasMore: page.length == pageSize,
        ),
      ),
    );
  }

  /// Deletes and reloads. Returns the failure, or null when it worked.
  Future<Failure?> delete(String id) async {
    final result = await _delete(id);
    if (isClosed) return null;
    return result.fold((failure) => failure, (_) {
      load();
      return null;
    });
  }

  Future<Either<Failure, List<WastageEntry>>> _page({required int offset}) =>
      _getPage((
        start: state.range.start,
        end: exclusiveEndOf(state.range),
        limit: pageSize,
        offset: offset,
      ));
}
