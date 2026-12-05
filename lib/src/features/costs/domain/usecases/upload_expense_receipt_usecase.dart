import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';

typedef ReceiptUploadParams = ({
  String expenseId,
  Uint8List bytes,
  String contentType,
});

class UploadExpenseReceiptUsecase
    implements UseCase<Unit, ReceiptUploadParams> {
  UploadExpenseReceiptUsecase(this._repository);

  final ExpensesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(ReceiptUploadParams params) =>
      _repository.uploadReceipt(
        expenseId: params.expenseId,
        bytes: params.bytes,
        contentType: params.contentType,
      );
}
