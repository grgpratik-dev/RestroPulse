import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

class GetMenuCategoriesUsecase
    implements UseCase<List<MenuCategory>, NoParams> {
  GetMenuCategoriesUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, List<MenuCategory>>> call(NoParams params) =>
      _repository.getCategories();
}
