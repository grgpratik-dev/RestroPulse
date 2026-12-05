import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/repositories/insights_repository.dart';

class GetInsightsDriversUsecase
    implements UseCase<InsightsDrivers, ({DateTime start, DateTime end})> {
  GetInsightsDriversUsecase(this._repository);

  final InsightsRepository _repository;

  @override
  Future<Either<Failure, InsightsDrivers>> call(
    ({DateTime start, DateTime end}) params,
  ) => _repository.getDrivers(start: params.start, end: params.end);
}
