// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MenuCategoryResponseModel _$MenuCategoryResponseModelFromJson(
  Map<String, dynamic> json,
) => _MenuCategoryResponseModel(
  id: json['id'] as String,
  name: json['name'] as String,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  itemCount: (json['item_count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MenuCategoryResponseModelToJson(
  _MenuCategoryResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'sort_order': instance.sortOrder,
  'item_count': instance.itemCount,
};

_MenuItemRowResponseModel _$MenuItemRowResponseModelFromJson(
  Map<String, dynamic> json,
) => _MenuItemRowResponseModel(
  itemId: json['item_id'] as String,
  itemName: json['item_name'] as String,
  imagePath: json['image_path'] as String?,
  imageUrl: json['image_url'] as String?,
  imageThumbUrl: json['image_thumb_url'] as String?,
  categoryId: json['category_id'] as String?,
  categoryName: json['category_name'] as String?,
  sellingPrice: json['selling_price'] as num,
  costPrice: json['cost_price'] as num?,
  unitsSold: json['units_sold'] as num?,
  revenue: json['revenue'] as num?,
  status: json['status'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$MenuItemRowResponseModelToJson(
  _MenuItemRowResponseModel instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'image_path': instance.imagePath,
  'image_url': instance.imageUrl,
  'image_thumb_url': instance.imageThumbUrl,
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'selling_price': instance.sellingPrice,
  'cost_price': instance.costPrice,
  'units_sold': instance.unitsSold,
  'revenue': instance.revenue,
  'status': instance.status,
  'description': instance.description,
};

_MenuSummaryResponseModel _$MenuSummaryResponseModelFromJson(
  Map<String, dynamic> json,
) => _MenuSummaryResponseModel(
  bestSellerItemName: json['best_seller_item_name'] as String?,
  bestSellerUnitsSold: json['best_seller_units_sold'] as num?,
  mostProfitableItemName: json['most_profitable_item_name'] as String?,
  mostProfitableMarginPercent: json['most_profitable_margin_percent'] as num?,
);

Map<String, dynamic> _$MenuSummaryResponseModelToJson(
  _MenuSummaryResponseModel instance,
) => <String, dynamic>{
  'best_seller_item_name': instance.bestSellerItemName,
  'best_seller_units_sold': instance.bestSellerUnitsSold,
  'most_profitable_item_name': instance.mostProfitableItemName,
  'most_profitable_margin_percent': instance.mostProfitableMarginPercent,
};

_MenuItemPerformanceResponseModel _$MenuItemPerformanceResponseModelFromJson(
  Map<String, dynamic> json,
) => _MenuItemPerformanceResponseModel(
  itemId: json['item_id'] as String,
  itemName: json['item_name'] as String,
  imagePath: json['image_path'] as String?,
  imageUrl: json['image_url'] as String?,
  imageThumbUrl: json['image_thumb_url'] as String?,
  categoryId: json['category_id'] as String?,
  categoryName: json['category_name'] as String?,
  sellingPrice: json['selling_price'] as num,
  estimatedCost: json['estimated_cost'] as num?,
  foodCostPercent: json['food_cost_percent'] as num?,
  contributionPerUnit: json['contribution_per_unit'] as num?,
  unitsSold: json['units_sold'] as num? ?? 0,
  revenue: json['revenue'] as num? ?? 0,
  estimatedTotalCost: json['estimated_total_cost'] as num?,
  totalContribution: json['total_contribution'] as num?,
  ordersContainingItem: (json['orders_containing_item'] as num?)?.toInt() ?? 0,
  previousUnitsSold: json['previous_units_sold'] as num? ?? 0,
  unitsSoldChangePercent: json['units_sold_change_percent'] as num?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$MenuItemPerformanceResponseModelToJson(
  _MenuItemPerformanceResponseModel instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'image_path': instance.imagePath,
  'image_url': instance.imageUrl,
  'image_thumb_url': instance.imageThumbUrl,
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'selling_price': instance.sellingPrice,
  'estimated_cost': instance.estimatedCost,
  'food_cost_percent': instance.foodCostPercent,
  'contribution_per_unit': instance.contributionPerUnit,
  'units_sold': instance.unitsSold,
  'revenue': instance.revenue,
  'estimated_total_cost': instance.estimatedTotalCost,
  'total_contribution': instance.totalContribution,
  'orders_containing_item': instance.ordersContainingItem,
  'previous_units_sold': instance.previousUnitsSold,
  'units_sold_change_percent': instance.unitsSoldChangePercent,
  'status': instance.status,
};
