import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';

void main() {
  RestaurantContext named(String name) => RestaurantContext(
    restaurantId: 'r',
    restaurantName: name,
    localDate: DateTime(2026, 12, 4),
    currencyCode: 'NPR',
    timezone: 'Asia/Kathmandu',
  );

  test('initials come from the first two words', () {
    expect(named('Sim Caf').initials, 'SC');
    expect(named('  boys to serve ').initials, 'BT');
    expect(named('Momo').initials, 'MO');
    expect(named('X').initials, 'X');
    expect(named('').initials, '');
  });
}
