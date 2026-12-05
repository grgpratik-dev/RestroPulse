import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

typedef OrderDraft = ({
  OrderChannel channel,
  Map<String, int> quantities,
  num discount,
  String? notes,
});

/// All dates are restaurant-local calendar dates; `end` is exclusive.
abstract interface class SalesRepository {
  Future<Either<Failure, List<MenuItemSnapshot>>> getSellableItems();

  Future<Either<Failure, SalesSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  });

  Future<Either<Failure, List<ChannelSales>>> getSalesByChannel({
    required DateTime start,
    required DateTime end,
  });

  Future<Either<Failure, List<SalesTrendPoint>>> getTrend({
    required DateTime start,
    required DateTime end,
    required SalesTrendGrouping grouping,
  });

  /// Newest first.
  Future<Either<Failure, List<SalesOrder>>> getOrdersPage({
    required DateTime start,
    required DateTime end,
    OrderChannel? channel,
    required int limit,
    required int offset,
  });

  /// Dishes sold in the range, best seller first.
  Future<Either<Failure, List<TopDish>>> getTopDishes({
    required DateTime start,
    required DateTime end,
  });

  Future<Either<Failure, Unit>> saveOrder(OrderDraft draft);

  Future<Either<Failure, Unit>> saveBatch(List<OrderDraft> drafts);

  /// Rewrites a saved order. Dishes already on it keep their sold price.
  Future<Either<Failure, Unit>> updateOrder(String id, OrderDraft draft);

  Future<Either<Failure, Unit>> deleteOrder(String id);
}
