import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';

class DeleteWastageUsecase implements UseCase<Unit, String> {
  DeleteWastageUsecase(this._repository);

  final WastageRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String params) =>
      _repository.delete(params);
}
