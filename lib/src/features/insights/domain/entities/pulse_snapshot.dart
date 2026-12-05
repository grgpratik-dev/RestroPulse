/// How the restaurant is doing overall (`get_dashboard_snapshot`), from the
/// Pulse score over the last 7 days.
enum PulseHealth {
  excellent('Excellent'),
  good('Healthy'),
  average('Steady'),
  weak('Weak'),
  critical('Critical'),
  insufficientData('Not enough data');

  const PulseHealth(this.label);

  final String label;
}

/// Why there is no Pulse score yet.
enum PulseDataStatus { complete, insufficientSales, missingCostData }

/// Today's sales against yesterday.
enum SalesTrendStatus { strong, stable, soft, weak, neutral }

/// Today's estimated profit margin.
enum ProfitabilityStatus { healthy, moderate, low, negative, unknown }

/// The one thing most worth the owner's attention today (the database
/// picks the highest priority).
enum PulseAlertCode {
  missingCostData,
  negativeProfit,
  highFoodCost,
  highWastage,
  salesDecline,
  foodCostWarning,
}

final class PulseAlert {
  const PulseAlert({required this.code, this.value});

  final PulseAlertCode code;

  /// The figure behind it: a percentage, or the loss for negativeProfit.
  final num? value;
}

/// The Pulse score (last 7 days) and today's numbers behind the alert
/// (`get_dashboard_snapshot`).
final class PulseSnapshot {
  const PulseSnapshot({
    required this.pulseScore,
    required this.pulseHealth,
    required this.pulseChange,
    required this.pulseDataStatus,
    required this.salesStatus,
    required this.profitabilityStatus,
    required this.todayRevenue,
    required this.revenueChangePercent,
    required this.todayOrders,
    required this.averageOrder,
    required this.estimatedProfit,
    required this.foodCostPercent,
    required this.costDataComplete,
    required this.alert,
  });

  /// 0–100; null without enough sales or with dishes missing a cost.
  final int? pulseScore;
  final PulseHealth pulseHealth;

  /// Against the 7 days before; null when either score is missing.
  final int? pulseChange;
  final PulseDataStatus pulseDataStatus;
  final SalesTrendStatus salesStatus;
  final ProfitabilityStatus profitabilityStatus;
  final num todayRevenue;

  /// Against yesterday; null when yesterday had no sales.
  final double? revenueChangePercent;
  final int todayOrders;
  final num averageOrder;

  /// Sales minus food cost, expenses and wastage; null when a sold dish has
  /// no cost.
  final num? estimatedProfit;
  final double? foodCostPercent;
  final bool costDataComplete;
  final PulseAlert? alert;
}
