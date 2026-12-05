// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wastage_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WastageSummaryResponseModel _$WastageSummaryResponseModelFromJson(
  Map<String, dynamic> json,
) => _WastageSummaryResponseModel(
  estimatedLoss: json['estimated_loss'] as num,
  totalEntries: (json['total_entries'] as num).toInt(),
  previousLoss: json['previous_loss'] as num? ?? 0,
  lossChangePercent: json['loss_change_percent'] as num?,
);

Map<String, dynamic> _$WastageSummaryResponseModelToJson(
  _WastageSummaryResponseModel instance,
) => <String, dynamic>{
  'estimated_loss': instance.estimatedLoss,
  'total_entries': instance.totalEntries,
  'previous_loss': instance.previousLoss,
  'loss_change_percent': instance.lossChangePercent,
};

_WastageReasonTotalResponseModel _$WastageReasonTotalResponseModelFromJson(
  Map<String, dynamic> json,
) => _WastageReasonTotalResponseModel(
  reason: json['reason'] as String,
  estimatedLoss: json['estimated_loss'] as num,
  totalEntries: (json['total_entries'] as num).toInt(),
  lossSharePercent: json['loss_share_percent'] as num,
);

Map<String, dynamic> _$WastageReasonTotalResponseModelToJson(
  _WastageReasonTotalResponseModel instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'estimated_loss': instance.estimatedLoss,
  'total_entries': instance.totalEntries,
  'loss_share_percent': instance.lossSharePercent,
};

_WastageEntryResponseModel _$WastageEntryResponseModelFromJson(
  Map<String, dynamic> json,
) => _WastageEntryResponseModel(
  id: json['id'] as String,
  itemName: json['item_name'] as String,
  estimatedLoss: json['estimated_loss'] as num,
  reason: json['reason'] as String,
  quantity: json['quantity'] as num?,
  unit: json['unit'] as String?,
  wastageDate: json['wastage_date'] as String,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$WastageEntryResponseModelToJson(
  _WastageEntryResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'item_name': instance.itemName,
  'estimated_loss': instance.estimatedLoss,
  'reason': instance.reason,
  'quantity': instance.quantity,
  'unit': instance.unit,
  'wastage_date': instance.wastageDate,
  'notes': instance.notes,
};
