import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

class GetRestaurantDetailsUsecase
    implements UseCase<RestaurantDetails, NoParams> {
  GetRestaurantDetailsUsecase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, RestaurantDetails>> call(NoParams params) =>
      _repository.getRestaurant();
}
