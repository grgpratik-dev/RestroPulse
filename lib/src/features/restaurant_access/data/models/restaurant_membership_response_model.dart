// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';

part 'restaurant_membership_response_model.freezed.dart';
part 'restaurant_membership_response_model.g.dart';

@freezed
abstract class RestaurantMembershipResponseModel
    with _$RestaurantMembershipResponseModel {
  const RestaurantMembershipResponseModel._();

  const factory RestaurantMembershipResponseModel({
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    required RestaurantRole role,
  }) = _RestaurantMembershipResponseModel;

  factory RestaurantMembershipResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$RestaurantMembershipResponseModelFromJson(json);

  RestaurantMembership toEntity() =>
      RestaurantMembership(restaurantId: restaurantId, role: role);
}
