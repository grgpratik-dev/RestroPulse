import 'package:fpdart/fpdart.dart';

import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';

abstract class RestaurantAccessRepository {
  Future<Either<Failure, RestaurantAccess>> getCurrentRestaurantAccess();
}
