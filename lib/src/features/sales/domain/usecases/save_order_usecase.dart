import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

class SaveOrderUsecase implements UseCase<Unit, OrderDraft> {
  SaveOrderUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(OrderDraft params) =>
      _repository.saveOrder(params);
}
