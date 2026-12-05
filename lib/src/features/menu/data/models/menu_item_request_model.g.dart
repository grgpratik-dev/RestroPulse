// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_item_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MenuItemRequestModel _$MenuItemRequestModelFromJson(
  Map<String, dynamic> json,
) => _MenuItemRequestModel(
  name: json['name'] as String,
  categoryId: json['category_id'] as String?,
  sellingPrice: (json['selling_price'] as num).toDouble(),
  costPrice: (json['cost_price'] as num?)?.toDouble(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$MenuItemRequestModelToJson(
  _MenuItemRequestModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'category_id': instance.categoryId,
  'selling_price': instance.sellingPrice,
  'cost_price': instance.costPrice,
  'description': instance.description,
};
