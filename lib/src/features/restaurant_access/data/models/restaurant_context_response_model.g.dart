// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_context_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RestaurantContextResponseModel _$RestaurantContextResponseModelFromJson(
  Map<String, dynamic> json,
) => _RestaurantContextResponseModel(
  restaurantId: json['restaurant_id'] as String,
  restaurantName: json['restaurant_name'] as String,
  logoPath: json['logo_path'] as String?,
  localDate: json['local_date'] as String,
  currencyCode: json['currency_code'] as String,
  timezone: json['timezone'] as String,
);

Map<String, dynamic> _$RestaurantContextResponseModelToJson(
  _RestaurantContextResponseModel instance,
) => <String, dynamic>{
  'restaurant_id': instance.restaurantId,
  'restaurant_name': instance.restaurantName,
  'logo_path': instance.logoPath,
  'local_date': instance.localDate,
  'currency_code': instance.currencyCode,
  'timezone': instance.timezone,
};
