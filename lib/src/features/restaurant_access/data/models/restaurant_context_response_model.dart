// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';

part 'restaurant_context_response_model.freezed.dart';
part 'restaurant_context_response_model.g.dart';

/// One row of `get_restaurant_context()`.
@freezed
abstract class RestaurantContextResponseModel
    with _$RestaurantContextResponseModel {
  const RestaurantContextResponseModel._();

  const factory RestaurantContextResponseModel({
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    @JsonKey(name: 'restaurant_name') required String restaurantName,
    @JsonKey(name: 'logo_path') String? logoPath,
    @JsonKey(name: 'local_date') required String localDate,
    @JsonKey(name: 'currency_code') required String currencyCode,
    required String timezone,
  }) = _RestaurantContextResponseModel;

  factory RestaurantContextResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RestaurantContextResponseModelFromJson(json);

  RestaurantContext toEntity() {
    final date = DateTime.parse(localDate);
    return RestaurantContext(
      restaurantId: restaurantId,
      restaurantName: restaurantName,
      logoPath: logoPath,
      localDate: DateTime(date.year, date.month, date.day),
      currencyCode: currencyCode,
      timezone: timezone,
    );
  }
}
