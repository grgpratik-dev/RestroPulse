// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';

part 'profile_response_models.freezed.dart';
part 'profile_response_models.g.dart';

/// The member's `restaurants` row.
@freezed
abstract class RestaurantDetailsResponseModel
    with _$RestaurantDetailsResponseModel {
  const RestaurantDetailsResponseModel._();

  const factory RestaurantDetailsResponseModel({
    required String id,
    required String name,
    String? phone,
    String? address,
    @JsonKey(name: 'logo_path') String? logoPath,
  }) = _RestaurantDetailsResponseModel;

  factory RestaurantDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RestaurantDetailsResponseModelFromJson(json);

  /// [logoUrl] and [logoThumbUrl] are signed links for [logoPath] and its
  /// thumbnail.
  RestaurantDetails toEntity({String? logoUrl, String? logoThumbUrl}) =>
      RestaurantDetails(
        id: id,
        name: name,
        phone: phone,
        address: address,
        logoUrl: logoUrl,
        logoThumbUrl: logoThumbUrl,
      );
}

/// The signed-in person's `profiles` row, with their auth email.
@freezed
abstract class AccountProfileResponseModel with _$AccountProfileResponseModel {
  const AccountProfileResponseModel._();

  const factory AccountProfileResponseModel({
    String? email,
    @JsonKey(name: 'full_name') String? fullName,
    String? phone,
    @JsonKey(name: 'avatar_path') String? avatarPath,
  }) = _AccountProfileResponseModel;

  factory AccountProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccountProfileResponseModelFromJson(json);

  /// [avatarUrl] is the signed link for [avatarPath].
  AccountProfile toEntity({String? avatarUrl}) => AccountProfile(
    email: email,
    fullName: fullName,
    phone: phone,
    avatarUrl: avatarUrl,
  );
}
