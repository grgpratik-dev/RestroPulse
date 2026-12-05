import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

typedef MenuPhotoUploadParams = ({String itemId, PhotoPair photo});

class UploadMenuItemPhotoUsecase
    implements UseCase<Unit, MenuPhotoUploadParams> {
  UploadMenuItemPhotoUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(MenuPhotoUploadParams params) =>
      _repository.uploadItemPhoto(itemId: params.itemId, photo: params.photo);
}
