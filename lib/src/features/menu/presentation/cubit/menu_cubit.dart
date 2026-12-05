import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_item_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_items_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_summary_usecase.dart';

part 'menu_cubit.freezed.dart';

enum MenuLoadStatus { initial, loading, loaded, saving, failure }

@freezed
abstract class MenuState with _$MenuState {
  const MenuState._();

  const factory MenuState({
    required DateTime today,
    @Default(MenuLoadStatus.initial) MenuLoadStatus status,
    @Default(AppPeriod.month) AppPeriod period,

    /// Set when [period] is [AppPeriod.custom].
    DateTimeRange? customRange,
    @Default(<MenuItem>[]) List<MenuItem> items,
    MenuPerformanceSummary? summary,
    String? message,
  }) = _MenuState;

  /// Inclusive, in restaurant-local dates.
  DateTimeRange get range =>
      customRange ??
      period.rangeEndingOn(today) ??
      DateTimeRange(start: today, end: today);
}

/// The Menu tab: items with their numbers for the chosen period (1M by
/// default) and the period's highlights.
final class MenuCubit extends Cubit<MenuState> {
  MenuCubit(
    this._getItems,
    this._getSummary,
    this._deleteItem, {
    required DateTime today,
  }) : super(MenuState(today: today));

  final GetMenuItemsUsecase _getItems;
  final GetMenuSummaryUsecase _getSummary;
  final DeleteMenuItemUsecase _deleteItem;
  int _loadVersion = 0;

  /// [today] lets a refresh roll over to the restaurant's new month.
  Future<void> load({DateTime? today}) async {
    if (state.status == MenuLoadStatus.saving) return;
    final version = ++_loadVersion;
    emit(
      state.copyWith(
        today: today ?? state.today,
        status: MenuLoadStatus.loading,
        message: null,
      ),
    );
    final start = state.range.start;
    final end = exclusiveEndOf(state.range);
    final (items, summary) = await (
      _getItems((start: start, end: end)),
      _getSummary((start: start, end: end)),
    ).wait;
    if (isClosed || version != _loadVersion) return;
    final failure =
        items.getLeft().toNullable() ?? summary.getLeft().toNullable();
    if (failure != null) {
      emit(
        state.copyWith(
          status: MenuLoadStatus.failure,
          message: failure.message,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: MenuLoadStatus.loaded,
        items: items.getRight().toNullable() ?? const <MenuItem>[],
        summary: summary.getRight().toNullable(),
      ),
    );
  }

  Future<void> setPeriod(AppPeriod period) async {
    if (period == AppPeriod.custom ||
        state.period == period ||
        state.status == MenuLoadStatus.saving) {
      return;
    }
    emit(state.copyWith(period: period, customRange: null, summary: null));
    await load();
  }

  Future<void> selectCustomRange(DateTimeRange range) async {
    if (state.status == MenuLoadStatus.saving) return;
    emit(
      state.copyWith(
        period: AppPeriod.custom,
        customRange: range,
        summary: null,
      ),
    );
    await load();
  }

  Future<bool> deleteItem(String id) async {
    if (state.status == MenuLoadStatus.saving) return false;
    _loadVersion++;
    emit(state.copyWith(status: MenuLoadStatus.saving, message: null));
    final result = await _deleteItem(id);
    if (isClosed) return false;
    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: MenuLoadStatus.failure,
            message: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(state.copyWith(status: MenuLoadStatus.loaded));
        load();
        return true;
      },
    );
  }
}
