import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';

class SaveWastageUsecase implements UseCase<Unit, WastageDraft> {
  SaveWastageUsecase(this._repository);

  final WastageRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(WastageDraft params) =>
      _repository.save(params);
}
