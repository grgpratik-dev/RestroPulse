import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

class GetSellableItemsUsecase
    implements UseCase<List<MenuItemSnapshot>, NoParams> {
  GetSellableItemsUsecase(this._repository);

  final SalesRepository _repository;

  @override
  Future<Either<Failure, List<MenuItemSnapshot>>> call(NoParams params) =>
      _repository.getSellableItems();
}
