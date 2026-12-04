import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import 'package:restropulse/src/core/error/failure.dart';

abstract class UseCase<Result, Params> {
  Future<Either<Failure, Result>> call(Params params);
}

/// usecase when there is no Params
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
