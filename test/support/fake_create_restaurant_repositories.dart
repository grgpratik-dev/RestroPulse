import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/country_repository.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/create_restaurant_repository.dart';

const nepal = Country(
  code: 'NP',
  name: 'Nepal',
  flag: '🇳🇵',
  currencyCodes: ['NPR'],
  defaultCurrencyCode: 'NPR',
);

const usa = Country(
  code: 'US',
  name: 'United States',
  flag: '🇺🇸',
  currencyCodes: ['USD'],
  defaultCurrencyCode: 'USD',
);

const euroland = Country(
  code: 'DE',
  name: 'Germany',
  flag: '🇩🇪',
  currencyCodes: ['EUR'],
  defaultCurrencyCode: 'EUR',
);

final class FakeCountryRepository implements CountryRepository {
  @override
  Future<Either<Failure, List<Country>>> getCountries() async =>
      const Right([euroland, nepal, usa]);
}

final class FakeCreateRestaurantRepository
    implements CreateRestaurantRepository {
  FakeCreateRestaurantRepository({this.timezoneFails = false});

  final bool timezoneFails;

  ({String currency, String timezone, String name})? created;

  @override
  Future<Either<Failure, TimezoneOptions>> getTimezoneOptions() async =>
      timezoneFails
      ? const Left(UnknownFailure('no plugin'))
      : const Right((
          device: 'Asia/Kathmandu',
          all: ['America/New_York', 'Asia/Kathmandu', 'Europe/London'],
        ));

  @override
  Future<Either<Failure, String>> create({
    required String name,
    required String countryCode,
    required String currencyCode,
    required String timezone,
    required String address,
    required String phone,
  }) async {
    created = (currency: currencyCode, timezone: timezone, name: name);
    return const Right('restaurant-1');
  }

  @override
  Future<Either<Failure, Unit>> uploadLogo(
    String restaurantId,
    PhotoPair photo,
  ) async => const Right(unit);
}
