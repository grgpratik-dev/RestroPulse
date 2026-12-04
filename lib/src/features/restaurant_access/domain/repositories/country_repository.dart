import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';

abstract class CountryRepository {
  Future<Either<Failure, List<Country>>> getCountries();
}
