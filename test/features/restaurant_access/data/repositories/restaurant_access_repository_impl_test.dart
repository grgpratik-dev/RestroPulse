import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/restaurant_access_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/repositories/restaurant_access_repository_impl.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final online = InternetConnectionService(probe: () async => true);

  group('RestaurantAccessRepositoryImpl', () {
    test('a membership row becomes hasRestaurant access', () async {
      final repository = RestaurantAccessRepositoryImpl(
        _FakeDatasource(
          rows: (
            membership: {'restaurant_id': 'restaurant-1', 'role': 'owner'},
            pendingRequest: null,
          ),
        ),
        online,
      );

      final access = (await repository.getCurrentRestaurantAccess()).getOrElse(
        (failure) => fail('Expected access, received $failure'),
      );

      expect(access, isA<HasRestaurantAccess>());
      expect(access.restaurantId, 'restaurant-1');
      expect(access.isOwner, isTrue);
    });

    test('a pending request row becomes pendingJoinRequest access', () async {
      final repository = RestaurantAccessRepositoryImpl(
        _FakeDatasource(
          rows: (
            membership: null,
            pendingRequest: {
              'id': 'req-1',
              'restaurant_id': 'restaurant-2',
              'requester_profile_id': 'profile-1',
              'status': 'pending',
            },
          ),
        ),
        online,
      );

      final access = (await repository.getCurrentRestaurantAccess()).getOrElse(
        (failure) => fail('Expected access, received $failure'),
      );

      expect(access, isA<PendingJoinRequestAccess>());
      expect((access as PendingJoinRequestAccess).requestId, 'req-1');
      expect(access.restaurantId, 'restaurant-2');
    });

    test('no rows means no restaurant', () async {
      final repository = RestaurantAccessRepositoryImpl(
        _FakeDatasource(rows: (membership: null, pendingRequest: null)),
        online,
      );

      final access = (await repository.getCurrentRestaurantAccess()).getOrElse(
        (failure) => fail('Expected access, received $failure'),
      );

      expect(access, isA<NoRestaurantAccess>());
    });

    test('a database error is mapped without its raw message', () async {
      final repository = RestaurantAccessRepositoryImpl(
        _FakeDatasource(
          exception: const PostgrestException(
            message: 'sensitive database detail',
            code: '42501',
          ),
        ),
        online,
      );

      final failure = (await repository.getCurrentRestaurantAccess()).fold(
        (failure) => failure,
        (_) => fail('Expected a failure'),
      );

      expect(failure, isA<AuthFailure>());
      expect(failure.message, isNot(contains('sensitive')));
    });

    test(
      'offline answers NetworkFailure without calling the backend',
      () async {
        final datasource = _FakeDatasource(
          rows: (membership: null, pendingRequest: null),
        );
        final repository = RestaurantAccessRepositoryImpl(
          datasource,
          InternetConnectionService(probe: () async => false),
        );

        final result = await repository.getCurrentRestaurantAccess();

        expect(result.getLeft().toNullable(), isA<NetworkFailure>());
        expect(datasource.calls, 0);
      },
    );
  });
}

final class _FakeDatasource implements RestaurantAccessRemoteDatasource {
  @override
  Future<Map<String, dynamic>> getRestaurantContext() =>
      throw UnimplementedError();

  _FakeDatasource({this.rows, this.exception});

  final RestaurantAccessRows? rows;
  final Object? exception;
  int calls = 0;

  @override
  Future<RestaurantAccessRows> getCurrentRestaurantAccess() async {
    calls++;
    final exception = this.exception;
    if (exception != null) throw exception;
    return rows!;
  }
}
