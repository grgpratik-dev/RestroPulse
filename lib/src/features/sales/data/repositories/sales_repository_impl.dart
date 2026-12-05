import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/sales/data/datasources/sales_remote_datasource.dart';
import 'package:restropulse/src/features/sales/data/models/order_request_model.dart';
import 'package:restropulse/src/features/sales/data/models/sales_response_models.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

final class SalesRepositoryImpl implements SalesRepository {
  SalesRepositoryImpl(this._remoteDatasource, this._connection);

  final SalesRemoteDatasource _remoteDatasource;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, List<MenuItemSnapshot>>> getSellableItems() =>
      runTask(() async {
        final rows = await _remoteDatasource.getSellableItems();
        return [
          for (final row in rows)
            SellableItemResponseModel.fromJson(row).toEntity(),
        ];
      }, connection: _connection);

  @override
  Future<Either<Failure, SalesSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) => runTask(() async {
    final row = await _remoteDatasource.getSummary(
      start: _date(start),
      end: _date(end),
      previousStart: _date(previousStart),
    );
    return SalesSummaryResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, List<ChannelSales>>> getSalesByChannel({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getSalesByChannel(
      start: _date(start),
      end: _date(end),
    );
    return [
      for (final row in rows)
        ChannelSalesResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, List<SalesTrendPoint>>> getTrend({
    required DateTime start,
    required DateTime end,
    required SalesTrendGrouping grouping,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getTrend(
      start: _date(start),
      end: _date(end),
      groupBy: grouping.dbValue,
    );
    return [
      for (final row in rows)
        SalesTrendPointResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, List<SalesOrder>>> getOrdersPage({
    required DateTime start,
    required DateTime end,
    OrderChannel? channel,
    required int limit,
    required int offset,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getOrdersPage(
      start: _date(start),
      end: _date(end),
      channel: channel == null ? null : orderChannelToDb(channel),
      limit: limit,
      offset: offset,
    );
    return [
      for (final row in rows) OrderResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, List<TopDish>>> getTopDishes({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getItemsPerformance(
      start: _date(start),
      end: _date(end),
    );
    final dishes = [
      for (final row in rows) TopDishResponseModel.fromJson(row).toEntity(),
    ]..removeWhere((dish) => dish.unitsSold <= 0);
    return dishes..sort((a, b) {
      final byUnits = b.unitsSold.compareTo(a.unitsSold);
      return byUnits != 0 ? byUnits : b.revenue.compareTo(a.revenue);
    });
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveOrder(OrderDraft draft) =>
      runTask(() async {
        await _remoteDatasource.saveOrder(
          OrderRequestModel.fromDraft(draft).toJson(),
        );
        return unit;
      }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveBatch(List<OrderDraft> drafts) => runTask(
    () async {
      await _remoteDatasource.saveBatch([
        for (final draft in drafts) OrderRequestModel.fromDraft(draft).toJson(),
      ]);
      return unit;
    },
    connection: _connection,
  );

  @override
  Future<Either<Failure, Unit>> updateOrder(String id, OrderDraft draft) =>
      runTask(() async {
        await _remoteDatasource.updateOrder(
          id,
          OrderRequestModel.fromDraft(draft).toJson(),
        );
        return unit;
      }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> deleteOrder(String id) => runTask(() async {
    await _remoteDatasource.deleteOrder(id);
    return unit;
  }, connection: _connection);

  String _date(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';
}
