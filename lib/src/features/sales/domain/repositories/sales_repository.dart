import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

typedef OrderDraft = ({
  OrderChannel channel,
  Map<String, int> quantities,
  num discount,
  String? notes,
});

abstract interface class SalesRepository {
  Future<Either<Failure, List<MenuItemSnapshot>>> getSellableItems();
  Future<Either<Failure, List<SalesOrder>>> getOrders(
    DateTime start,
    DateTime end,
  );
  Future<Either<Failure, Unit>> saveOrder(OrderDraft draft);
  Future<Either<Failure, Unit>> saveBatch(List<OrderDraft> drafts);
}
