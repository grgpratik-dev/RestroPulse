typedef BestSeller = ({String name, int units});
typedef MostProfitable = ({String name, double marginPercent});

final class MenuPerformanceSummary {
  const MenuPerformanceSummary({this.bestSeller, this.mostProfitable});

  final BestSeller? bestSeller;
  final MostProfitable? mostProfitable;
}

enum MenuPerformanceSignal { reviewCost, highDemand, healthyMargin, lowDemand }

final class MenuItemPerformance {
  const MenuItemPerformance({
    required this.sellingPrice,
    required this.estimatedCost,
    required this.foodCostPercent,
    required this.contributionPerUnit,
    required this.unitsSold,
    required this.revenue,
    required this.historicalCost,
    required this.historicalContribution,
    required this.ordersContainingItem,
    required this.previousUnitsSold,
    required this.unitsSoldChangePercent,
    required this.signal,
  });

  final double sellingPrice;
  final double? estimatedCost;
  final double? foodCostPercent;
  final double? contributionPerUnit;
  final int unitsSold;
  final double revenue;
  final double? historicalCost;
  final double? historicalContribution;
  final int ordersContainingItem;
  final int previousUnitsSold;
  final double? unitsSoldChangePercent;
  final MenuPerformanceSignal? signal;
}
