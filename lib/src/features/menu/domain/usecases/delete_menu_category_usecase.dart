import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

class DeleteMenuCategoryUsecase implements UseCase<Unit, String> {
  DeleteMenuCategoryUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String params) =>
      _repository.deleteCategory(params);
}
