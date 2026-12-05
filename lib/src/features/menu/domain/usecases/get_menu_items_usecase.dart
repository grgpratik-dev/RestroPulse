import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

typedef MenuRangeParams = ({DateTime start, DateTime end});

class GetMenuItemsUsecase implements UseCase<List<MenuItem>, MenuRangeParams> {
  GetMenuItemsUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, List<MenuItem>>> call(MenuRangeParams params) =>
      _repository.getItems(start: params.start, end: params.end);
}
