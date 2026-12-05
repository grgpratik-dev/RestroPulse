import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/restaurant_access_repository.dart';

class GetRestaurantContextUsecase
    implements UseCase<RestaurantContext, NoParams> {
  GetRestaurantContextUsecase(this._repository);

  final RestaurantAccessRepository _repository;

  @override
  Future<Either<Failure, RestaurantContext>> call(NoParams params) =>
      _repository.getRestaurantContext();
}
