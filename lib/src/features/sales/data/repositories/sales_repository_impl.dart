import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/sales/data/datasources/sales_remote_datasource.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

final class SalesRepositoryImpl implements SalesRepository {
  SalesRepositoryImpl(this._remote, this._connection);

  final SalesRemoteDatasource _remote;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, List<MenuItemSnapshot>>> getSellableItems() =>
      runTask(() async {
        final rows = await _remote.getSellableItems();
        return [
          for (final row in rows)
            MenuItemSnapshot(
              id: row['id'] as String,
              name: row['name'] as String,
              category:
                  (row['menu_categories'] as Map?)?['name'] as String? ??
                  'Uncategorized',
              sellingPrice: row['selling_price'] as num,
              estimatedCost: row['cost_price'] as num? ?? 0,
            ),
        ];
      }, connection: _connection);

  @override
  Future<Either<Failure, List<SalesOrder>>> getOrders(
    DateTime start,
    DateTime end,
  ) => runTask(() async {
    final rows = await _remote.getOrders(start, end);
    return [
      for (final row in rows)
        SalesOrder(
          id: row['id'] as String,
          restaurantId: row['restaurant_id'] as String,
          orderNumber: '#${row['order_number'].toString().padLeft(4, '0')}',
          orderedAt: DateTime.parse(row['ordered_at'] as String).toLocal(),
          channel: switch (row['channel']) {
            'dine_in' => OrderChannel.dineIn,
            'takeaway' => OrderChannel.takeaway,
            'delivery' => OrderChannel.delivery,
            _ => throw const FormatException('Unknown order channel'),
          },
          discount: row['discount_amount'] as num,
          notes: row['notes'] as String?,
          items: [
            for (final item in row['order_items'] as List)
              SalesOrderItem(
                id: item['id'] as String,
                menuItemId: item['menu_item_id'] as String? ?? '',
                name: item['item_name'] as String,
                quantity: item['quantity'] as int,
                unitPrice: item['unit_price'] as num,
                unitCost: item['unit_cost'] as num? ?? 0,
              ),
          ],
        ),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveOrder(OrderDraft draft) =>
      runTask(() async {
        await _remote.saveOrder(_payload(draft));
        return unit;
      }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> saveBatch(List<OrderDraft> drafts) =>
      runTask(() async {
        await _remote.saveBatch(drafts.map(_payload).toList());
        return unit;
      }, connection: _connection);

  Map<String, dynamic> _payload(OrderDraft draft) => {
    'channel': draft.channel == OrderChannel.dineIn
        ? 'dine_in'
        : draft.channel.name,
    'items': [
      for (final item in draft.quantities.entries)
        {'menu_item_id': item.key, 'quantity': item.value},
    ],
    'discount_amount': draft.discount,
    'notes': draft.notes,
  };
}
