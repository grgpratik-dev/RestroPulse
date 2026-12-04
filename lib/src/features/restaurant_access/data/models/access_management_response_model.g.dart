// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_management_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JoinInvitationResponseModel _$JoinInvitationResponseModelFromJson(
  Map<String, dynamic> json,
) => _JoinInvitationResponseModel(
  restaurantId: json['restaurant_id'] as String,
  name: json['restaurant_name'] as String,
  address: json['address'] as String?,
);

Map<String, dynamic> _$JoinInvitationResponseModelToJson(
  _JoinInvitationResponseModel instance,
) => <String, dynamic>{
  'restaurant_id': instance.restaurantId,
  'restaurant_name': instance.name,
  'address': instance.address,
};

_AccessPersonResponseModel _$AccessPersonResponseModelFromJson(
  Map<String, dynamic> json,
) => _AccessPersonResponseModel(
  id: json['id'] as String,
  name: json['name'] as String,
  role: json['role'] as String,
  email: json['email'] as String?,
);

Map<String, dynamic> _$AccessPersonResponseModelToJson(
  _AccessPersonResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'role': instance.role,
  'email': instance.email,
};

_MembersAccessResponseModel _$MembersAccessResponseModelFromJson(
  Map<String, dynamic> json,
) => _MembersAccessResponseModel(
  restaurantName: json['restaurant_name'] as String,
  isOwner: json['is_owner'] as bool,
  joinCode: json['join_code'] as String?,
  currencyCode: json['currency_code'] as String?,
  members: (json['members'] as List<dynamic>)
      .map((e) => AccessPersonResponseModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  requests: (json['requests'] as List<dynamic>)
      .map((e) => AccessPersonResponseModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MembersAccessResponseModelToJson(
  _MembersAccessResponseModel instance,
) => <String, dynamic>{
  'restaurant_name': instance.restaurantName,
  'is_owner': instance.isOwner,
  'join_code': instance.joinCode,
  'currency_code': instance.currencyCode,
  'members': instance.members,
  'requests': instance.requests,
};
