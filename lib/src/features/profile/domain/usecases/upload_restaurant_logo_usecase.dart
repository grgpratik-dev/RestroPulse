import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

typedef LogoUploadParams = ({String restaurantId, PhotoPair photo});

class UploadRestaurantLogoUsecase implements UseCase<Unit, LogoUploadParams> {
  UploadRestaurantLogoUsecase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(LogoUploadParams params) =>
      _repository.uploadRestaurantLogo(
        restaurantId: params.restaurantId,
        photo: params.photo,
      );
}
