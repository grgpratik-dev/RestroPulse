// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';

part 'insights_response_models.freezed.dart';
part 'insights_response_models.g.dart';

InsightsChannel? _channel(String? value) => switch (value) {
  'dine_in' => InsightsChannel.dineIn,
  'takeaway' => InsightsChannel.takeaway,
  'delivery' => InsightsChannel.delivery,
  _ => null,
};

/// One row of `get_report_overview`.
@freezed
abstract class InsightsOverviewResponseModel
    with _$InsightsOverviewResponseModel {
  const InsightsOverviewResponseModel._();

  const factory InsightsOverviewResponseModel({
    @Default(0) num revenue,
    @JsonKey(name: 'revenue_change_percent') num? revenueChangePercent,
    @JsonKey(name: 'operating_expenses') @Default(0) num operatingExpenses,
    @JsonKey(name: 'estimated_food_cost') @Default(0) num estimatedFoodCost,
    @JsonKey(name: 'food_cost_percent') num? foodCostPercent,
    @JsonKey(name: 'cost_data_complete') @Default(true) bool costDataComplete,
    @JsonKey(name: 'wastage_loss') @Default(0) num wastageLoss,
    @JsonKey(name: 'estimated_net_profit') num? estimatedNetProfit,
    @JsonKey(name: 'profit_change_percent') num? profitChangePercent,
    @JsonKey(name: 'profit_margin_percent') num? profitMarginPercent,
    @JsonKey(name: 'total_orders') @Default(0) int totalOrders,
    @JsonKey(name: 'average_order') @Default(0) num averageOrder,
  }) = _InsightsOverviewResponseModel;

  factory InsightsOverviewResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InsightsOverviewResponseModelFromJson(json);

  InsightsOverview toEntity() => InsightsOverview(
    revenue: revenue,
    revenueChangePercent: revenueChangePercent?.toDouble(),
    expenses: operatingExpenses,
    foodCost: estimatedFoodCost,
    foodCostPercent: foodCostPercent?.toDouble(),
    costDataComplete: costDataComplete,
    wastage: wastageLoss,
    netProfit: estimatedNetProfit,
    profitChangePercent: profitChangePercent?.toDouble(),
    profitMarginPercent: profitMarginPercent?.toDouble(),
    orders: totalOrders,
    averageOrder: averageOrder,
  );
}

/// One row of `get_report_drivers`.
@freezed
abstract class InsightsDriversResponseModel
    with _$InsightsDriversResponseModel {
  const InsightsDriversResponseModel._();

  const factory InsightsDriversResponseModel({
    @JsonKey(name: 'leading_channel') String? leadingChannel,
    @JsonKey(name: 'leading_channel_share_percent')
    num? leadingChannelSharePercent,
    @JsonKey(name: 'top_menu_item_name') String? topMenuItemName,
    @JsonKey(name: 'top_menu_item_revenue') num? topMenuItemRevenue,
  }) = _InsightsDriversResponseModel;

  factory InsightsDriversResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InsightsDriversResponseModelFromJson(json);

  InsightsDrivers toEntity() => InsightsDrivers(
    leadingChannel: _channel(leadingChannel),
    leadingChannelSharePercent: leadingChannelSharePercent?.toDouble(),
    topDishName: topMenuItemName,
    topDishRevenue: topMenuItemRevenue,
  );
}
