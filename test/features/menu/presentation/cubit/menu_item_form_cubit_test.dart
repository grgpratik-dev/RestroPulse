import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_categories_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/remove_menu_item_photo_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_item_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/upload_menu_item_photo_usecase.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_form_cubit.dart';

import '../../../../support/menu_fixtures.dart';

void main() {
  MenuItemFormCubit cubitFor(FakeMenuRepository repository) =>
      MenuItemFormCubit(
        GetMenuCategoriesUsecase(repository),
        SaveMenuCategoryUsecase(repository),
        SaveMenuItemUsecase(repository),
        UploadMenuItemPhotoUsecase(repository),
        RemoveMenuItemPhotoUsecase(repository),
      );

  const draft = MenuItemDraft(
    name: 'Veg Momo',
    categoryId: 'cat-momo',
    sellingPrice: 160,
    costPrice: 50,
  );
  final photo = (
    full: Uint8List.fromList([1, 2]),
    thumb: Uint8List.fromList([1]),
  );

  test(
    'a new dish saves first, then its photo goes under the new id',
    () async {
      final repository = FakeMenuRepository();
      final cubit = cubitFor(repository);
      addTearDown(cubit.close);

      await cubit.save(draft, photo: photo);

      expect(repository.savedDrafts.single.name, 'Veg Momo');
      expect(repository.uploadedPhotos.single, startsWith('item-new'));
      expect(cubit.state.submit, MenuItemFormSubmit.saved);
    },
  );

  test('a new photo for an existing dish goes under that dish', () async {
    final repository = FakeMenuRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.save(
      const MenuItemDraft(
        id: 'chicken-momo',
        name: 'Chicken Momo',
        categoryId: 'cat-momo',
        sellingPrice: 180,
        costPrice: 62,
      ),
      photo: photo,
    );

    expect(repository.uploadedPhotos, ['chicken-momo']);
  });

  test('removing a photo removes it from that dish', () async {
    final repository = FakeMenuRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.save(
      const MenuItemDraft(
        id: 'chicken-momo',
        name: 'Chicken Momo',
        categoryId: 'cat-momo',
        sellingPrice: 180,
        costPrice: 62,
      ),
      removePhoto: true,
    );

    expect(repository.removedPhotos, ['chicken-momo']);
    expect(repository.uploadedPhotos, isEmpty);
  });

  test('a failed upload still counts the dish as saved', () async {
    final repository = FakeMenuRepository()
      ..photoFailure = const NetworkFailure('No connection');
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.save(draft, photo: photo);

    expect(repository.savedDrafts, hasLength(1));
    expect(cubit.state.submit, MenuItemFormSubmit.savedWithoutPhoto);
  });
}
