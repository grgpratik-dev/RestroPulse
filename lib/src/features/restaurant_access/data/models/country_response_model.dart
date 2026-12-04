import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';

part 'country_response_model.freezed.dart';
part 'country_response_model.g.dart';

@freezed
abstract class CountryResponseModel with _$CountryResponseModel {
  const CountryResponseModel._();
  const factory CountryResponseModel({
    required String code,
    required String name,
    required String flag,
    required List<String> currencyCodes,
    String? defaultCurrencyCode,
  }) = _CountryResponseModel;

  factory CountryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CountryResponseModelFromJson(json);

  Country toEntity() => Country(
    code: code,
    name: name,
    flag: flag,
    currencyCodes: List.unmodifiable(currencyCodes),
    defaultCurrencyCode: defaultCurrencyCode,
  );
}
