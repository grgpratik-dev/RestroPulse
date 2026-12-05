import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_categories_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/remove_menu_item_photo_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_item_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/upload_menu_item_photo_usecase.dart';

part 'menu_item_form_cubit.freezed.dart';

/// [savedWithoutPhoto]: the dish saved but its photo did not upload; the
/// owner can add it again from Edit.
enum MenuItemFormSubmit { idle, saving, saved, savedWithoutPhoto, failure }

@freezed
abstract class MenuItemFormState with _$MenuItemFormState {
  const factory MenuItemFormState({
    @Default(<MenuCategory>[]) List<MenuCategory> categories,
    @Default(false) bool categoriesLoaded,

    /// Set after "+ Add New Category" so the form can select it.
    String? createdCategoryId,
    @Default(MenuItemFormSubmit.idle) MenuItemFormSubmit submit,
    String? message,
  }) = _MenuItemFormState;
}

/// Loads categories, adds one inline, and saves the item. The field values
/// are form state and stay in the screen.
final class MenuItemFormCubit extends Cubit<MenuItemFormState> {
  MenuItemFormCubit(
    this._getCategories,
    this._saveCategory,
    this._saveItem,
    this._uploadPhoto,
    this._removePhoto,
  ) : super(const MenuItemFormState());

  final GetMenuCategoriesUsecase _getCategories;
  final SaveMenuCategoryUsecase _saveCategory;
  final SaveMenuItemUsecase _saveItem;
  final UploadMenuItemPhotoUsecase _uploadPhoto;
  final RemoveMenuItemPhotoUsecase _removePhoto;

  Future<void> loadCategories() async {
    final result = await _getCategories(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(message: failure.message),
        (categories) =>
            state.copyWith(categories: categories, categoriesLoaded: true),
      ),
    );
  }

  Future<void> addCategory(String name) async {
    emit(state.copyWith(submit: MenuItemFormSubmit.saving, message: null));
    final result = await _saveCategory((id: null, name: name));
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          submit: MenuItemFormSubmit.failure,
          message: failure.message,
        ),
      ),
      (id) async {
        await loadCategories();
        if (!isClosed) {
          emit(
            state.copyWith(
              submit: MenuItemFormSubmit.idle,
              createdCategoryId: id,
            ),
          );
        }
      },
    );
  }

  /// Saves the dish, then uploads [photo] (replacing the current one) or,
  /// with [removePhoto], deletes the current one.
  Future<void> save(
    MenuItemDraft draft, {
    PhotoPair? photo,
    bool removePhoto = false,
  }) async {
    if (state.submit == MenuItemFormSubmit.saving) return;
    emit(state.copyWith(submit: MenuItemFormSubmit.saving, message: null));
    final saved = await _saveItem(draft);
    if (isClosed) return;
    final id = saved.getRight().toNullable();
    if (id == null) {
      emit(
        state.copyWith(
          submit: MenuItemFormSubmit.failure,
          message: saved.getLeft().toNullable()?.message,
        ),
      );
      return;
    }
    final photoResult = photo != null
        ? await _uploadPhoto((itemId: id, photo: photo))
        : removePhoto
        ? await _removePhoto(id)
        : null;
    if (isClosed) return;
    final photoFailure = photoResult?.getLeft().toNullable();
    emit(
      state.copyWith(
        submit: photoFailure == null
            ? MenuItemFormSubmit.saved
            : MenuItemFormSubmit.savedWithoutPhoto,
        message: photoFailure?.message,
      ),
    );
  }
}
