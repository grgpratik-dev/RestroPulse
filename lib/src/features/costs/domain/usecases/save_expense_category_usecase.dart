import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

typedef ExpenseCategoryParams = ({String? id, String name, ExpenseType type});

class SaveExpenseCategoryUsecase
    implements UseCase<String, ExpenseCategoryParams> {
  SaveExpenseCategoryUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, String>> call(ExpenseCategoryParams params) =>
      _repository.saveCategory(
        id: params.id,
        name: params.name,
        type: params.type,
      );
}
