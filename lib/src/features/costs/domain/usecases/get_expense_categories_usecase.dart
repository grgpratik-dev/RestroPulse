import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

class GetExpenseCategoriesUsecase
    implements UseCase<List<ExpenseCategory>, NoParams> {
  GetExpenseCategoriesUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, List<ExpenseCategory>>> call(NoParams params) =>
      _repository.getCategories();
}
