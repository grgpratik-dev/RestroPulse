// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/access_management.dart';
part 'access_management_response_model.freezed.dart';
part 'access_management_response_model.g.dart';

@freezed
abstract class JoinInvitationResponseModel with _$JoinInvitationResponseModel {
  const JoinInvitationResponseModel._();
  const factory JoinInvitationResponseModel({
    @JsonKey(name: 'restaurant_id') required String restaurantId,
    @JsonKey(name: 'restaurant_name') required String name,
    String? address,
  }) = _JoinInvitationResponseModel;
  factory JoinInvitationResponseModel.fromJson(Map<String, dynamic> json) =>
      _$JoinInvitationResponseModelFromJson(json);
  JoinInvitation toEntity() =>
      JoinInvitation(restaurantId: restaurantId, name: name, address: address);
}

@freezed
abstract class AccessPersonResponseModel with _$AccessPersonResponseModel {
  const AccessPersonResponseModel._();
  const factory AccessPersonResponseModel({
    required String id,
    required String name,
    required String role,
    String? email,
  }) = _AccessPersonResponseModel;
  factory AccessPersonResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccessPersonResponseModelFromJson(json);
  AccessPerson toEntity() =>
      AccessPerson(id: id, name: name, role: role, email: email);
}

@freezed
abstract class MembersAccessResponseModel with _$MembersAccessResponseModel {
  const MembersAccessResponseModel._();
  const factory MembersAccessResponseModel({
    @JsonKey(name: 'restaurant_name') required String restaurantName,
    @JsonKey(name: 'is_owner') required bool isOwner,
    @JsonKey(name: 'join_code') String? joinCode,
    @JsonKey(name: 'currency_code') String? currencyCode,
    required List<AccessPersonResponseModel> members,
    required List<AccessPersonResponseModel> requests,
  }) = _MembersAccessResponseModel;
  factory MembersAccessResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MembersAccessResponseModelFromJson(json);
  MembersAccess toEntity() => MembersAccess(
    restaurantName: restaurantName,
    isOwner: isOwner,
    joinCode: joinCode,
    currencyCode: currencyCode,
    members: List.unmodifiable(members.map((item) => item.toEntity())),
    requests: List.unmodifiable(requests.map((item) => item.toEntity())),
  );
}
