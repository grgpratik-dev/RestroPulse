import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/repositories/insights_repository.dart';

typedef InsightsPeriodParams = ({
  DateTime start,
  DateTime end,
  DateTime previousStart,
});

class GetInsightsOverviewUsecase
    implements UseCase<InsightsOverview, InsightsPeriodParams> {
  GetInsightsOverviewUsecase(this._repository);

  final InsightsRepository _repository;

  @override
  Future<Either<Failure, InsightsOverview>> call(InsightsPeriodParams params) =>
      _repository.getOverview(
        start: params.start,
        end: params.end,
        previousStart: params.previousStart,
      );
}
