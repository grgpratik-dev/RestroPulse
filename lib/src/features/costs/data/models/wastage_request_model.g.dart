// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wastage_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WastageRequestModel _$WastageRequestModelFromJson(Map<String, dynamic> json) =>
    _WastageRequestModel(
      itemName: json['item_name'] as String,
      estimatedLoss: json['estimated_loss'] as num,
      reason: json['reason'] as String,
      quantity: json['quantity'] as num?,
      unit: json['unit'] as String?,
      wastageDate: json['wastage_date'] as String,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$WastageRequestModelToJson(
  _WastageRequestModel instance,
) => <String, dynamic>{
  'item_name': instance.itemName,
  'estimated_loss': instance.estimatedLoss,
  'reason': instance.reason,
  'quantity': instance.quantity,
  'unit': instance.unit,
  'wastage_date': instance.wastageDate,
  'notes': instance.notes,
};
