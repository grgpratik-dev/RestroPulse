// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountryResponseModel _$CountryResponseModelFromJson(
  Map<String, dynamic> json,
) => _CountryResponseModel(
  code: json['code'] as String,
  name: json['name'] as String,
  flag: json['flag'] as String,
  currencyCodes: (json['currencyCodes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  defaultCurrencyCode: json['defaultCurrencyCode'] as String?,
);

Map<String, dynamic> _$CountryResponseModelToJson(
  _CountryResponseModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'flag': instance.flag,
  'currencyCodes': instance.currencyCodes,
  'defaultCurrencyCode': instance.defaultCurrencyCode,
};
