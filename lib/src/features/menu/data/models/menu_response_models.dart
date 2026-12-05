// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';

part 'menu_response_models.freezed.dart';
part 'menu_response_models.g.dart';

/// The `status` text the menu performance functions return.
MenuPerformanceSignal? menuSignalFromDb(String? value) => switch (value) {
  'review_cost' => MenuPerformanceSignal.reviewCost,
  'high_demand' => MenuPerformanceSignal.highDemand,
  'healthy_margin' => MenuPerformanceSignal.healthyMargin,
  'low_demand' => MenuPerformanceSignal.lowDemand,
  _ => null,
};

/// A `menu_categories` row with the count of its active items.
@freezed
abstract class MenuCategoryResponseModel with _$MenuCategoryResponseModel {
  const MenuCategoryResponseModel._();

  const factory MenuCategoryResponseModel({
    required String id,
    required String name,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
    @JsonKey(name: 'item_count') @Default(0) int itemCount,
  }) = _MenuCategoryResponseModel;

  factory MenuCategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MenuCategoryResponseModelFromJson(json);

  MenuCategory toEntity() => MenuCategory(
    id: id,
    name: name,
    sortOrder: sortOrder,
    itemCount: itemCount,
  );
}

/// One `get_menu_items_performance` row merged with the item's current
/// `cost_price` and `description` (the function does not return those).
@freezed
abstract class MenuItemRowResponseModel with _$MenuItemRowResponseModel {
  const MenuItemRowResponseModel._();

  const factory MenuItemRowResponseModel({
    @JsonKey(name: 'item_id') required String itemId,
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'image_path') String? imagePath,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'image_thumb_url') String? imageThumbUrl,
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'selling_price') required num sellingPrice,
    @JsonKey(name: 'cost_price') num? costPrice,
    @JsonKey(name: 'units_sold') num? unitsSold,
    num? revenue,
    String? status,
    String? description,
  }) = _MenuItemRowResponseModel;

  factory MenuItemRowResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MenuItemRowResponseModelFromJson(json);

  MenuItem toEntity() => MenuItem(
    id: itemId,
    name: itemName,
    // Deleting a category leaves its items uncategorized (spec §21).
    category: categoryName ?? 'Uncategorized',
    categoryId: categoryId,
    sellingPrice: sellingPrice.toDouble(),
    estimatedCost: costPrice?.toDouble() ?? 0,
    hasEstimatedCost: costPrice != null,
    unitsSold: unitsSold?.toInt() ?? 0,
    revenue: revenue?.toDouble() ?? 0,
    signal: menuSignalFromDb(status),
    notes: description,
    imagePath: imagePath,
    imageUrl: imageUrl,
    thumbUrl: imageThumbUrl,
  );
}

/// The row of `get_menu_performance_summary`.
@freezed
abstract class MenuSummaryResponseModel with _$MenuSummaryResponseModel {
  const MenuSummaryResponseModel._();

  const factory MenuSummaryResponseModel({
    @JsonKey(name: 'best_seller_item_name') String? bestSellerItemName,
    @JsonKey(name: 'best_seller_units_sold') num? bestSellerUnitsSold,
    @JsonKey(name: 'most_profitable_item_name') String? mostProfitableItemName,
    @JsonKey(name: 'most_profitable_margin_percent')
    num? mostProfitableMarginPercent,
  }) = _MenuSummaryResponseModel;

  factory MenuSummaryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MenuSummaryResponseModelFromJson(json);

  MenuPerformanceSummary toEntity() => MenuPerformanceSummary(
    bestSeller: bestSellerItemName == null
        ? null
        : (name: bestSellerItemName!, units: bestSellerUnitsSold?.toInt() ?? 0),
    mostProfitable:
        mostProfitableItemName == null || mostProfitableMarginPercent == null
        ? null
        : (
            name: mostProfitableItemName!,
            marginPercent: mostProfitableMarginPercent!.toDouble(),
          ),
  );
}

/// The row of `get_menu_item_performance_detail`.
@freezed
abstract class MenuItemPerformanceResponseModel
    with _$MenuItemPerformanceResponseModel {
  const MenuItemPerformanceResponseModel._();

  const factory MenuItemPerformanceResponseModel({
    @JsonKey(name: 'item_id') required String itemId,
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'image_path') String? imagePath,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'image_thumb_url') String? imageThumbUrl,
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'selling_price') required num sellingPrice,
    @JsonKey(name: 'estimated_cost') num? estimatedCost,
    @JsonKey(name: 'food_cost_percent') num? foodCostPercent,
    @JsonKey(name: 'contribution_per_unit') num? contributionPerUnit,
    @JsonKey(name: 'units_sold') @Default(0) num unitsSold,
    @Default(0) num revenue,
    @JsonKey(name: 'estimated_total_cost') num? estimatedTotalCost,
    @JsonKey(name: 'total_contribution') num? totalContribution,
    @JsonKey(name: 'orders_containing_item')
    @Default(0)
    int ordersContainingItem,
    @JsonKey(name: 'previous_units_sold') @Default(0) num previousUnitsSold,
    @JsonKey(name: 'units_sold_change_percent') num? unitsSoldChangePercent,
    String? status,
  }) = _MenuItemPerformanceResponseModel;

  factory MenuItemPerformanceResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$MenuItemPerformanceResponseModelFromJson(json);

  MenuItemPerformance toEntity() => MenuItemPerformance(
    itemId: itemId,
    itemName: itemName,
    categoryId: categoryId,
    categoryName: categoryName,
    imagePath: imagePath,
    imageUrl: imageUrl,
    thumbUrl: imageThumbUrl,
    sellingPrice: sellingPrice.toDouble(),
    estimatedCost: estimatedCost?.toDouble(),
    foodCostPercent: foodCostPercent?.toDouble(),
    contributionPerUnit: contributionPerUnit?.toDouble(),
    unitsSold: unitsSold.toInt(),
    revenue: revenue.toDouble(),
    historicalCost: estimatedTotalCost?.toDouble(),
    historicalContribution: totalContribution?.toDouble(),
    ordersContainingItem: ordersContainingItem,
    previousUnitsSold: previousUnitsSold.toInt(),
    unitsSoldChangePercent: unitsSoldChangePercent?.toDouble(),
    signal: menuSignalFromDb(status),
  );
}
