import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/menu/data/datasources/menu_remote_datasource.dart';
import 'package:restropulse/src/features/menu/data/models/menu_item_request_model.dart';
import 'package:restropulse/src/features/menu/data/models/menu_response_models.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

final class MenuRepositoryImpl implements MenuRepository {
  MenuRepositoryImpl(this._remoteDatasource, this._connection);

  final MenuRemoteDatasource _remoteDatasource;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, List<MenuCategory>>> getCategories() =>
      runTask(() async {
        final rows = await _remoteDatasource.getCategories();
        return [
          for (final row in rows)
            MenuCategoryResponseModel.fromJson(row).toEntity(),
        ];
      }, connection: _connection);

  @override
  Future<Either<Failure, List<MenuItem>>> getItems({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getItemsPerformance(
      start: _date(start),
      end: _date(end),
    );
    return [
      for (final row in rows) MenuItemRowResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, MenuPerformanceSummary>> getSummary({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final row = await _remoteDatasource.getSummary(
      start: _date(start),
      end: _date(end),
    );
    return MenuSummaryResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, MenuItemPerformance>> getItemPerformance({
    required String itemId,
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) => runTask(() async {
    final row = await _remoteDatasource.getItemPerformance(
      id: itemId,
      start: _date(start),
      end: _date(end),
      previousStart: _date(previousStart),
    );
    return MenuItemPerformanceResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, String>> saveItem(MenuItemDraft draft) => runTask(
    () => _remoteDatasource.saveItem(
      id: draft.id,
      values: MenuItemRequestModel.fromDraft(draft).toJson(),
    ),
    connection: _connection,
  );

  @override
  Future<Either<Failure, Unit>> uploadItemPhoto({
    required String itemId,
    required PhotoPair photo,
  }) => _run(
    () => _remoteDatasource.uploadItemPhoto(itemId: itemId, photo: photo),
  );

  @override
  Future<Either<Failure, Unit>> removeItemPhoto(String itemId) =>
      _run(() => _remoteDatasource.removeItemPhoto(itemId));

  @override
  Future<Either<Failure, Unit>> deleteItem(String id) =>
      _run(() => _remoteDatasource.deleteItem(id));

  @override
  Future<Either<Failure, String>> saveCategory({
    String? id,
    required String name,
  }) => runTask(
    () => _remoteDatasource.saveCategory(id: id, name: name.trim()),
    connection: _connection,
  );

  @override
  Future<Either<Failure, Unit>> deleteCategory(String id) =>
      _run(() => _remoteDatasource.deleteCategory(id));

  Future<Either<Failure, Unit>> _run(Future<void> Function() action) =>
      runTask(() async {
        await action();
        return unit;
      }, connection: _connection);

  String _date(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';
}
