import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

typedef RestaurantDetailsParams = ({
  String id,
  String name,
  String? phone,
  String? address,
});

class SaveRestaurantDetailsUsecase
    implements UseCase<Unit, RestaurantDetailsParams> {
  SaveRestaurantDetailsUsecase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(RestaurantDetailsParams params) =>
      _repository.saveRestaurant(
        id: params.id,
        name: params.name,
        phone: params.phone,
        address: params.address,
      );
}
