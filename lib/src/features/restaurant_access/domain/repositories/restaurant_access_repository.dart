import 'package:fpdart/fpdart.dart';

import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';

abstract class RestaurantAccessRepository {
  Future<Either<Failure, RestaurantAccess>> getCurrentRestaurantAccess();

  /// The restaurant's local date, currency and timezone.
  Future<Either<Failure, RestaurantContext>> getRestaurantContext();
}
