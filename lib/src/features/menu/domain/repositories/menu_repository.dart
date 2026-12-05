import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';

final class MenuItemDraft {
  const MenuItemDraft({
    this.id,
    required this.name,
    required this.categoryId,
    required this.sellingPrice,
    required this.costPrice,
    this.description,
  });

  final String? id;
  final String name;
  final String? categoryId;
  final double sellingPrice;
  final double? costPrice;
  final String? description;
}

/// Dates are restaurant-local calendar dates; `end` is exclusive.
abstract interface class MenuRepository {
  Future<Either<Failure, List<MenuCategory>>> getCategories();

  Future<Either<Failure, List<MenuItem>>> getItems({
    required DateTime start,
    required DateTime end,
  });

  Future<Either<Failure, MenuPerformanceSummary>> getSummary({
    required DateTime start,
    required DateTime end,
  });

  Future<Either<Failure, MenuItemPerformance>> getItemPerformance({
    required String itemId,
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  });

  /// Returns the item id (new or existing).
  Future<Either<Failure, String>> saveItem(MenuItemDraft draft);

  /// [photo] is already optimized. Replaces the dish's current photo, whose
  /// files are deleted.
  Future<Either<Failure, Unit>> uploadItemPhoto({
    required String itemId,
    required PhotoPair photo,
  });

  /// Clears the dish's photo and deletes its files.
  Future<Either<Failure, Unit>> removeItemPhoto(String itemId);

  Future<Either<Failure, Unit>> deleteItem(String id);

  /// Returns the category's id (new or existing).
  Future<Either<Failure, String>> saveCategory({
    String? id,
    required String name,
  });

  Future<Either<Failure, Unit>> deleteCategory(String id);
}
