import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

typedef MenuSummaryParams = ({DateTime start, DateTime end});

class GetMenuSummaryUsecase
    implements UseCase<MenuPerformanceSummary, MenuSummaryParams> {
  GetMenuSummaryUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, MenuPerformanceSummary>> call(
    MenuSummaryParams params,
  ) => _repository.getSummary(start: params.start, end: params.end);
}
