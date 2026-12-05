import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';
import 'package:restropulse/src/features/costs/domain/usecases/costs_params.dart';

class GetWastageSummaryUsecase
    implements UseCase<WastageSummary, PeriodParams> {
  GetWastageSummaryUsecase(this._repository);

  final WastageRepository _repository;

  @override
  Future<Either<Failure, WastageSummary>> call(PeriodParams params) =>
      _repository.getSummary(
        start: params.start,
        end: params.end,
        previousStart: params.previousStart,
      );
}
