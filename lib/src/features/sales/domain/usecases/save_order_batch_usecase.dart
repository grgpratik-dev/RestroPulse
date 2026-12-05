import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

class SaveOrderBatchUsecase implements UseCase<Unit, List<OrderDraft>> {
  SaveOrderBatchUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(List<OrderDraft> params) =>
      _repository.saveBatch(params);
}
