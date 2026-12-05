import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_cubit.dart';

import 'restaurant_context_fakes.dart';

/// In-memory [ProfileRepository]; saves change the stored values.
final class FakeProfileRepository implements ProfileRepository {
  RestaurantDetails restaurant = const RestaurantDetails(
    id: 'restaurant-1',
    name: 'Sim Caf',
    phone: '+977 9800000000',
    address: 'Lakeside, Pokhara',
  );
  AccountProfile account = const AccountProfile(
    email: 'owner@example.com',
    fullName: 'Asha Rai',
  );
  final reports = <({SupportArea area, String subject, String description})>[];

  /// Set to make deleting the account fail.
  Failure? deleteFailure;
  var deleteCalls = 0;

  @override
  Future<Either<Failure, Unit>> deleteAccount() async {
    deleteCalls++;
    final failure = deleteFailure;
    return failure == null ? right(unit) : left(failure);
  }

  @override
  Future<Either<Failure, RestaurantDetails>> getRestaurant() async =>
      right(restaurant);

  @override
  Future<Either<Failure, Unit>> saveRestaurant({
    required String id,
    required String name,
    String? phone,
    String? address,
  }) async {
    restaurant = RestaurantDetails(
      id: id,
      name: name,
      phone: phone,
      address: address,
    );
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> uploadRestaurantLogo({
    required String restaurantId,
    required PhotoPair photo,
  }) async => right(unit);

  @override
  Future<Either<Failure, AccountProfile>> getAccount() async => right(account);

  @override
  Future<Either<Failure, Unit>> saveAccount({
    String? fullName,
    String? phone,
  }) async {
    account = AccountProfile(
      email: account.email,
      fullName: fullName,
      phone: phone,
    );
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> uploadAvatar(PhotoPair photo) async =>
      right(unit);

  @override
  Future<Either<Failure, Unit>> sendProblemReport({
    required SupportArea area,
    required String subject,
    required String description,
  }) async {
    reports.add((area: area, subject: subject, description: description));
    return right(unit);
  }
}

/// Provides what ProfileScreen reads: the restaurant context and a loaded
/// [ProfileCubit].
Widget withProfile(
  RestaurantContextCubit restaurant,
  FakeProfileRepository repository,
  Widget child,
) => withRestaurantContext(
  restaurant,
  BlocProvider(
    create: (_) => ProfileCubit(
      GetRestaurantDetailsUsecase(repository),
      GetAccountProfileUsecase(repository),
    )..load(),
    child: child,
  ),
);
