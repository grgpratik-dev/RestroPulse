import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/restaurant_join_request_response_model.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/restaurant_membership_response_model.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';

void main() {
  group('RestaurantAccess Models and Entities', () {
    test(
      'RestaurantMembershipResponseModel parses from JSON and maps to entity',
      () {
        final json = {'restaurant_id': 'rest-123', 'role': 'owner'};
        final model = RestaurantMembershipResponseModel.fromJson(json);

        expect(model.restaurantId, 'rest-123');
        expect(model.role, RestaurantRole.owner);

        final entity = model.toEntity();
        expect(entity.restaurantId, 'rest-123');
        expect(entity.role, RestaurantRole.owner);
      },
    );

    test(
      'RestaurantJoinRequestResponseModel parses from JSON and maps to entity',
      () {
        final json = {
          'id': 'req-456',
          'restaurant_id': 'rest-123',
          'requester_profile_id': 'profile-789',
          'status': 'pending',
          'created_at': '2026-09-01T12:00:00.000Z',
        };
        final model = RestaurantJoinRequestResponseModel.fromJson(json);

        expect(model.id, 'req-456');
        expect(model.restaurantId, 'rest-123');
        expect(model.requesterProfileId, 'profile-789');
        expect(model.status, 'pending');
        expect(model.createdAt, DateTime.parse('2026-09-01T12:00:00.000Z'));

        final entity = model.toEntity();
        expect(entity.id, 'req-456');
        expect(entity.restaurantId, 'rest-123');
        expect(entity.requesterProfileId, 'profile-789');
        expect(entity.status, 'pending');
        expect(entity.createdAt, DateTime.parse('2026-09-01T12:00:00.000Z'));
      },
    );
  });
}
