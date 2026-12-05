import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

typedef MenuItemPerformanceParams = ({
  String itemId,
  DateTime start,
  DateTime end,
  DateTime previousStart,
});

class GetMenuItemPerformanceUsecase
    implements UseCase<MenuItemPerformance, MenuItemPerformanceParams> {
  GetMenuItemPerformanceUsecase(this._repository);

  final MenuRepository _repository;

  @override
  Future<Either<Failure, MenuItemPerformance>> call(
    MenuItemPerformanceParams params,
  ) => _repository.getItemPerformance(
    itemId: params.itemId,
    start: params.start,
    end: params.end,
    previousStart: params.previousStart,
  );
}
