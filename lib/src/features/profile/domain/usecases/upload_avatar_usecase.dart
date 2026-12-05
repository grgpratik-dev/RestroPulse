import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

class UploadAvatarUsecase implements UseCase<Unit, PhotoPair> {
  UploadAvatarUsecase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(PhotoPair photo) =>
      _repository.uploadAvatar(photo);
}
