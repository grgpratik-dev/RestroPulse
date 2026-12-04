import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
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
    this.imagePath,
  });

  final String? id;
  final String name;
  final String? categoryId;
  final double sellingPrice;
  final double? costPrice;
  final String? description;
  final String? imagePath;
}

abstract interface class MenuRepository {
  Future<Either<Failure, List<MenuCategory>>> getCategories();
  Future<Either<Failure, List<MenuItem>>> getItems(MenuAnalysisPeriod period);
  Future<Either<Failure, MenuPerformanceSummary>> getSummary(
    MenuAnalysisPeriod period,
  );
  Future<Either<Failure, MenuItemPerformance>> getItemPerformance(
    String id,
    MenuAnalysisPeriod period,
  );
  Future<Either<Failure, Unit>> saveItem(MenuItemDraft draft);
  Future<Either<Failure, Unit>> deleteItem(String id);
  Future<Either<Failure, Unit>> saveCategory({
    String? id,
    required String name,
  });
  Future<Either<Failure, Unit>> deleteCategory(String id);
}
