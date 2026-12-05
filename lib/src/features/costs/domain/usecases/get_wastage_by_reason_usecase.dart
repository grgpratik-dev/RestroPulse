import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';
import 'package:restropulse/src/features/costs/domain/usecases/costs_params.dart';

class GetWastageByReasonUsecase
    implements UseCase<List<WastageReasonTotal>, RangeParams> {
  GetWastageByReasonUsecase(this._repository);

  final WastageRepository _repository;

  @override
  Future<Either<Failure, List<WastageReasonTotal>>> call(RangeParams params) =>
      _repository.getByReason(start: params.start, end: params.end);
}
