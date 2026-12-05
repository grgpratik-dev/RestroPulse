import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

class SaveMenuItemUsecase implements UseCase<String, MenuItemDraft> {
  SaveMenuItemUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, String>> call(MenuItemDraft params) =>
      _repository.saveItem(params);
}
