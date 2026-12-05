import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_categories_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_category_usecase.dart';

part 'menu_categories_cubit.freezed.dart';

enum MenuCategoriesStatus { loading, loaded, failure }

/// The result of the last rename/add/delete; the screen shows it.
enum MenuCategoryAction { idle, saving, saved, deleted, failure }

@freezed
abstract class MenuCategoriesState with _$MenuCategoriesState {
  const MenuCategoriesState._();

  const factory MenuCategoriesState({
    @Default(MenuCategoriesStatus.loading) MenuCategoriesStatus status,
    @Default(<MenuCategory>[]) List<MenuCategory> categories,
    @Default(MenuCategoryAction.idle) MenuCategoryAction action,
    String? message,
  }) = _MenuCategoriesState;

  int get totalItems =>
      categories.fold(0, (total, category) => total + category.itemCount);
}

final class MenuCategoriesCubit extends Cubit<MenuCategoriesState> {
  MenuCategoriesCubit(this._getCategories, this._saveCategory, this._delete)
    : super(const MenuCategoriesState());

  final GetMenuCategoriesUsecase _getCategories;
  final SaveMenuCategoryUsecase _saveCategory;
  final DeleteMenuCategoryUsecase _delete;

  Future<void> load() async {
    final result = await _getCategories(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: state.categories.isEmpty
              ? MenuCategoriesStatus.failure
              : MenuCategoriesStatus.loaded,
          message: failure.message,
        ),
        (categories) => state.copyWith(
          status: MenuCategoriesStatus.loaded,
          categories: categories,
        ),
      ),
    );
  }

  Future<void> save({String? id, required String name}) async {
    emit(state.copyWith(action: MenuCategoryAction.saving, message: null));
    final result = await _saveCategory((id: id, name: name));
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          action: MenuCategoryAction.failure,
          message: failure.message,
        ),
      ),
      (_) async {
        await load();
        if (!isClosed) emit(state.copyWith(action: MenuCategoryAction.saved));
      },
    );
  }

  Future<void> delete(String id) async {
    emit(state.copyWith(action: MenuCategoryAction.saving, message: null));
    final result = await _delete(id);
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          action: MenuCategoryAction.failure,
          message: failure.message,
        ),
      ),
      (_) async {
        await load();
        if (!isClosed) {
          emit(state.copyWith(action: MenuCategoryAction.deleted));
        }
      },
    );
  }
}
