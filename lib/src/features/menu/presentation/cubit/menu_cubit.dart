import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

part 'menu_cubit.freezed.dart';

enum MenuLoadStatus { initial, loading, loaded, saving, failure }

@freezed
abstract class MenuState with _$MenuState {
  const factory MenuState({
    @Default(MenuLoadStatus.initial) MenuLoadStatus status,
    @Default(MenuAnalysisPeriod.month) MenuAnalysisPeriod period,
    @Default(<MenuItem>[]) List<MenuItem> items,
    @Default(<MenuCategory>[]) List<MenuCategory> categories,
    MenuPerformanceSummary? summary,
    String? message,
  }) = _MenuState;
}

final class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._repository) : super(const MenuState());

  final MenuRepository _repository;
  int _loadVersion = 0;

  Future<void> load() async {
    if (state.status == MenuLoadStatus.saving) return;
    final version = ++_loadVersion;
    final period = state.period;
    emit(state.copyWith(status: MenuLoadStatus.loading, message: null));
    final (items, categories, summary) = await (
      _repository.getItems(period),
      _repository.getCategories(),
      _repository.getSummary(period),
    ).wait;
    if (isClosed || version != _loadVersion) return;
    final failure =
        items.getLeft().toNullable() ??
        categories.getLeft().toNullable() ??
        summary.getLeft().toNullable();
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
        categories:
            categories.getRight().toNullable() ?? const <MenuCategory>[],
        summary: summary.getRight().toNullable(),
      ),
    );
  }

  Future<void> setPeriod(MenuAnalysisPeriod period) async {
    if (state.period == period || state.status == MenuLoadStatus.saving) return;
    emit(state.copyWith(period: period, summary: null, items: const []));
    await load();
  }

  Future<bool> deleteItem(String id) async {
    if (state.status == MenuLoadStatus.saving) return false;
    _loadVersion++;
    emit(state.copyWith(status: MenuLoadStatus.saving, message: null));
    final result = await _repository.deleteItem(id);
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
