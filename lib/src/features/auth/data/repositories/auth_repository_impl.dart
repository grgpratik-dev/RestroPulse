import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:restropulse/src/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDatasource, this._connection);

  final AuthRemoteDatasource _remoteDatasource;

  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, void>> requestOtp(String email) {
    return runTask(
      () => _remoteDatasource.requestOtp(email),
      connection: _connection,
    );
  }

  @override
  Future<Either<Failure, void>> verifyOtp(String email, String token) {
    return runTask(
      () => _remoteDatasource.verifyOtp(email, token),
      connection: _connection,
    );
  }

  @override
  Future<Either<Failure, void>> signInWithGoogle() {
    return runTask(_remoteDatasource.signInWithGoogle, connection: _connection);
  }

  /// No connection check: signing out must clear the local session even when
  /// the device is offline.
  @override
  Future<Either<Failure, void>> signOut() {
    return runTask(_remoteDatasource.signOut);
  }
}
