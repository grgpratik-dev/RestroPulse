import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

typedef OrdersPageParams = ({
  DateTime start,
  DateTime end,
  OrderChannel? channel,
  int limit,
  int offset,
});

class GetOrdersPageUsecase
    implements UseCase<List<SalesOrder>, OrdersPageParams> {
  GetOrdersPageUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, List<SalesOrder>>> call(OrdersPageParams params) =>
      _repository.getOrdersPage(
        start: params.start,
        end: params.end,
        channel: params.channel,
        limit: params.limit,
        offset: params.offset,
      );
}
