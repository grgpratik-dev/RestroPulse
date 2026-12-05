import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';

/// The device's timezone and every timezone the Owner can pick instead.
typedef TimezoneOptions = ({String device, List<String> all});

abstract class CreateRestaurantRepository {
  Future<Either<Failure, TimezoneOptions>> getTimezoneOptions();

  Future<Either<Failure, String>> create({
    required String name,
    required String countryCode,
    required String currencyCode,
    required String timezone,
    required String address,
    required String phone,
  });

  Future<Either<Failure, Unit>> uploadLogo(
    String restaurantId,
    PhotoPair photo,
  );
}
