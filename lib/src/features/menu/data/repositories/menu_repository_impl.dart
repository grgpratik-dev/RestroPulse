import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/menu/data/datasources/menu_remote_datasource.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

final class MenuRepositoryImpl implements MenuRepository {
  MenuRepositoryImpl(this._remote, this._connection);

  final MenuRemoteDatasource _remote;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, List<MenuCategory>>> getCategories() =>
      runTask(() async {
        final rows = await _remote.getCategories();
        return rows
            .map(
              (row) => MenuCategory(
                id: row['id'] as String,
                name: row['name'] as String,
                sortOrder: (row['sort_order'] as num?)?.toInt() ?? 0,
              ),
            )
            .toList();
      }, connection: _connection);

  @override
  Future<Either<Failure, List<MenuItem>>> getItems(MenuAnalysisPeriod period) =>
      runTask(() async {
        final range = period.range;
        final rows = await _remote.getItemsPerformance(
          startDate: range.start,
          endDate: range.end,
        );
        return rows.map((row) {
          final price = (row['selling_price'] as num?)?.toDouble() ?? 0;
          final cost = (row['cost_price'] as num?)?.toDouble();
          return MenuItem(
            id: row['item_id'] as String,
            name: row['item_name'] as String,
            category: (row['category_name'] as String?) ?? 'Uncategorized',
            categoryId: row['category_id'] as String?,
            sellingPrice: price,
            estimatedCost: cost ?? 0,
            unitsSold: (row['units_sold'] as num?)?.toInt() ?? 0,
            revenue: (row['revenue'] as num?)?.toDouble() ?? 0,
            historicalCost: 0,
            ordersContainingItem: 0,
            notes: row['description'] as String?,
            imagePath: row['image_path'] as String?,
          );
        }).toList();
      }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveItem(MenuItemDraft draft) => _run(
    () => _remote.saveItem({
      if (draft.id != null) 'id': draft.id,
      'name': draft.name,
      'category_id': draft.categoryId,
      'selling_price': draft.sellingPrice,
      'cost_price': draft.costPrice,
      'description': draft.description,
      'image_path': draft.imagePath,
    }),
  );

  @override
  Future<Either<Failure, Unit>> deleteItem(String id) =>
      _run(() => _remote.deleteItem(id));

  @override
  Future<Either<Failure, Unit>> saveCategory({
    String? id,
    required String name,
  }) => _run(() => _remote.saveCategory(id: id, name: name));

  @override
  Future<Either<Failure, Unit>> deleteCategory(String id) =>
      _run(() => _remote.deleteCategory(id));

  Future<Either<Failure, Unit>> _run(Future<void> Function() action) =>
      runTask(() async {
        await action();
        return unit;
      }, connection: _connection);
}

extension MenuAnalysisPeriodRange on MenuAnalysisPeriod {
  ({DateTime start, DateTime end}) get range {
    final now = DateTime.now();
    final end = DateTime(now.year, now.month + 1);
    final start = DateTime(now.year, now.month - months + 1);
    return (start: start, end: end);
  }
}
