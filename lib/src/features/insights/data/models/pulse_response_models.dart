// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';

part 'pulse_response_models.freezed.dart';
part 'pulse_response_models.g.dart';

PulseHealth _health(String? value) => switch (value) {
  'excellent' => PulseHealth.excellent,
  'good' => PulseHealth.good,
  'average' => PulseHealth.average,
  'weak' => PulseHealth.weak,
  'critical' => PulseHealth.critical,
  _ => PulseHealth.insufficientData,
};

PulseDataStatus _dataStatus(String? value) => switch (value) {
  'insufficient_sales' => PulseDataStatus.insufficientSales,
  'missing_cost_data' => PulseDataStatus.missingCostData,
  _ => PulseDataStatus.complete,
};

SalesTrendStatus _salesStatus(String? value) => switch (value) {
  'strong' => SalesTrendStatus.strong,
  'stable' => SalesTrendStatus.stable,
  'soft' => SalesTrendStatus.soft,
  'weak' => SalesTrendStatus.weak,
  _ => SalesTrendStatus.neutral,
};

ProfitabilityStatus _profitability(String? value) => switch (value) {
  'healthy' => ProfitabilityStatus.healthy,
  'moderate' => ProfitabilityStatus.moderate,
  'low' => ProfitabilityStatus.low,
  'negative' => ProfitabilityStatus.negative,
  _ => ProfitabilityStatus.unknown,
};

/// Unknown codes are dropped: a newer database can add alerts the app does
/// not know how to word yet.
PulseAlertCode? _alertCode(String? value) => switch (value) {
  'missing_cost_data' => PulseAlertCode.missingCostData,
  'negative_profit' => PulseAlertCode.negativeProfit,
  'high_food_cost' => PulseAlertCode.highFoodCost,
  'high_wastage' => PulseAlertCode.highWastage,
  'sales_decline' => PulseAlertCode.salesDecline,
  'food_cost_warning' => PulseAlertCode.foodCostWarning,
  _ => null,
};

/// One row of `get_dashboard_snapshot`.
@freezed
abstract class PulseSnapshotResponseModel with _$PulseSnapshotResponseModel {
  const PulseSnapshotResponseModel._();

  const factory PulseSnapshotResponseModel({
    @JsonKey(name: 'pulse_score') int? pulseScore,
    @JsonKey(name: 'pulse_health') String? pulseHealth,
    @JsonKey(name: 'pulse_change') int? pulseChange,
    @JsonKey(name: 'pulse_data_status') String? pulseDataStatus,
    @JsonKey(name: 'sales_status') String? salesStatus,
    @JsonKey(name: 'profitability_status') String? profitabilityStatus,
    @JsonKey(name: 'today_revenue') @Default(0) num todayRevenue,
    @JsonKey(name: 'revenue_change_percent') num? revenueChangePercent,
    @JsonKey(name: 'today_orders') @Default(0) int todayOrders,
    @JsonKey(name: 'average_order') @Default(0) num averageOrder,
    @JsonKey(name: 'estimated_profit') num? estimatedProfit,
    @JsonKey(name: 'food_cost_percent') num? foodCostPercent,
    @JsonKey(name: 'cost_data_complete') @Default(true) bool costDataComplete,
    @JsonKey(name: 'alert_code') String? alertCode,
    @JsonKey(name: 'alert_value') num? alertValue,
  }) = _PulseSnapshotResponseModel;

  factory PulseSnapshotResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PulseSnapshotResponseModelFromJson(json);

  PulseSnapshot toEntity() {
    final code = _alertCode(alertCode);
    return PulseSnapshot(
      pulseScore: pulseScore,
      pulseHealth: _health(pulseHealth),
      pulseChange: pulseChange,
      pulseDataStatus: _dataStatus(pulseDataStatus),
      salesStatus: _salesStatus(salesStatus),
      profitabilityStatus: _profitability(profitabilityStatus),
      todayRevenue: todayRevenue,
      revenueChangePercent: revenueChangePercent?.toDouble(),
      todayOrders: todayOrders,
      averageOrder: averageOrder,
      estimatedProfit: estimatedProfit,
      foodCostPercent: foodCostPercent?.toDouble(),
      costDataComplete: costDataComplete,
      alert: code == null ? null : PulseAlert(code: code, value: alertValue),
    );
  }
}
