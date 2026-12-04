// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_membership_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RestaurantMembershipResponseModel _$RestaurantMembershipResponseModelFromJson(
  Map<String, dynamic> json,
) => _RestaurantMembershipResponseModel(
  restaurantId: json['restaurant_id'] as String,
  role: $enumDecode(_$RestaurantRoleEnumMap, json['role']),
);

Map<String, dynamic> _$RestaurantMembershipResponseModelToJson(
  _RestaurantMembershipResponseModel instance,
) => <String, dynamic>{
  'restaurant_id': instance.restaurantId,
  'role': _$RestaurantRoleEnumMap[instance.role]!,
};

const _$RestaurantRoleEnumMap = {
  RestaurantRole.owner: 'owner',
  RestaurantRole.viewer: 'viewer',
};
