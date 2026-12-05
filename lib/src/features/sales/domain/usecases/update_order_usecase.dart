import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

typedef OrderUpdateParams = ({String id, OrderDraft draft});

class UpdateOrderUsecase implements UseCase<Unit, OrderUpdateParams> {
  UpdateOrderUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(OrderUpdateParams params) =>
      _repository.updateOrder(params.id, params.draft);
}
