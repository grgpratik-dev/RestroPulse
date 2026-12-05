import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

/// Takes the order id.
class DeleteOrderUsecase implements UseCase<Unit, String> {
  DeleteOrderUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String id) => _repository.deleteOrder(id);
}
