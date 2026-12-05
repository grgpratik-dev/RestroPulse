import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/insights/data/datasources/insights_remote_datasource.dart';
import 'package:restropulse/src/features/insights/data/models/insights_response_models.dart';
import 'package:restropulse/src/features/insights/data/models/pulse_response_models.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';
import 'package:restropulse/src/features/insights/domain/repositories/insights_repository.dart';

final class InsightsRepositoryImpl implements InsightsRepository {
  InsightsRepositoryImpl(this._remoteDatasource, this._connection);

  final InsightsRemoteDatasource _remoteDatasource;
  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, InsightsOverview>> getOverview({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) => runTask(() async {
    final row = await _remoteDatasource.getOverview(
      start: _date(start),
      end: _date(end),
      previousStart: _date(previousStart),
    );
    return InsightsOverviewResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, InsightsDrivers>> getDrivers({
    required DateTime start,
    required DateTime end,
  }) => runTask(() async {
    final row = await _remoteDatasource.getDrivers(
      start: _date(start),
      end: _date(end),
    );
    return row == null
        ? const InsightsDrivers()
        : InsightsDriversResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  @override
  Future<Either<Failure, PulseSnapshot>> getPulse({
    required DateTime todayStart,
    required DateTime todayEnd,
    required DateTime yesterdayStart,
    required DateTime pulseStart,
    required DateTime previousPulseStart,
    required DateTime previousPreviousPulseStart,
  }) => runTask(() async {
    final row = await _remoteDatasource.getPulse({
      'p_today_start_date': _date(todayStart),
      'p_today_end_date': _date(todayEnd),
      'p_yesterday_start_date': _date(yesterdayStart),
      'p_pulse_start_date': _date(pulseStart),
      'p_previous_pulse_start_date': _date(previousPulseStart),
      'p_previous_previous_pulse_start_date': _date(previousPreviousPulseStart),
    });
    return PulseSnapshotResponseModel.fromJson(row).toEntity();
  }, connection: _connection);

  String _date(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';
}
