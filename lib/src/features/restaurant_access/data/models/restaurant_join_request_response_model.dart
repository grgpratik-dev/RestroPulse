// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';

part 'restaurant_join_request_response_model.freezed.dart';
part 'restaurant_join_request_response_model.g.dart';

@freezed
abstract class RestaurantJoinRequestResponseModel
    with _$RestaurantJoinRequestResponseModel {
  const RestaurantJoinRequestResponseModel._();

  const factory RestaurantJoinRequestResponseModel({
    required String id,
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    @JsonKey(name: 'requester_profile_id') String? requesterProfileId,
    required String status,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _RestaurantJoinRequestResponseModel;

  factory RestaurantJoinRequestResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$RestaurantJoinRequestResponseModelFromJson(json);

  RestaurantJoinRequest toEntity() => RestaurantJoinRequest(
    id: id,
    restaurantId: restaurantId,
    requesterProfileId: requesterProfileId,
    status: status,
    createdAt: createdAt,
  );
}
