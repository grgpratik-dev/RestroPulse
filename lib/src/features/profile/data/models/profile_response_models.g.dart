// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RestaurantDetailsResponseModel _$RestaurantDetailsResponseModelFromJson(
  Map<String, dynamic> json,
) => _RestaurantDetailsResponseModel(
  id: json['id'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String?,
  address: json['address'] as String?,
  logoPath: json['logo_path'] as String?,
);

Map<String, dynamic> _$RestaurantDetailsResponseModelToJson(
  _RestaurantDetailsResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'address': instance.address,
  'logo_path': instance.logoPath,
};

_AccountProfileResponseModel _$AccountProfileResponseModelFromJson(
  Map<String, dynamic> json,
) => _AccountProfileResponseModel(
  email: json['email'] as String?,
  fullName: json['full_name'] as String?,
  phone: json['phone'] as String?,
  avatarPath: json['avatar_path'] as String?,
);

Map<String, dynamic> _$AccountProfileResponseModelToJson(
  _AccountProfileResponseModel instance,
) => <String, dynamic>{
  'email': instance.email,
  'full_name': instance.fullName,
  'phone': instance.phone,
  'avatar_path': instance.avatarPath,
};
