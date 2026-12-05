import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';
import 'package:restropulse/src/features/insights/domain/repositories/insights_repository.dart';

/// The Pulse for the restaurant date [today]. The Pulse compares the
/// last 7 days (today included) with the 7 before, and those with the 7
/// before that; the database needs all three equal in length.
class GetPulseSnapshotUsecase implements UseCase<PulseSnapshot, DateTime> {
  GetPulseSnapshotUsecase(this._repository);

  static const pulseDays = 7;

  final InsightsRepository _repository;

  @override
  Future<Either<Failure, PulseSnapshot>> call(DateTime today) {
    DateTime day(int offset) =>
        DateTime(today.year, today.month, today.day + offset);
    return _repository.getPulse(
      todayStart: day(0),
      todayEnd: day(1),
      yesterdayStart: day(-1),
      pulseStart: day(1 - pulseDays),
      previousPulseStart: day(1 - pulseDays * 2),
      previousPreviousPulseStart: day(1 - pulseDays * 3),
    );
  }
}
