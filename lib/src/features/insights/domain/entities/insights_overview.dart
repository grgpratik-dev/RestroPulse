/// The money picture for a period (`get_report_overview`).
final class InsightsOverview {
  const InsightsOverview({
    required this.revenue,
    required this.revenueChangePercent,
    required this.expenses,
    required this.foodCost,
    required this.foodCostPercent,
    required this.costDataComplete,
    required this.wastage,
    required this.netProfit,
    required this.profitChangePercent,
    required this.profitMarginPercent,
    required this.orders,
    required this.averageOrder,
  });

  final num revenue;

  /// Against the previous equal period; null when it had no sales.
  final double? revenueChangePercent;

  /// Operating expenses (bills, wages, rent…).
  final num expenses;

  /// Cost of the dishes sold, from the cost stored with each sale.
  final num foodCost;
  final double? foodCostPercent;

  /// False when a sold dish had no cost: food cost and profit are then
  /// unknown.
  final bool costDataComplete;
  final num wastage;

  /// Sales minus food cost, expenses and wastage; null when costs are
  /// incomplete.
  final num? netProfit;
  final double? profitChangePercent;
  final double? profitMarginPercent;
  final int orders;
  final num averageOrder;

  bool get hasSales => revenue > 0;

  /// Wastage as a share of sales, 0 without sales.
  double get wastagePercent => revenue > 0 ? wastage / revenue * 100 : 0;
}

enum InsightsChannel {
  dineIn('Dine-in'),
  takeaway('Takeaway'),
  delivery('Delivery');

  const InsightsChannel(this.label);

  final String label;
}

/// What led the period (`get_report_drivers`).
final class InsightsDrivers {
  const InsightsDrivers({
    this.leadingChannel,
    this.leadingChannelSharePercent,
    this.topDishName,
    this.topDishRevenue,
  });

  final InsightsChannel? leadingChannel;
  final double? leadingChannelSharePercent;
  final String? topDishName;

  /// Before order discounts, so it can exceed the period's net sales.
  final num? topDishRevenue;
}
