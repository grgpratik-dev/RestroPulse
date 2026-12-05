import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

/// Sales totals for a period, computed by the database in the restaurant's
/// timezone (`get_sales_summary`).
final class SalesSummary {
  const SalesSummary({
    required this.totalSales,
    required this.totalOrders,
    required this.averageOrder,
    required this.previousSales,
    required this.changePercent,
  });

  final num totalSales;
  final int totalOrders;
  final num averageOrder;
  final num previousSales;

  /// Null when the previous period had no sales (no meaningful percentage).
  final double? changePercent;
}

/// One channel's share of a period (`get_sales_by_channel`). The database
/// always returns all three channels, including those with no sales.
final class ChannelSales {
  const ChannelSales({
    required this.channel,
    required this.totalSales,
    required this.totalOrders,
    required this.sharePercent,
  });

  final OrderChannel channel;
  final num totalSales;
  final int totalOrders;
  final double sharePercent;
}

enum SalesTrendGrouping {
  daily('day'),
  weekly('week'),
  monthly('month');

  const SalesTrendGrouping(this.dbValue);

  /// The `p_group_by` value `get_sales_trend` expects.
  final String dbValue;
}

/// One bucket of `get_sales_trend`; empty buckets are included.
final class SalesTrendPoint {
  const SalesTrendPoint({
    required this.periodStart,
    required this.totalSales,
    required this.totalOrders,
  });

  final DateTime periodStart;
  final num totalSales;
  final int totalOrders;
}

/// A dish among the period's best sellers (`get_menu_items_performance`).
final class TopDish {
  const TopDish({
    required this.id,
    required this.name,
    required this.unitsSold,
    required this.revenue,
    this.imageUrl,
    this.thumbUrl,
  });

  final String id;
  final String name;
  final num unitsSold;
  final num revenue;

  /// Full photo and thumbnail URLs (lists use [thumbUrl]).
  final String? imageUrl;
  final String? thumbUrl;
}
