import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';

/// All dates are restaurant-local calendar dates; `end` is exclusive.
abstract interface class InsightsRepository {
  Future<Either<Failure, InsightsOverview>> getOverview({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  });

  /// Pulse windows must be equal in length (the database checks).
  Future<Either<Failure, PulseSnapshot>> getPulse({
    required DateTime todayStart,
    required DateTime todayEnd,
    required DateTime yesterdayStart,
    required DateTime pulseStart,
    required DateTime previousPulseStart,
    required DateTime previousPreviousPulseStart,
  });

  Future<Either<Failure, InsightsDrivers>> getDrivers({
    required DateTime start,
    required DateTime end,
  });
}
