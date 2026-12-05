import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

class SaveExpenseUsecase implements UseCase<String, ExpenseDraft> {
  SaveExpenseUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, String>> call(ExpenseDraft params) =>
      _repository.save(params);
}
