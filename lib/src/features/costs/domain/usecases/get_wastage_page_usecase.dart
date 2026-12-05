import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';
import 'package:restropulse/src/features/costs/domain/usecases/costs_params.dart';

class GetWastagePageUsecase implements UseCase<List<WastageEntry>, PageParams> {
  GetWastagePageUsecase(this._repository);

  final WastageRepository _repository;

  @override
  Future<Either<Failure, List<WastageEntry>>> call(PageParams params) =>
      _repository.getPage(
        start: params.start,
        end: params.end,
        limit: params.limit,
        offset: params.offset,
      );
}
