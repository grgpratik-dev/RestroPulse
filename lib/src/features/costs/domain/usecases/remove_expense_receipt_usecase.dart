import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

class RemoveExpenseReceiptUsecase
    implements UseCase<Unit, ({String expenseId, String path})> {
  RemoveExpenseReceiptUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(
    ({String expenseId, String path}) params,
  ) =>
      _repository.removeReceipt(expenseId: params.expenseId, path: params.path);
}
