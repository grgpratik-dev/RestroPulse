// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pulse_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PulseSnapshotResponseModel _$PulseSnapshotResponseModelFromJson(
  Map<String, dynamic> json,
) => _PulseSnapshotResponseModel(
  pulseScore: (json['pulse_score'] as num?)?.toInt(),
  pulseHealth: json['pulse_health'] as String?,
  pulseChange: (json['pulse_change'] as num?)?.toInt(),
  pulseDataStatus: json['pulse_data_status'] as String?,
  salesStatus: json['sales_status'] as String?,
  profitabilityStatus: json['profitability_status'] as String?,
  todayRevenue: json['today_revenue'] as num? ?? 0,
  revenueChangePercent: json['revenue_change_percent'] as num?,
  todayOrders: (json['today_orders'] as num?)?.toInt() ?? 0,
  averageOrder: json['average_order'] as num? ?? 0,
  estimatedProfit: json['estimated_profit'] as num?,
  foodCostPercent: json['food_cost_percent'] as num?,
  costDataComplete: json['cost_data_complete'] as bool? ?? true,
  alertCode: json['alert_code'] as String?,
  alertValue: json['alert_value'] as num?,
);

Map<String, dynamic> _$PulseSnapshotResponseModelToJson(
  _PulseSnapshotResponseModel instance,
) => <String, dynamic>{
  'pulse_score': instance.pulseScore,
  'pulse_health': instance.pulseHealth,
  'pulse_change': instance.pulseChange,
  'pulse_data_status': instance.pulseDataStatus,
  'sales_status': instance.salesStatus,
  'profitability_status': instance.profitabilityStatus,
  'today_revenue': instance.todayRevenue,
  'revenue_change_percent': instance.revenueChangePercent,
  'today_orders': instance.todayOrders,
  'average_order': instance.averageOrder,
  'estimated_profit': instance.estimatedProfit,
  'food_cost_percent': instance.foodCostPercent,
  'cost_data_complete': instance.costDataComplete,
  'alert_code': instance.alertCode,
  'alert_value': instance.alertValue,
};
