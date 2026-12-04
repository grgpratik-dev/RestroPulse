import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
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
    String? message,
  }) = _MenuState;
}

final class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._repository) : super(const MenuState());

  final MenuRepository _repository;

  Future<void> load() async {
    if (state.status == MenuLoadStatus.loading) return;
    emit(state.copyWith(status: MenuLoadStatus.loading, message: null));
    final results = await Future.wait([
      _repository.getItems(state.period),
      _repository.getCategories(),
    ]);
    if (isClosed) return;
    final items = results[0] as dynamic;
    final categories = results[1] as dynamic;
    if (items.isLeft() || categories.isLeft()) {
      final failure = items.isLeft()
          ? items.getLeft().toNullable()
          : categories.getLeft().toNullable();
      emit(
        state.copyWith(
          status: MenuLoadStatus.failure,
          message: failure?.message,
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
      ),
    );
  }

  Future<void> setPeriod(MenuAnalysisPeriod period) async {
    emit(state.copyWith(period: period));
    await load();
  }

  Future<bool> deleteItem(String id) async {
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
        load();
        return true;
      },
    );
  }
}
