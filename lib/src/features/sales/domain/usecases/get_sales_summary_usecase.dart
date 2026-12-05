import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

typedef SalesSummaryParams = ({
  DateTime start,
  DateTime end,
  DateTime previousStart,
});

class GetSalesSummaryUsecase
    implements UseCase<SalesSummary, SalesSummaryParams> {
  GetSalesSummaryUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, SalesSummary>> call(SalesSummaryParams params) =>
      _repository.getSummary(
        start: params.start,
        end: params.end,
        previousStart: params.previousStart,
      );
}
