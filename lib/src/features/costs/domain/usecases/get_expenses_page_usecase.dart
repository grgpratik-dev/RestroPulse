import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';
import 'package:restropulse/src/features/costs/domain/usecases/costs_params.dart';

class GetExpensesPageUsecase implements UseCase<List<Expense>, PageParams> {
  GetExpensesPageUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, List<Expense>>> call(PageParams params) =>
      _repository.getPage(
        start: params.start,
        end: params.end,
        limit: params.limit,
        offset: params.offset,
      );
}
