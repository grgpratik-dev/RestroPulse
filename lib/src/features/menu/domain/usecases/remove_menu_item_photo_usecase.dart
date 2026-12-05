import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

/// Takes the dish id.
class RemoveMenuItemPhotoUsecase implements UseCase<Unit, String> {
  RemoveMenuItemPhotoUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String itemId) =>
      _repository.removeItemPhoto(itemId);
}
