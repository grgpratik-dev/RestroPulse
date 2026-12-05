// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insights_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InsightsOverviewResponseModel {

 num get revenue;@JsonKey(name: 'revenue_change_percent') num? get revenueChangePercent;@JsonKey(name: 'operating_expenses') num get operatingExpenses;@JsonKey(name: 'estimated_food_cost') num get estimatedFoodCost;@JsonKey(name: 'food_cost_percent') num? get foodCostPercent;@JsonKey(name: 'cost_data_complete') bool get costDataComplete;@JsonKey(name: 'wastage_loss') num get wastageLoss;@JsonKey(name: 'estimated_net_profit') num? get estimatedNetProfit;@JsonKey(name: 'profit_change_percent') num? get profitChangePercent;@JsonKey(name: 'profit_margin_percent') num? get profitMarginPercent;@JsonKey(name: 'total_orders') int get totalOrders;@JsonKey(name: 'average_order') num get averageOrder;
/// Create a copy of InsightsOverviewResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsightsOverviewResponseModelCopyWith<InsightsOverviewResponseModel> get copyWith => _$InsightsOverviewResponseModelCopyWithImpl<InsightsOverviewResponseModel>(this as InsightsOverviewResponseModel, _$identity);

  /// Serializes this InsightsOverviewResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsightsOverviewResponseModel&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.revenueChangePercent, revenueChangePercent) || other.revenueChangePercent == revenueChangePercent)&&(identical(other.operatingExpenses, operatingExpenses) || other.operatingExpenses == operatingExpenses)&&(identical(other.estimatedFoodCost, estimatedFoodCost) || other.estimatedFoodCost == estimatedFoodCost)&&(identical(other.foodCostPercent, foodCostPercent) || other.foodCostPercent == foodCostPercent)&&(identical(other.costDataComplete, costDataComplete) || other.costDataComplete == costDataComplete)&&(identical(other.wastageLoss, wastageLoss) || other.wastageLoss == wastageLoss)&&(identical(other.estimatedNetProfit, estimatedNetProfit) || other.estimatedNetProfit == estimatedNetProfit)&&(identical(other.profitChangePercent, profitChangePercent) || other.profitChangePercent == profitChangePercent)&&(identical(other.profitMarginPercent, profitMarginPercent) || other.profitMarginPercent == profitMarginPercent)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.averageOrder, averageOrder) || other.averageOrder == averageOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,revenue,revenueChangePercent,operatingExpenses,estimatedFoodCost,foodCostPercent,costDataComplete,wastageLoss,estimatedNetProfit,profitChangePercent,profitMarginPercent,totalOrders,averageOrder);

@override
String toString() {
  return 'InsightsOverviewResponseModel(revenue: $revenue, revenueChangePercent: $revenueChangePercent, operatingExpenses: $operatingExpenses, estimatedFoodCost: $estimatedFoodCost, foodCostPercent: $foodCostPercent, costDataComplete: $costDataComplete, wastageLoss: $wastageLoss, estimatedNetProfit: $estimatedNetProfit, profitChangePercent: $profitChangePercent, profitMarginPercent: $profitMarginPercent, totalOrders: $totalOrders, averageOrder: $averageOrder)';
}


}

