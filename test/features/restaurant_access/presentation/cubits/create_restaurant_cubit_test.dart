import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/cubits/create_restaurant/create_restaurant_cubit.dart';

import '../../../../support/fake_create_restaurant_repositories.dart';

void main() {
  late FakeCreateRestaurantRepository repository;

  setUp(() => repository = FakeCreateRestaurantRepository());

  test('suggests the country currency and the device timezone', () async {
    final cubit = CreateRestaurantCubit(repository, FakeCountryRepository());

    await cubit.loadOptions(nepal);

    expect(cubit.state.currencyCode, 'NPR');
    expect(cubit.state.timezone, 'Asia/Kathmandu');
    // The chosen country's currency first, then the rest alphabetically.
    expect(cubit.state.currencies, ['NPR', 'EUR', 'USD']);
    expect(cubit.state.timezones, contains('Europe/London'));
    await cubit.close();
  });

  test('creates with the currency and timezone the Owner picked', () async {
    final cubit = CreateRestaurantCubit(repository, FakeCountryRepository());
    await cubit.loadOptions(nepal);

    cubit
      ..selectCurrency('USD')
      ..selectTimezone('America/New_York');
    await cubit.submit(
      country: nepal,
      name: 'Boys to Serve',
      address: 'Pokhara',
      phone: '',
    );

    expect(cubit.state.success, isTrue);
    expect(repository.created?.currency, 'USD');
    expect(repository.created?.timezone, 'America/New_York');
    await cubit.close();
  });

  test('asks for a timezone when the device one cannot be read', () async {
    final cubit = CreateRestaurantCubit(
      FakeCreateRestaurantRepository(timezoneFails: true),
      FakeCountryRepository(),
    );
    await cubit.loadOptions(nepal);
    expect(cubit.state.timezone, isNull);

    await cubit.submit(
      country: nepal,
      name: 'Boys to Serve',
      address: 'Pokhara',
      phone: '',
    );

    expect(cubit.state.success, isFalse);
    expect(cubit.state.message, 'Choose a timezone for your restaurant.');
    await cubit.close();
  });

  test('currency and timezone are locked once the restaurant exists', () async {
    final cubit = CreateRestaurantCubit(repository, FakeCountryRepository());
    await cubit.loadOptions(nepal);
    await cubit.submit(
      country: nepal,
      name: 'Boys to Serve',
      address: 'Pokhara',
      phone: '',
    );

    cubit
      ..selectCurrency('USD')
      ..selectTimezone('Europe/London');

    expect(cubit.state.currencyCode, 'NPR');
    expect(cubit.state.timezone, 'Asia/Kathmandu');
    await cubit.close();
  });
}
