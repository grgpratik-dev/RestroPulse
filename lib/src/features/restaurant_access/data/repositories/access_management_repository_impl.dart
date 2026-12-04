import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/access_management_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/access_management_response_model.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/access_management.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/access_management_repository.dart';

final class AccessManagementRepositoryImpl
    implements AccessManagementRepository {
  AccessManagementRepositoryImpl(this._remoteDatasource, this._connection);

  final AccessManagementRemoteDatasource _remoteDatasource;

  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, JoinInvitation>> resolveCode(String code) {
    return runTask(() async {
      final rows = await _remoteDatasource.resolveCode(_normalize(code));
      if (rows.isEmpty) {
        throw const ValidationFailure(
          'This code is invalid or disabled. Ask the owner for an active code.',
        );
      }
      return JoinInvitationResponseModel.fromJson(rows.first).toEntity();
    }, connection: _connection);
  }

  @override
  Future<Either<Failure, MembersAccess>> getMembersAccess() {
    return runTask(() async {
      final json = await _remoteDatasource.getMembersAccess();
      return MembersAccessResponseModel.fromJson(json).toEntity();
    }, connection: _connection);
  }

  @override
  Future<Either<Failure, Unit>> requestJoin(String code) =>
      _run(() => _remoteDatasource.requestJoin(_normalize(code)));

  @override
  Future<Either<Failure, Unit>> generateCode() =>
      _run(_remoteDatasource.generateCode);

  @override
  Future<Either<Failure, Unit>> disableCode() =>
      _run(_remoteDatasource.disableCode);

  @override
  Future<Either<Failure, Unit>> approve(String id) =>
      _run(() => _remoteDatasource.approve(id));

  @override
  Future<Either<Failure, Unit>> decline(String id) =>
      _run(() => _remoteDatasource.decline(id));

  @override
  Future<Either<Failure, Unit>> removeViewer(String id) =>
      _run(() => _remoteDatasource.removeViewer(id));

  Future<Either<Failure, Unit>> _run(Future<void> Function() action) {
    return runTask(() async {
      await action();
      return unit;
    }, connection: _connection);
  }

  String _normalize(String code) => code.trim().toUpperCase();
}
