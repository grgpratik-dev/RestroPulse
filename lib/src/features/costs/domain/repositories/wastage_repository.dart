import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';

/// All dates are restaurant-local calendar dates; `end` is exclusive.
abstract interface class WastageRepository {
  Future<Either<Failure, WastageSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  });

  Future<Either<Failure, List<WastageReasonTotal>>> getByReason({
    required DateTime start,
    required DateTime end,
  });

  /// Newest first.
  Future<Either<Failure, List<WastageEntry>>> getPage({
    required DateTime start,
    required DateTime end,
    required int limit,
    required int offset,
  });

  Future<Either<Failure, Unit>> save(WastageDraft draft);

  Future<Either<Failure, Unit>> delete(String id);
}
