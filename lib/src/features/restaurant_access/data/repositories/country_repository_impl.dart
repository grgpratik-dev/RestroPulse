import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';

import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/task_runner.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/country_repository.dart';
import 'package:restropulse/src/features/restaurant_access/data/models/country_response_model.dart';

final class CountryRepositoryImpl implements CountryRepository {
  CountryRepositoryImpl(this._bundle);
  final AssetBundle _bundle;
  List<Country>? _cachedCountries;

  @override
  Future<Either<Failure, List<Country>>> getCountries() async {
    final cached = _cachedCountries;
    if (cached != null) return Right(cached);
    return runTask(() async {
      try {
        final source = await _bundle.loadString('assets/data/countries.json');
        final entries = jsonDecode(source) as List<dynamic>;
        final countries = List<Country>.unmodifiable(
          entries.map(
            (entry) => CountryResponseModel.fromJson(
              entry as Map<String, dynamic>,
            ).toEntity(),
          ),
        );
        _cachedCountries = countries;
        return countries;
      } catch (error, stackTrace) {
        // A bundled file, not the network: say so instead of the generic
        // message, and let the screen offer a retry.
        throw CacheFailure(
          'Countries could not be loaded. Please try again.',
          cause: error,
          stackTrace: stackTrace,
        );
      }
    });
  }
}
