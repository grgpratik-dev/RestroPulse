// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';

part 'menu_item_request_model.freezed.dart';
part 'menu_item_request_model.g.dart';

/// The `menu_items` columns the app writes. `restaurant_id` is added by the
/// datasource on insert.
@freezed
abstract class MenuItemRequestModel with _$MenuItemRequestModel {
  const factory MenuItemRequestModel({
    required String name,
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'selling_price') required double sellingPrice,
    @JsonKey(name: 'cost_price') double? costPrice,
    String? description,
  }) = _MenuItemRequestModel;

  factory MenuItemRequestModel.fromDraft(MenuItemDraft draft) =>
      MenuItemRequestModel(
        name: draft.name.trim(),
        categoryId: draft.categoryId,
        sellingPrice: draft.sellingPrice,
        costPrice: draft.costPrice,
        description: draft.description,
      );

  factory MenuItemRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MenuItemRequestModelFromJson(json);
}
