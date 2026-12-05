import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

typedef AccountParams = ({String? fullName, String? phone});

class SaveAccountProfileUsecase implements UseCase<Unit, AccountParams> {
  SaveAccountProfileUsecase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(AccountParams params) =>
      _repository.saveAccount(fullName: params.fullName, phone: params.phone);
}
