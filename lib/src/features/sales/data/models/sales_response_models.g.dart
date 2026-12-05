// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SalesSummaryResponseModel _$SalesSummaryResponseModelFromJson(
  Map<String, dynamic> json,
) => _SalesSummaryResponseModel(
  totalSales: json['total_sales'] as num,
  totalOrders: (json['total_orders'] as num).toInt(),
  averageOrder: json['average_order'] as num,
  previousSales: json['previous_sales'] as num,
  salesChangePercent: json['sales_change_percent'] as num?,
);

Map<String, dynamic> _$SalesSummaryResponseModelToJson(
  _SalesSummaryResponseModel instance,
) => <String, dynamic>{
  'total_sales': instance.totalSales,
  'total_orders': instance.totalOrders,
  'average_order': instance.averageOrder,
  'previous_sales': instance.previousSales,
  'sales_change_percent': instance.salesChangePercent,
};

_ChannelSalesResponseModel _$ChannelSalesResponseModelFromJson(
  Map<String, dynamic> json,
) => _ChannelSalesResponseModel(
  channel: json['channel'] as String,
  totalSales: json['total_sales'] as num,
  totalOrders: (json['total_orders'] as num).toInt(),
  salesSharePercent: json['sales_share_percent'] as num,
);

Map<String, dynamic> _$ChannelSalesResponseModelToJson(
  _ChannelSalesResponseModel instance,
) => <String, dynamic>{
  'channel': instance.channel,
  'total_sales': instance.totalSales,
  'total_orders': instance.totalOrders,
  'sales_share_percent': instance.salesSharePercent,
};

_SalesTrendPointResponseModel _$SalesTrendPointResponseModelFromJson(
  Map<String, dynamic> json,
) => _SalesTrendPointResponseModel(
  periodStart: json['period_start'] as String,
  totalSales: json['total_sales'] as num,
  totalOrders: (json['total_orders'] as num).toInt(),
);

Map<String, dynamic> _$SalesTrendPointResponseModelToJson(
  _SalesTrendPointResponseModel instance,
) => <String, dynamic>{
  'period_start': instance.periodStart,
  'total_sales': instance.totalSales,
  'total_orders': instance.totalOrders,
};

_OrderItemResponseModel _$OrderItemResponseModelFromJson(
  Map<String, dynamic> json,
) => _OrderItemResponseModel(
  id: json['id'] as String,
  menuItemId: json['menu_item_id'] as String?,
  itemName: json['item_name'] as String,
  quantity: (json['quantity'] as num).toInt(),
  unitPrice: json['unit_price'] as num,
  unitCost: json['unit_cost'] as num?,
);

Map<String, dynamic> _$OrderItemResponseModelToJson(
  _OrderItemResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'menu_item_id': instance.menuItemId,
  'item_name': instance.itemName,
  'quantity': instance.quantity,
  'unit_price': instance.unitPrice,
  'unit_cost': instance.unitCost,
};

_OrderResponseModel _$OrderResponseModelFromJson(Map<String, dynamic> json) =>
    _OrderResponseModel(
      id: json['id'] as String,
      orderNumber: (json['order_number'] as num).toInt(),
      localOrderedAt: json['local_ordered_at'] as String,
      channel: json['channel'] as String,
      discountAmount: json['discount_amount'] as num,
      notes: json['notes'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) =>
                    OrderItemResponseModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <OrderItemResponseModel>[],
    );

Map<String, dynamic> _$OrderResponseModelToJson(_OrderResponseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_number': instance.orderNumber,
      'local_ordered_at': instance.localOrderedAt,
      'channel': instance.channel,
      'discount_amount': instance.discountAmount,
      'notes': instance.notes,
      'items': instance.items,
    };

_SellableItemResponseModel _$SellableItemResponseModelFromJson(
  Map<String, dynamic> json,
) => _SellableItemResponseModel(
  id: json['id'] as String,
  name: json['name'] as String,
  sellingPrice: json['selling_price'] as num,
  costPrice: json['cost_price'] as num?,
  categoryName: _categoryName(json, 'menu_categories') as String?,
);

Map<String, dynamic> _$SellableItemResponseModelToJson(
  _SellableItemResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'selling_price': instance.sellingPrice,
  'cost_price': instance.costPrice,
  'menu_categories': instance.categoryName,
};

_TopDishResponseModel _$TopDishResponseModelFromJson(
  Map<String, dynamic> json,
) => _TopDishResponseModel(
  itemId: json['item_id'] as String,
  itemName: json['item_name'] as String,
  imageUrl: json['image_url'] as String?,
  imageThumbUrl: json['image_thumb_url'] as String?,
  unitsSold: json['units_sold'] as num? ?? 0,
  revenue: json['revenue'] as num? ?? 0,
);

Map<String, dynamic> _$TopDishResponseModelToJson(
  _TopDishResponseModel instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'image_url': instance.imageUrl,
  'image_thumb_url': instance.imageThumbUrl,
  'units_sold': instance.unitsSold,
  'revenue': instance.revenue,
};
