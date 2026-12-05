// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

part 'sales_response_models.freezed.dart';
part 'sales_response_models.g.dart';

/// `order_channel` enum values in the database.
OrderChannel orderChannelFromDb(String value) => switch (value) {
  'dine_in' => OrderChannel.dineIn,
  'takeaway' => OrderChannel.takeaway,
  'delivery' => OrderChannel.delivery,
  _ => throw FormatException('Unknown order channel: $value'),
};

String orderChannelToDb(OrderChannel channel) => switch (channel) {
  OrderChannel.dineIn => 'dine_in',
  OrderChannel.takeaway => 'takeaway',
  OrderChannel.delivery => 'delivery',
};

DateTime _dateOnly(String value) {
  final parsed = DateTime.parse(value);
  return DateTime(parsed.year, parsed.month, parsed.day);
}

/// One row of `get_sales_summary`.
@freezed
abstract class SalesSummaryResponseModel with _$SalesSummaryResponseModel {
  const SalesSummaryResponseModel._();

  const factory SalesSummaryResponseModel({
    @JsonKey(name: 'total_sales') required num totalSales,
    @JsonKey(name: 'total_orders') required int totalOrders,
    @JsonKey(name: 'average_order') required num averageOrder,
    @JsonKey(name: 'previous_sales') required num previousSales,
    @JsonKey(name: 'sales_change_percent') num? salesChangePercent,
  }) = _SalesSummaryResponseModel;

  factory SalesSummaryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSummaryResponseModelFromJson(json);

  SalesSummary toEntity() => SalesSummary(
    totalSales: totalSales,
    totalOrders: totalOrders,
    averageOrder: averageOrder,
    previousSales: previousSales,
    changePercent: salesChangePercent?.toDouble(),
  );
}

/// One row of `get_sales_by_channel`.
@freezed
abstract class ChannelSalesResponseModel with _$ChannelSalesResponseModel {
  const ChannelSalesResponseModel._();

  const factory ChannelSalesResponseModel({
    required String channel,
    @JsonKey(name: 'total_sales') required num totalSales,
    @JsonKey(name: 'total_orders') required int totalOrders,
    @JsonKey(name: 'sales_share_percent') required num salesSharePercent,
  }) = _ChannelSalesResponseModel;

  factory ChannelSalesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChannelSalesResponseModelFromJson(json);

  ChannelSales toEntity() => ChannelSales(
    channel: orderChannelFromDb(channel),
    totalSales: totalSales,
    totalOrders: totalOrders,
    sharePercent: salesSharePercent.toDouble(),
  );
}

/// One row of `get_sales_trend`.
@freezed
abstract class SalesTrendPointResponseModel
    with _$SalesTrendPointResponseModel {
  const SalesTrendPointResponseModel._();

  const factory SalesTrendPointResponseModel({
    @JsonKey(name: 'period_start') required String periodStart,
    @JsonKey(name: 'total_sales') required num totalSales,
    @JsonKey(name: 'total_orders') required int totalOrders,
  }) = _SalesTrendPointResponseModel;

  factory SalesTrendPointResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesTrendPointResponseModelFromJson(json);

  SalesTrendPoint toEntity() => SalesTrendPoint(
    periodStart: _dateOnly(periodStart),
    totalSales: totalSales,
    totalOrders: totalOrders,
  );
}

/// One element of `get_orders_page().items`.
@freezed
abstract class OrderItemResponseModel with _$OrderItemResponseModel {
  const OrderItemResponseModel._();

  const factory OrderItemResponseModel({
    required String id,
    @JsonKey(name: 'menu_item_id') String? menuItemId,
    @JsonKey(name: 'item_name') required String itemName,
    required int quantity,
    @JsonKey(name: 'unit_price') required num unitPrice,
    @JsonKey(name: 'unit_cost') num? unitCost,
  }) = _OrderItemResponseModel;

  factory OrderItemResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemResponseModelFromJson(json);

  SalesOrderItem toEntity() => SalesOrderItem(
    id: id,
    // The menu item may have been hard-deleted; the sale keeps its snapshot.
    menuItemId: menuItemId ?? '',
    name: itemName,
    quantity: quantity,
    unitPrice: unitPrice,
    unitCost: unitCost ?? 0,
  );
}

/// One row of `get_orders_page`.
@freezed
abstract class OrderResponseModel with _$OrderResponseModel {
  const OrderResponseModel._();

  const factory OrderResponseModel({
    required String id,
    @JsonKey(name: 'order_number') required int orderNumber,
    @JsonKey(name: 'local_ordered_at') required String localOrderedAt,
    required String channel,
    @JsonKey(name: 'discount_amount') required num discountAmount,
    String? notes,
    @Default(<OrderItemResponseModel>[]) List<OrderItemResponseModel> items,
  }) = _OrderResponseModel;

  factory OrderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseModelFromJson(json);

  /// [orderedAt] is the time on the restaurant's clock, so grouping and
  /// display match the restaurant's day whatever the phone's timezone is.
  SalesOrder toEntity() => SalesOrder(
    id: id,
    orderNumber: '#${orderNumber.toString().padLeft(4, '0')}',
    orderedAt: DateTime.parse(localOrderedAt),
    channel: orderChannelFromDb(channel),
    discount: discountAmount,
    notes: notes,
    items: [for (final item in items) item.toEntity()],
  );
}

/// One row of the sellable menu query (`menu_items` with its category).
@freezed
abstract class SellableItemResponseModel with _$SellableItemResponseModel {
  const SellableItemResponseModel._();

  const factory SellableItemResponseModel({
    required String id,
    required String name,
    @JsonKey(name: 'selling_price') required num sellingPrice,
    @JsonKey(name: 'cost_price') num? costPrice,
    @JsonKey(name: 'menu_categories', readValue: _categoryName)
    String? categoryName,
  }) = _SellableItemResponseModel;

  factory SellableItemResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SellableItemResponseModelFromJson(json);

  MenuItemSnapshot toEntity() => MenuItemSnapshot(
    id: id,
    name: name,
    category: categoryName ?? 'Uncategorized',
    sellingPrice: sellingPrice,
    estimatedCost: costPrice ?? 0,
  );
}

Object? _categoryName(Map<dynamic, dynamic> json, String key) =>
    (json[key] as Map<dynamic, dynamic>?)?['name'];

/// One row of `get_menu_items_performance`.
@freezed
abstract class TopDishResponseModel with _$TopDishResponseModel {
  const TopDishResponseModel._();

  const factory TopDishResponseModel({
    @JsonKey(name: 'item_id') required String itemId,
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'image_thumb_url') String? imageThumbUrl,
    @JsonKey(name: 'units_sold') @Default(0) num unitsSold,
    @Default(0) num revenue,
  }) = _TopDishResponseModel;

  factory TopDishResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TopDishResponseModelFromJson(json);

  TopDish toEntity() => TopDish(
    id: itemId,
    name: itemName,
    unitsSold: unitsSold,
    revenue: revenue,
    imageUrl: imageUrl,
    thumbUrl: imageThumbUrl,
  );
}
