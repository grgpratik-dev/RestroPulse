import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/restaurant_access_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/restaurant_context_response_model.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/restaurant_join_request_response_model.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/restaurant_membership_response_model.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/restaurant_access_repository.dart';

final class RestaurantAccessRepositoryImpl
    implements RestaurantAccessRepository {
  RestaurantAccessRepositoryImpl(this._remoteDatasource, this._connection);

  final RestaurantAccessRemoteDatasource _remoteDatasource;

  final InternetConnectionService _connection;

  @override
  Future<Either<Failure, RestaurantAccess>> getCurrentRestaurantAccess() {
    return runTask(() async {
      final rows = await _remoteDatasource.getCurrentRestaurantAccess();
      final membership = rows.membership;
      if (membership != null) {
        return RestaurantAccess.hasRestaurant(
          membership: RestaurantMembershipResponseModel.fromJson(
            membership,
          ).toEntity(),
        );
      }
      final request = rows.pendingRequest;
      if (request != null) {
        return RestaurantAccess.pendingJoinRequest(
          request: RestaurantJoinRequestResponseModel.fromJson(
            request,
          ).toEntity(),
        );
      }
      return const RestaurantAccess.noRestaurant();
    }, connection: _connection);
  }

  @override
  Future<Either<Failure, RestaurantContext>> getRestaurantContext() {
    return runTask(() async {
      final row = await _remoteDatasource.getRestaurantContext();
      return RestaurantContextResponseModel.fromJson(row).toEntity();
    }, connection: _connection);
  }
}
