import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

typedef SalesTrendParams = ({
  DateTime start,
  DateTime end,
  SalesTrendGrouping grouping,
});

class GetSalesTrendUsecase
    implements UseCase<List<SalesTrendPoint>, SalesTrendParams> {
  GetSalesTrendUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, List<SalesTrendPoint>>> call(
    SalesTrendParams params,
  ) => _repository.getTrend(
    start: params.start,
    end: params.end,
    grouping: params.grouping,
  );
}
