import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/core/services/timezone/timezone_service.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/create_restaurant_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/create_restaurant_repository.dart';

final class CreateRestaurantRepositoryImpl
    implements CreateRestaurantRepository {
  CreateRestaurantRepositoryImpl(
    this._remoteDatasource,
    this._connection,
    this._timezoneService,
  );

  final CreateRestaurantRemoteDatasource _remoteDatasource;

  final InternetConnectionService _connection;

  final TimezoneService _timezoneService;

  /// Device only: no connection check.
  @override
  Future<Either<Failure, TimezoneOptions>> getTimezoneOptions() {
    return runTask(() async {
      final device = await _timezoneService.deviceTimezone();
      final all = await _timezoneService.availableTimezones();
      return (
        device: device,
        all: all.contains(device) ? all : [device, ...all],
      );
    });
  }

  @override
  Future<Either<Failure, String>> create({
    required String name,
    required String countryCode,
    required String currencyCode,
    required String timezone,
    required String address,
    required String phone,
  }) {
    return runTask(
      () => _remoteDatasource.create(
        name: name,
        countryCode: countryCode,
        currencyCode: currencyCode,
        timezone: timezone,
        address: address,
        phone: phone,
      ),
      connection: _connection,
    );
  }

  @override
  Future<Either<Failure, Unit>> uploadLogo(
    String restaurantId,
    PhotoPair photo,
  ) {
    return runTask(() async {
      await _remoteDatasource.uploadLogo(restaurantId, photo);
      return unit;
    }, connection: _connection);
  }
}
