import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

/// Sample menu for widget and cubit tests.
abstract final class MenuFixtures {
  static const categories = [
    MenuCategory(id: 'cat-momo', name: 'Momo', itemCount: 1),
    MenuCategory(id: 'cat-burgers', name: 'Burgers', itemCount: 1),
    MenuCategory(id: 'cat-drinks', name: 'Drinks', itemCount: 1),
  ];

  static const items = [
    MenuItem(
      id: 'chicken-momo',
      name: 'Chicken Momo',
      category: 'Momo',
      categoryId: 'cat-momo',
      sellingPrice: 180,
      estimatedCost: 62,
      unitsSold: 126,
      revenue: 22680,
      signal: MenuPerformanceSignal.highDemand,
    ),
    MenuItem(
      id: 'chicken-burger',
      name: 'Chicken Burger',
      category: 'Burgers',
      categoryId: 'cat-burgers',
      sellingPrice: 350,
      estimatedCost: 168,
      unitsSold: 82,
      revenue: 28700,
      signal: MenuPerformanceSignal.reviewCost,
    ),
    MenuItem(
      id: 'lemonade',
      name: 'Fresh Mint Lemonade',
      category: 'Drinks',
      categoryId: 'cat-drinks',
      sellingPrice: 150,
      estimatedCost: 30,
      unitsSold: 24,
      revenue: 3600,
      signal: MenuPerformanceSignal.healthyMargin,
    ),
  ];
}

/// In-memory [MenuRepository] over [MenuFixtures]; writes change its lists.
final class FakeMenuRepository implements MenuRepository {
  final items = [...MenuFixtures.items];
  final categories = [...MenuFixtures.categories];
  final requestedStarts = <DateTime>[];
  var _nextId = 0;

  @override
  Future<Either<Failure, List<MenuCategory>>> getCategories() async =>
      right([...categories]);

  @override
  Future<Either<Failure, List<MenuItem>>> getItems({
    required DateTime start,
    required DateTime end,
  }) async {
    requestedStarts.add(start);
    return right([...items]);
  }

  @override
  Future<Either<Failure, MenuPerformanceSummary>> getSummary({
    required DateTime start,
    required DateTime end,
  }) async => right(
    const MenuPerformanceSummary(
      bestSeller: (name: 'Chicken Momo', units: 126),
    ),
  );

  @override
  Future<Either<Failure, MenuItemPerformance>> getItemPerformance({
    required String itemId,
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) async => left(const UnknownFailure('Not used in these tests.'));

  @override
  Future<Either<Failure, String>> saveItem(MenuItemDraft draft) async {
    savedDrafts.add(draft);
    return right(draft.id ?? 'item-new-${_nextId++}');
  }

  final savedDrafts = <MenuItemDraft>[];
  final uploadedPhotos = <String>[];
  final removedPhotos = <String>[];

  /// Set to make photo uploads fail.
  Failure? photoFailure;

  @override
  Future<Either<Failure, Unit>> uploadItemPhoto({
    required String itemId,
    required PhotoPair photo,
  }) async {
    final failure = photoFailure;
    if (failure != null) return left(failure);
    uploadedPhotos.add(itemId);
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> removeItemPhoto(String itemId) async {
    removedPhotos.add(itemId);
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> deleteItem(String id) async {
    items.removeWhere((item) => item.id == id);
    return right(unit);
  }

  @override
  Future<Either<Failure, String>> saveCategory({
    String? id,
    required String name,
  }) async {
    final newId = id ?? 'cat-new-${_nextId++}';
    categories
      ..removeWhere((category) => category.id == newId)
      ..add(MenuCategory(id: newId, name: name));
    return right(newId);
  }

  @override
  Future<Either<Failure, Unit>> deleteCategory(String id) async {
    categories.removeWhere((category) => category.id == id);
    return right(unit);
  }
}
