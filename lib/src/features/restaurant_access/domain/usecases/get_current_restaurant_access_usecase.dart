import 'package:fpdart/fpdart.dart';

import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/restaurant_access_repository.dart';

final class GetCurrentRestaurantAccessUsecase
    extends UseCase<RestaurantAccess, NoParams> {
  GetCurrentRestaurantAccessUsecase(this._repository);

  final RestaurantAccessRepository _repository;

  @override
  Future<Either<Failure, RestaurantAccess>> call(NoParams params) {
    return _repository.getCurrentRestaurantAccess();
  }
}
