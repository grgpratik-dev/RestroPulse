import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

/// Up to [limit] dishes sold in the range, best seller first.
class GetTopDishesUsecase
    implements
        UseCase<List<TopDish>, ({DateTime start, DateTime end, int limit})> {
  GetTopDishesUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, List<TopDish>>> call(
    ({DateTime start, DateTime end, int limit}) params,
  ) async {
    final result = await _repository.getTopDishes(
      start: params.start,
      end: params.end,
    );
    return result.map((dishes) => dishes.take(params.limit).toList());
  }
}
