import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

/// A short-lived link for a receipt's storage path.
class GetReceiptUrlUsecase implements UseCase<String, String> {
  GetReceiptUrlUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, String>> call(String path) =>
      _repository.receiptUrl(path);
}
