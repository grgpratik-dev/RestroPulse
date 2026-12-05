import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

typedef MenuCategoryParams = ({String? id, String name});

class SaveMenuCategoryUsecase implements UseCase<String, MenuCategoryParams> {
  SaveMenuCategoryUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, String>> call(MenuCategoryParams params) =>
      _repository.saveCategory(id: params.id, name: params.name);
}
