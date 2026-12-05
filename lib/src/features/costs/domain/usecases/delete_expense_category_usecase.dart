import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

class DeleteExpenseCategoryUsecase implements UseCase<Unit, String> {
  DeleteExpenseCategoryUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String params) =>
      _repository.deleteCategory(params);
}
