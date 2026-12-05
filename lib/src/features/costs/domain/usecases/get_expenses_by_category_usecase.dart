import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';
import 'package:restropulse/src/features/costs/domain/usecases/costs_params.dart';

class GetExpensesByCategoryUsecase
    implements UseCase<List<ExpenseCategoryTotal>, RangeParams> {
  GetExpensesByCategoryUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, List<ExpenseCategoryTotal>>> call(
    RangeParams params,
  ) => _repository.getByCategory(start: params.start, end: params.end);
}
