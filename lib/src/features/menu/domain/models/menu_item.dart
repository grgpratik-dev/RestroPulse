import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';

/// How an item is doing in the selected period, as the database classifies
/// it (`status` from the menu performance functions). [notEnoughData] covers
/// items the database gives no status (typically no sales yet).
enum MenuPerformanceStatus {
  highDemand,
  reviewCost,
  healthyMargin,
  lowDemand,
  notEnoughData;

  static MenuPerformanceStatus fromSignal(MenuPerformanceSignal? signal) =>
      switch (signal) {
        MenuPerformanceSignal.highDemand => MenuPerformanceStatus.highDemand,
        MenuPerformanceSignal.reviewCost => MenuPerformanceStatus.reviewCost,
        MenuPerformanceSignal.healthyMargin =>
          MenuPerformanceStatus.healthyMargin,
        MenuPerformanceSignal.lowDemand => MenuPerformanceStatus.lowDemand,
        null => MenuPerformanceStatus.notEnoughData,
      };
}

extension MenuPerformanceStatusX on MenuPerformanceStatus {
  String get label => switch (this) {
    MenuPerformanceStatus.highDemand => 'High Demand',
    MenuPerformanceStatus.reviewCost => 'Review Cost',
    MenuPerformanceStatus.healthyMargin => 'Healthy Margin',
    MenuPerformanceStatus.lowDemand => 'Low Demand',
    MenuPerformanceStatus.notEnoughData => 'Not Enough Data',
  };

  String get description => switch (this) {
    MenuPerformanceStatus.highDemand => 'Selling strongly this period.',
    MenuPerformanceStatus.reviewCost =>
      'Food cost is high compared with its price.',
    MenuPerformanceStatus.healthyMargin =>
      'Food cost is low compared with its price.',
    MenuPerformanceStatus.lowDemand => 'Few sales this period.',
    MenuPerformanceStatus.notEnoughData =>
      'Not enough sales or cost data to judge this item yet.',
  };

  String get recommendation => switch (this) {
    MenuPerformanceStatus.highDemand =>
      'Consider featuring this item more prominently.',
    MenuPerformanceStatus.reviewCost =>
      'Review portion size, ingredient cost, or selling price.',
    MenuPerformanceStatus.healthyMargin =>
      'Consider promoting this item to increase demand.',
    MenuPerformanceStatus.lowDemand =>
      'Consider adjusting the item or removing it from the active menu.',
    MenuPerformanceStatus.notEnoughData =>
      'Record a few orders and add its cost before evaluating this item.',
  };
}

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    this.categoryId,
    required this.sellingPrice,
    required this.estimatedCost,
    this.hasEstimatedCost = true,
    required this.unitsSold,
    required this.revenue,
    this.signal,
    this.notes,
    this.imagePath,
    this.imageUrl,
    this.thumbUrl,
  });

  final String id;
  final String name;
  final String category;
  final String? categoryId;
  final double sellingPrice;
  final double estimatedCost;
  final bool hasEstimatedCost;

  /// For the selected period, from historical order-item snapshots.
  final int unitsSold;
  final double revenue;

  /// The database's classification for the selected period.
  final MenuPerformanceSignal? signal;
  final String? notes;

  /// Storage path of the full photo (`menu-images`), to replace or delete
  /// it. Show [imageUrl] / [thumbUrl], not this.
  final String? imagePath;

  /// The full photo, for the dish's own screen.
  final String? imageUrl;

  /// The small photo, for lists and cards.
  final String? thumbUrl;

  MenuPerformanceStatus get status => MenuPerformanceStatus.fromSignal(signal);

  double get foodCostPercentage =>
      sellingPrice <= 0 ? 0 : estimatedCost / sellingPrice * 100;
  double get contributionPerUnit => sellingPrice - estimatedCost;
  double get marginPercentage =>
      sellingPrice <= 0 ? 0 : contributionPerUnit / sellingPrice * 100;
}
