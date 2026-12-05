// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insights_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InsightsOverviewResponseModel _$InsightsOverviewResponseModelFromJson(
  Map<String, dynamic> json,
) => _InsightsOverviewResponseModel(
  revenue: json['revenue'] as num? ?? 0,
  revenueChangePercent: json['revenue_change_percent'] as num?,
  operatingExpenses: json['operating_expenses'] as num? ?? 0,
  estimatedFoodCost: json['estimated_food_cost'] as num? ?? 0,
  foodCostPercent: json['food_cost_percent'] as num?,
  costDataComplete: json['cost_data_complete'] as bool? ?? true,
  wastageLoss: json['wastage_loss'] as num? ?? 0,
  estimatedNetProfit: json['estimated_net_profit'] as num?,
  profitChangePercent: json['profit_change_percent'] as num?,
  profitMarginPercent: json['profit_margin_percent'] as num?,
  totalOrders: (json['total_orders'] as num?)?.toInt() ?? 0,
  averageOrder: json['average_order'] as num? ?? 0,
);

Map<String, dynamic> _$InsightsOverviewResponseModelToJson(
  _InsightsOverviewResponseModel instance,
) => <String, dynamic>{
  'revenue': instance.revenue,
  'revenue_change_percent': instance.revenueChangePercent,
  'operating_expenses': instance.operatingExpenses,
  'estimated_food_cost': instance.estimatedFoodCost,
  'food_cost_percent': instance.foodCostPercent,
  'cost_data_complete': instance.costDataComplete,
  'wastage_loss': instance.wastageLoss,
  'estimated_net_profit': instance.estimatedNetProfit,
  'profit_change_percent': instance.profitChangePercent,
  'profit_margin_percent': instance.profitMarginPercent,
  'total_orders': instance.totalOrders,
  'average_order': instance.averageOrder,
};

_InsightsDriversResponseModel _$InsightsDriversResponseModelFromJson(
  Map<String, dynamic> json,
) => _InsightsDriversResponseModel(
  leadingChannel: json['leading_channel'] as String?,
  leadingChannelSharePercent: json['leading_channel_share_percent'] as num?,
  topMenuItemName: json['top_menu_item_name'] as String?,
  topMenuItemRevenue: json['top_menu_item_revenue'] as num?,
);

Map<String, dynamic> _$InsightsDriversResponseModelToJson(
  _InsightsDriversResponseModel instance,
) => <String, dynamic>{
  'leading_channel': instance.leadingChannel,
  'leading_channel_share_percent': instance.leadingChannelSharePercent,
  'top_menu_item_name': instance.topMenuItemName,
  'top_menu_item_revenue': instance.topMenuItemRevenue,
};
