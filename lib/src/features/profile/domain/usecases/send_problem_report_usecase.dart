import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';

typedef ProblemReportParams = ({
  SupportArea area,
  String subject,
  String description,
});

class SendProblemReportUsecase implements UseCase<Unit, ProblemReportParams> {
  SendProblemReportUsecase(this._repository);

  final ProfileRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(ProblemReportParams params) =>
      _repository.sendProblemReport(
        area: params.area,
        subject: params.subject,
        description: params.description,
      );
}
