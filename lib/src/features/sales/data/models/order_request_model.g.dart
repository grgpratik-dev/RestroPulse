// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderRequestModel _$OrderRequestModelFromJson(Map<String, dynamic> json) =>
    _OrderRequestModel(
      channel: json['channel'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderLineRequestModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      discountAmount: json['discount_amount'] as num,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$OrderRequestModelToJson(_OrderRequestModel instance) =>
    <String, dynamic>{
      'channel': instance.channel,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'discount_amount': instance.discountAmount,
      'notes': instance.notes,
    };

_OrderLineRequestModel _$OrderLineRequestModelFromJson(
  Map<String, dynamic> json,
) => _OrderLineRequestModel(
  menuItemId: json['menu_item_id'] as String,
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$OrderLineRequestModelToJson(
  _OrderLineRequestModel instance,
) => <String, dynamic>{
  'menu_item_id': instance.menuItemId,
  'quantity': instance.quantity,
};
