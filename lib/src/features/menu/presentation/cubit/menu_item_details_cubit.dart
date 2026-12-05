import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_item_performance_usecase.dart';

part 'menu_item_details_cubit.freezed.dart';

enum MenuItemDetailsStatus { loading, loaded, failure }

@freezed
abstract class MenuItemDetailsState with _$MenuItemDetailsState {
  const factory MenuItemDetailsState({
    required MenuItem item,
    @Default(MenuItemDetailsStatus.loading) MenuItemDetailsStatus status,
    MenuItemPerformance? performance,
    String? message,
  }) = _MenuItemDetailsState;
}

/// One item's details for a period. Reloading after an edit also refreshes
/// the header (name, category, price) from the database.
final class MenuItemDetailsCubit extends Cubit<MenuItemDetailsState> {
  MenuItemDetailsCubit(
    this._getPerformance, {
    required MenuItem item,
    required DateTimeRange range,
  }) : _range = range,
       super(MenuItemDetailsState(item: item));

  final GetMenuItemPerformanceUsecase _getPerformance;

  /// Inclusive, restaurant-local.
  final DateTimeRange _range;

  Future<void> load() async {
    emit(state.copyWith(status: MenuItemDetailsStatus.loading, message: null));
    final result = await _getPerformance((
      itemId: state.item.id,
      start: _range.start,
      end: exclusiveEndOf(_range),
      previousStart: previousPeriodStartFor(_range),
    ));
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: MenuItemDetailsStatus.failure,
          message: failure.message,
        ),
        (performance) => state.copyWith(
          status: MenuItemDetailsStatus.loaded,
          performance: performance,
          item: MenuItem(
            id: state.item.id,
            name: performance.itemName,
            category: performance.categoryName ?? 'Uncategorized',
            categoryId: performance.categoryId,
            sellingPrice: performance.sellingPrice,
            estimatedCost: performance.estimatedCost ?? 0,
            hasEstimatedCost: performance.estimatedCost != null,
            unitsSold: performance.unitsSold,
            revenue: performance.revenue,
            signal: performance.signal,
            notes: state.item.notes,
            imagePath: performance.imagePath,
            imageUrl: performance.imageUrl,
            thumbUrl: performance.thumbUrl,
          ),
        ),
      ),
    );
  }

  /// After an edit: keep what was saved (the details query does not return
  /// the notes), then reload the numbers.
  Future<void> applyEdit(MenuItemDraft saved) async {
    final item = state.item;
    emit(
      state.copyWith(
        item: MenuItem(
          id: item.id,
          name: saved.name,
          category: item.category,
          categoryId: saved.categoryId,
          sellingPrice: saved.sellingPrice,
          estimatedCost: saved.costPrice ?? 0,
          hasEstimatedCost: saved.costPrice != null,
          unitsSold: item.unitsSold,
          revenue: item.revenue,
          signal: item.signal,
          notes: saved.description,
          imagePath: item.imagePath,
          imageUrl: item.imageUrl,
          thumbUrl: item.thumbUrl,
        ),
      ),
    );
    await load();
  }
}