/// @nodoc
abstract mixin class $InsightsOverviewResponseModelCopyWith<$Res>  {
  factory $InsightsOverviewResponseModelCopyWith(InsightsOverviewResponseModel value, $Res Function(InsightsOverviewResponseModel) _then) = _$InsightsOverviewResponseModelCopyWithImpl;
@useResult
$Res call({
 num revenue,@JsonKey(name: 'revenue_change_percent') num? revenueChangePercent,@JsonKey(name: 'operating_expenses') num operatingExpenses,@JsonKey(name: 'estimated_food_cost') num estimatedFoodCost,@JsonKey(name: 'food_cost_percent') num? foodCostPercent,@JsonKey(name: 'cost_data_complete') bool costDataComplete,@JsonKey(name: 'wastage_loss') num wastageLoss,@JsonKey(name: 'estimated_net_profit') num? estimatedNetProfit,@JsonKey(name: 'profit_change_percent') num? profitChangePercent,@JsonKey(name: 'profit_margin_percent') num? profitMarginPercent,@JsonKey(name: 'total_orders') int totalOrders,@JsonKey(name: 'average_order') num averageOrder
});




}
/// @nodoc
class _$InsightsOverviewResponseModelCopyWithImpl<$Res>
    implements $InsightsOverviewResponseModelCopyWith<$Res> {
  _$InsightsOverviewResponseModelCopyWithImpl(this._self, this._then);

  final InsightsOverviewResponseModel _self;
  final $Res Function(InsightsOverviewResponseModel) _then;

/// Create a copy of InsightsOverviewResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revenue = null,Object? revenueChangePercent = freezed,Object? operatingExpenses = null,Object? estimatedFoodCost = null,Object? foodCostPercent = freezed,Object? costDataComplete = null,Object? wastageLoss = null,Object? estimatedNetProfit = freezed,Object? profitChangePercent = freezed,Object? profitMarginPercent = freezed,Object? totalOrders = null,Object? averageOrder = null,}) {
  return _then(_self.copyWith(
revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num,revenueChangePercent: freezed == revenueChangePercent ? _self.revenueChangePercent : revenueChangePercent // ignore: cast_nullable_to_non_nullable
as num?,operatingExpenses: null == operatingExpenses ? _self.operatingExpenses : operatingExpenses // ignore: cast_nullable_to_non_nullable
as num,estimatedFoodCost: null == estimatedFoodCost ? _self.estimatedFoodCost : estimatedFoodCost // ignore: cast_nullable_to_non_nullable
as num,foodCostPercent: freezed == foodCostPercent ? _self.foodCostPercent : foodCostPercent // ignore: cast_nullable_to_non_nullable
as num?,costDataComplete: null == costDataComplete ? _self.costDataComplete : costDataComplete // ignore: cast_nullable_to_non_nullable
as bool,wastageLoss: null == wastageLoss ? _self.wastageLoss : wastageLoss // ignore: cast_nullable_to_non_nullable
as num,estimatedNetProfit: freezed == estimatedNetProfit ? _self.estimatedNetProfit : estimatedNetProfit // ignore: cast_nullable_to_non_nullable
as num?,profitChangePercent: freezed == profitChangePercent ? _self.profitChangePercent : profitChangePercent // ignore: cast_nullable_to_non_nullable
as num?,profitMarginPercent: freezed == profitMarginPercent ? _self.profitMarginPercent : profitMarginPercent // ignore: cast_nullable_to_non_nullable
as num?,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,averageOrder: null == averageOrder ? _self.averageOrder : averageOrder // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [InsightsOverviewResponseModel].
extension InsightsOverviewResponseModelPatterns on InsightsOverviewResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InsightsOverviewResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InsightsOverviewResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InsightsOverviewResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _InsightsOverviewResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InsightsOverviewResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _InsightsOverviewResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num revenue, @JsonKey(name: 'revenue_change_percent')  num? revenueChangePercent, @JsonKey(name: 'operating_expenses')  num operatingExpenses, @JsonKey(name: 'estimated_food_cost')  num estimatedFoodCost, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'cost_data_complete')  bool costDataComplete, @JsonKey(name: 'wastage_loss')  num wastageLoss, @JsonKey(name: 'estimated_net_profit')  num? estimatedNetProfit, @JsonKey(name: 'profit_change_percent')  num? profitChangePercent, @JsonKey(name: 'profit_margin_percent')  num? profitMarginPercent, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'average_order')  num averageOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InsightsOverviewResponseModel() when $default != null:
return $default(_that.revenue,_that.revenueChangePercent,_that.operatingExpenses,_that.estimatedFoodCost,_that.foodCostPercent,_that.costDataComplete,_that.wastageLoss,_that.estimatedNetProfit,_that.profitChangePercent,_that.profitMarginPercent,_that.totalOrders,_that.averageOrder);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num revenue, @JsonKey(name: 'revenue_change_percent')  num? revenueChangePercent, @JsonKey(name: 'operating_expenses')  num operatingExpenses, @JsonKey(name: 'estimated_food_cost')  num estimatedFoodCost, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'cost_data_complete')  bool costDataComplete, @JsonKey(name: 'wastage_loss')  num wastageLoss, @JsonKey(name: 'estimated_net_profit')  num? estimatedNetProfit, @JsonKey(name: 'profit_change_percent')  num? profitChangePercent, @JsonKey(name: 'profit_margin_percent')  num? profitMarginPercent, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'average_order')  num averageOrder)  $default,) {final _that = this;
switch (_that) {
case _InsightsOverviewResponseModel():
return $default(_that.revenue,_that.revenueChangePercent,_that.operatingExpenses,_that.estimatedFoodCost,_that.foodCostPercent,_that.costDataComplete,_that.wastageLoss,_that.estimatedNetProfit,_that.profitChangePercent,_that.profitMarginPercent,_that.totalOrders,_that.averageOrder);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num revenue, @JsonKey(name: 'revenue_change_percent')  num? revenueChangePercent, @JsonKey(name: 'operating_expenses')  num operatingExpenses, @JsonKey(name: 'estimated_food_cost')  num estimatedFoodCost, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'cost_data_complete')  bool costDataComplete, @JsonKey(name: 'wastage_loss')  num wastageLoss, @JsonKey(name: 'estimated_net_profit')  num? estimatedNetProfit, @JsonKey(name: 'profit_change_percent')  num? profitChangePercent, @JsonKey(name: 'profit_margin_percent')  num? profitMarginPercent, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'average_order')  num averageOrder)?  $default,) {final _that = this;
switch (_that) {
case _InsightsOverviewResponseModel() when $default != null:
return $default(_that.revenue,_that.revenueChangePercent,_that.operatingExpenses,_that.estimatedFoodCost,_that.foodCostPercent,_that.costDataComplete,_that.wastageLoss,_that.estimatedNetProfit,_that.profitChangePercent,_that.profitMarginPercent,_that.totalOrders,_that.averageOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InsightsOverviewResponseModel extends InsightsOverviewResponseModel {
  const _InsightsOverviewResponseModel({this.revenue = 0, @JsonKey(name: 'revenue_change_percent') this.revenueChangePercent, @JsonKey(name: 'operating_expenses') this.operatingExpenses = 0, @JsonKey(name: 'estimated_food_cost') this.estimatedFoodCost = 0, @JsonKey(name: 'food_cost_percent') this.foodCostPercent, @JsonKey(name: 'cost_data_complete') this.costDataComplete = true, @JsonKey(name: 'wastage_loss') this.wastageLoss = 0, @JsonKey(name: 'estimated_net_profit') this.estimatedNetProfit, @JsonKey(name: 'profit_change_percent') this.profitChangePercent, @JsonKey(name: 'profit_margin_percent') this.profitMarginPercent, @JsonKey(name: 'total_orders') this.totalOrders = 0, @JsonKey(name: 'average_order') this.averageOrder = 0}): super._();
  factory _InsightsOverviewResponseModel.fromJson(Map<String, dynamic> json) => _$InsightsOverviewResponseModelFromJson(json);

@override@JsonKey() final  num revenue;
@override@JsonKey(name: 'revenue_change_percent') final  num? revenueChangePercent;
@override@JsonKey(name: 'operating_expenses') final  num operatingExpenses;
@override@JsonKey(name: 'estimated_food_cost') final  num estimatedFoodCost;
@override@JsonKey(name: 'food_cost_percent') final  num? foodCostPercent;
@override@JsonKey(name: 'cost_data_complete') final  bool costDataComplete;
@override@JsonKey(name: 'wastage_loss') final  num wastageLoss;
@override@JsonKey(name: 'estimated_net_profit') final  num? estimatedNetProfit;
@override@JsonKey(name: 'profit_change_percent') final  num? profitChangePercent;
@override@JsonKey(name: 'profit_margin_percent') final  num? profitMarginPercent;
@override@JsonKey(name: 'total_orders') final  int totalOrders;
@override@JsonKey(name: 'average_order') final  num averageOrder;

/// Create a copy of InsightsOverviewResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsightsOverviewResponseModelCopyWith<_InsightsOverviewResponseModel> get copyWith => __$InsightsOverviewResponseModelCopyWithImpl<_InsightsOverviewResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InsightsOverviewResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsightsOverviewResponseModel&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.revenueChangePercent, revenueChangePercent) || other.revenueChangePercent == revenueChangePercent)&&(identical(other.operatingExpenses, operatingExpenses) || other.operatingExpenses == operatingExpenses)&&(identical(other.estimatedFoodCost, estimatedFoodCost) || other.estimatedFoodCost == estimatedFoodCost)&&(identical(other.foodCostPercent, foodCostPercent) || other.foodCostPercent == foodCostPercent)&&(identical(other.costDataComplete, costDataComplete) || other.costDataComplete == costDataComplete)&&(identical(other.wastageLoss, wastageLoss) || other.wastageLoss == wastageLoss)&&(identical(other.estimatedNetProfit, estimatedNetProfit) || other.estimatedNetProfit == estimatedNetProfit)&&(identical(other.profitChangePercent, profitChangePercent) || other.profitChangePercent == profitChangePercent)&&(identical(other.profitMarginPercent, profitMarginPercent) || other.profitMarginPercent == profitMarginPercent)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.averageOrder, averageOrder) || other.averageOrder == averageOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,revenue,revenueChangePercent,operatingExpenses,estimatedFoodCost,foodCostPercent,costDataComplete,wastageLoss,estimatedNetProfit,profitChangePercent,profitMarginPercent,totalOrders,averageOrder);

@override
String toString() {
  return 'InsightsOverviewResponseModel(revenue: $revenue, revenueChangePercent: $revenueChangePercent, operatingExpenses: $operatingExpenses, estimatedFoodCost: $estimatedFoodCost, foodCostPercent: $foodCostPercent, costDataComplete: $costDataComplete, wastageLoss: $wastageLoss, estimatedNetProfit: $estimatedNetProfit, profitChangePercent: $profitChangePercent, profitMarginPercent: $profitMarginPercent, totalOrders: $totalOrders, averageOrder: $averageOrder)';
}


}

/// @nodoc
abstract mixin class _$InsightsOverviewResponseModelCopyWith<$Res> implements $InsightsOverviewResponseModelCopyWith<$Res> {
  factory _$InsightsOverviewResponseModelCopyWith(_InsightsOverviewResponseModel value, $Res Function(_InsightsOverviewResponseModel) _then) = __$InsightsOverviewResponseModelCopyWithImpl;
@override @useResult
$Res call({
 num revenue,@JsonKey(name: 'revenue_change_percent') num? revenueChangePercent,@JsonKey(name: 'operating_expenses') num operatingExpenses,@JsonKey(name: 'estimated_food_cost') num estimatedFoodCost,@JsonKey(name: 'food_cost_percent') num? foodCostPercent,@JsonKey(name: 'cost_data_complete') bool costDataComplete,@JsonKey(name: 'wastage_loss') num wastageLoss,@JsonKey(name: 'estimated_net_profit') num? estimatedNetProfit,@JsonKey(name: 'profit_change_percent') num? profitChangePercent,@JsonKey(name: 'profit_margin_percent') num? profitMarginPercent,@JsonKey(name: 'total_orders') int totalOrders,@JsonKey(name: 'average_order') num averageOrder
});




}
/// @nodoc
class __$InsightsOverviewResponseModelCopyWithImpl<$Res>
    implements _$InsightsOverviewResponseModelCopyWith<$Res> {
  __$InsightsOverviewResponseModelCopyWithImpl(this._self, this._then);

  final _InsightsOverviewResponseModel _self;
  final $Res Function(_InsightsOverviewResponseModel) _then;

/// Create a copy of InsightsOverviewResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revenue = null,Object? revenueChangePercent = freezed,Object? operatingExpenses = null,Object? estimatedFoodCost = null,Object? foodCostPercent = freezed,Object? costDataComplete = null,Object? wastageLoss = null,Object? estimatedNetProfit = freezed,Object? profitChangePercent = freezed,Object? profitMarginPercent = freezed,Object? totalOrders = null,Object? averageOrder = null,}) {
  return _then(_InsightsOverviewResponseModel(
revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num,revenueChangePercent: freezed == revenueChangePercent ? _self.revenueChangePercent : revenueChangePercent // ignore: cast_nullable_to_non_nullable
as num?,operatingExpenses: null == operatingExpenses ? _self.operatingExpenses : operatingExpenses // ignore: cast_nullable_to_non_nullable
as num,estimatedFoodCost: null == estimatedFoodCost ? _self.estimatedFoodCost : estimatedFoodCost // ignore: cast_nullable_to_non_nullable
as num,foodCostPercent: freezed == foodCostPercent ? _self.foodCostPercent : foodCostPercent // ignore: cast_nullable_to_non_nullable
as num?,costDataComplete: null == costDataComplete ? _self.costDataComplete : costDataComplete // ignore: cast_nullable_to_non_nullable
as bool,wastageLoss: null == wastageLoss ? _self.wastageLoss : wastageLoss // ignore: cast_nullable_to_non_nullable
as num,estimatedNetProfit: freezed == estimatedNetProfit ? _self.estimatedNetProfit : estimatedNetProfit // ignore: cast_nullable_to_non_nullable
as num?,profitChangePercent: freezed == profitChangePercent ? _self.profitChangePercent : profitChangePercent // ignore: cast_nullable_to_non_nullable
as num?,profitMarginPercent: freezed == profitMarginPercent ? _self.profitMarginPercent : profitMarginPercent // ignore: cast_nullable_to_non_nullable
as num?,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,averageOrder: null == averageOrder ? _self.averageOrder : averageOrder // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$InsightsDriversResponseModel {

@JsonKey(name: 'leading_channel') String? get leadingChannel;@JsonKey(name: 'leading_channel_share_percent') num? get leadingChannelSharePercent;@JsonKey(name: 'top_menu_item_name') String? get topMenuItemName;@JsonKey(name: 'top_menu_item_revenue') num? get topMenuItemRevenue;
/// Create a copy of InsightsDriversResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsightsDriversResponseModelCopyWith<InsightsDriversResponseModel> get copyWith => _$InsightsDriversResponseModelCopyWithImpl<InsightsDriversResponseModel>(this as InsightsDriversResponseModel, _$identity);

  /// Serializes this InsightsDriversResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsightsDriversResponseModel&&(identical(other.leadingChannel, leadingChannel) || other.leadingChannel == leadingChannel)&&(identical(other.leadingChannelSharePercent, leadingChannelSharePercent) || other.leadingChannelSharePercent == leadingChannelSharePercent)&&(identical(other.topMenuItemName, topMenuItemName) || other.topMenuItemName == topMenuItemName)&&(identical(other.topMenuItemRevenue, topMenuItemRevenue) || other.topMenuItemRevenue == topMenuItemRevenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leadingChannel,leadingChannelSharePercent,topMenuItemName,topMenuItemRevenue);

@override
String toString() {
  return 'InsightsDriversResponseModel(leadingChannel: $leadingChannel, leadingChannelSharePercent: $leadingChannelSharePercent, topMenuItemName: $topMenuItemName, topMenuItemRevenue: $topMenuItemRevenue)';
}


}

/// @nodoc
abstract mixin class $InsightsDriversResponseModelCopyWith<$Res>  {
  factory $InsightsDriversResponseModelCopyWith(InsightsDriversResponseModel value, $Res Function(InsightsDriversResponseModel) _then) = _$InsightsDriversResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'leading_channel') String? leadingChannel,@JsonKey(name: 'leading_channel_share_percent') num? leadingChannelSharePercent,@JsonKey(name: 'top_menu_item_name') String? topMenuItemName,@JsonKey(name: 'top_menu_item_revenue') num? topMenuItemRevenue
});




}
/// @nodoc
class _$InsightsDriversResponseModelCopyWithImpl<$Res>
    implements $InsightsDriversResponseModelCopyWith<$Res> {
  _$InsightsDriversResponseModelCopyWithImpl(this._self, this._then);

  final InsightsDriversResponseModel _self;
  final $Res Function(InsightsDriversResponseModel) _then;

/// Create a copy of InsightsDriversResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leadingChannel = freezed,Object? leadingChannelSharePercent = freezed,Object? topMenuItemName = freezed,Object? topMenuItemRevenue = freezed,}) {
  return _then(_self.copyWith(
leadingChannel: freezed == leadingChannel ? _self.leadingChannel : leadingChannel // ignore: cast_nullable_to_non_nullable
as String?,leadingChannelSharePercent: freezed == leadingChannelSharePercent ? _self.leadingChannelSharePercent : leadingChannelSharePercent // ignore: cast_nullable_to_non_nullable
as num?,topMenuItemName: freezed == topMenuItemName ? _self.topMenuItemName : topMenuItemName // ignore: cast_nullable_to_non_nullable
as String?,topMenuItemRevenue: freezed == topMenuItemRevenue ? _self.topMenuItemRevenue : topMenuItemRevenue // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [InsightsDriversResponseModel].
extension InsightsDriversResponseModelPatterns on InsightsDriversResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InsightsDriversResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InsightsDriversResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InsightsDriversResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _InsightsDriversResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InsightsDriversResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _InsightsDriversResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'leading_channel')  String? leadingChannel, @JsonKey(name: 'leading_channel_share_percent')  num? leadingChannelSharePercent, @JsonKey(name: 'top_menu_item_name')  String? topMenuItemName, @JsonKey(name: 'top_menu_item_revenue')  num? topMenuItemRevenue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InsightsDriversResponseModel() when $default != null:
return $default(_that.leadingChannel,_that.leadingChannelSharePercent,_that.topMenuItemName,_that.topMenuItemRevenue);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'leading_channel')  String? leadingChannel, @JsonKey(name: 'leading_channel_share_percent')  num? leadingChannelSharePercent, @JsonKey(name: 'top_menu_item_name')  String? topMenuItemName, @JsonKey(name: 'top_menu_item_revenue')  num? topMenuItemRevenue)  $default,) {final _that = this;
switch (_that) {
case _InsightsDriversResponseModel():
return $default(_that.leadingChannel,_that.leadingChannelSharePercent,_that.topMenuItemName,_that.topMenuItemRevenue);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'leading_channel')  String? leadingChannel, @JsonKey(name: 'leading_channel_share_percent')  num? leadingChannelSharePercent, @JsonKey(name: 'top_menu_item_name')  String? topMenuItemName, @JsonKey(name: 'top_menu_item_revenue')  num? topMenuItemRevenue)?  $default,) {final _that = this;
switch (_that) {
case _InsightsDriversResponseModel() when $default != null:
return $default(_that.leadingChannel,_that.leadingChannelSharePercent,_that.topMenuItemName,_that.topMenuItemRevenue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InsightsDriversResponseModel extends InsightsDriversResponseModel {
  const _InsightsDriversResponseModel({@JsonKey(name: 'leading_channel') this.leadingChannel, @JsonKey(name: 'leading_channel_share_percent') this.leadingChannelSharePercent, @JsonKey(name: 'top_menu_item_name') this.topMenuItemName, @JsonKey(name: 'top_menu_item_revenue') this.topMenuItemRevenue}): super._();
  factory _InsightsDriversResponseModel.fromJson(Map<String, dynamic> json) => _$InsightsDriversResponseModelFromJson(json);

@override@JsonKey(name: 'leading_channel') final  String? leadingChannel;
@override@JsonKey(name: 'leading_channel_share_percent') final  num? leadingChannelSharePercent;
@override@JsonKey(name: 'top_menu_item_name') final  String? topMenuItemName;
@override@JsonKey(name: 'top_menu_item_revenue') final  num? topMenuItemRevenue;

/// Create a copy of InsightsDriversResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsightsDriversResponseModelCopyWith<_InsightsDriversResponseModel> get copyWith => __$InsightsDriversResponseModelCopyWithImpl<_InsightsDriversResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InsightsDriversResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsightsDriversResponseModel&&(identical(other.leadingChannel, leadingChannel) || other.leadingChannel == leadingChannel)&&(identical(other.leadingChannelSharePercent, leadingChannelSharePercent) || other.leadingChannelSharePercent == leadingChannelSharePercent)&&(identical(other.topMenuItemName, topMenuItemName) || other.topMenuItemName == topMenuItemName)&&(identical(other.topMenuItemRevenue, topMenuItemRevenue) || other.topMenuItemRevenue == topMenuItemRevenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leadingChannel,leadingChannelSharePercent,topMenuItemName,topMenuItemRevenue);

@override
String toString() {
  return 'InsightsDriversResponseModel(leadingChannel: $leadingChannel, leadingChannelSharePercent: $leadingChannelSharePercent, topMenuItemName: $topMenuItemName, topMenuItemRevenue: $topMenuItemRevenue)';
}


}

/// @nodoc
abstract mixin class _$InsightsDriversResponseModelCopyWith<$Res> implements $InsightsDriversResponseModelCopyWith<$Res> {
  factory _$InsightsDriversResponseModelCopyWith(_InsightsDriversResponseModel value, $Res Function(_InsightsDriversResponseModel) _then) = __$InsightsDriversResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'leading_channel') String? leadingChannel,@JsonKey(name: 'leading_channel_share_percent') num? leadingChannelSharePercent,@JsonKey(name: 'top_menu_item_name') String? topMenuItemName,@JsonKey(name: 'top_menu_item_revenue') num? topMenuItemRevenue
});




}
/// @nodoc
class __$InsightsDriversResponseModelCopyWithImpl<$Res>
    implements _$InsightsDriversResponseModelCopyWith<$Res> {
  __$InsightsDriversResponseModelCopyWithImpl(this._self, this._then);

  final _InsightsDriversResponseModel _self;
  final $Res Function(_InsightsDriversResponseModel) _then;

/// Create a copy of InsightsDriversResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leadingChannel = freezed,Object? leadingChannelSharePercent = freezed,Object? topMenuItemName = freezed,Object? topMenuItemRevenue = freezed,}) {
  return _then(_InsightsDriversResponseModel(
leadingChannel: freezed == leadingChannel ? _self.leadingChannel : leadingChannel // ignore: cast_nullable_to_non_nullable
as String?,leadingChannelSharePercent: freezed == leadingChannelSharePercent ? _self.leadingChannelSharePercent : leadingChannelSharePercent // ignore: cast_nullable_to_non_nullable
as num?,topMenuItemName: freezed == topMenuItemName ? _self.topMenuItemName : topMenuItemName // ignore: cast_nullable_to_non_nullable
as String?,topMenuItemRevenue: freezed == topMenuItemRevenue ? _self.topMenuItemRevenue : topMenuItemRevenue // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}

// dart format on
