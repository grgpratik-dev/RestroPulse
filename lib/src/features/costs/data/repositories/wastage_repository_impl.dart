import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/costs/data/datasources/wastage_remote_datasource.dart';
import 'package:restropulse/src/features/costs/data/models/costs_dates.dart';
import 'package:restropulse/src/features/costs/data/models/wastage_request_model.dart';
import 'package:restropulse/src/features/costs/data/models/wastage_response_models.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';

final class WastageRepositoryImpl implements WastageRepository {
  WastageRepositoryImpl(this._remoteDatasource, this._connection);

  final WastageRemoteDatasource _remoteDatasource;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, WastageSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) => runTask(() async {
    final row = await _remoteDatasource.getSummary(
      start: dbDate(start),
      end: dbDate(end),
      previousStart: dbDate(previousStart),
    );
    return WastageSummaryResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, List<WastageReasonTotal>>> getByReason({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getByReason(
      start: dbDate(start),
      end: dbDate(end),
    );
    return [
      for (final row in rows)
        WastageReasonTotalResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, List<WastageEntry>>> getPage({
    required DateTime start,
    required DateTime end,
    required int limit,
    required int offset,
  }) => runTask(() async {
    final rows = await _remoteDatasource.getPage(
      start: dbDate(start),
      end: dbDate(end),
      limit: limit,
      offset: offset,
    );
    return [
      for (final row in rows)
        WastageEntryResponseModel.fromJson(row).toEntity(),
    ];
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> save(WastageDraft draft) => runTask(() async {
    await _remoteDatasource.save(
      id: draft.id,
      values: WastageRequestModel.fromDraft(draft).toJson(),
    );
    return unit;
  }, connection: _connection);

  @override
  Future<Either<Failure, Unit>> delete(String id) => runTask(() async {
    await _remoteDatasource.delete(id);
    return unit;
  }, connection: _connection);
}
