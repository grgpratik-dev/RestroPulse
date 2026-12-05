import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';

abstract interface class ProfileRepository {
  Future<Either<Failure, RestaurantDetails>> getRestaurant();

  /// Owners only (RLS).
  Future<Either<Failure, Unit>> saveRestaurant({
    required String id,
    required String name,
    String? phone,
    String? address,
  });

  Future<Either<Failure, Unit>> uploadRestaurantLogo({
    required String restaurantId,
    required PhotoPair photo,
  });

  Future<Either<Failure, AccountProfile>> getAccount();

  Future<Either<Failure, Unit>> saveAccount({String? fullName, String? phone});

  /// Sends a "Report a problem" to the RestroPulse team.
  Future<Either<Failure, Unit>> sendProblemReport({
    required SupportArea area,
    required String subject,
    required String description,
  });

  Future<Either<Failure, Unit>> uploadAvatar(PhotoPair photo);

  /// Permanently deletes the account and, for an owner, the restaurant.
  Future<Either<Failure, Unit>> deleteAccount();
}
