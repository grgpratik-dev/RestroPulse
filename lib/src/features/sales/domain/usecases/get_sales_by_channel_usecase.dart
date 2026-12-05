import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

typedef SalesRangeParams = ({DateTime start, DateTime end});

class GetSalesByChannelUsecase
    implements UseCase<List<ChannelSales>, SalesRangeParams> {
  GetSalesByChannelUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, List<ChannelSales>>> call(SalesRangeParams params) =>
      _repository.getSalesByChannel(start: params.start, end: params.end);
}
