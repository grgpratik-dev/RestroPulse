// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pulse_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PulseSnapshotResponseModel {

@JsonKey(name: 'pulse_score') int? get pulseScore;@JsonKey(name: 'pulse_health') String? get pulseHealth;@JsonKey(name: 'pulse_change') int? get pulseChange;@JsonKey(name: 'pulse_data_status') String? get pulseDataStatus;@JsonKey(name: 'sales_status') String? get salesStatus;@JsonKey(name: 'profitability_status') String? get profitabilityStatus;@JsonKey(name: 'today_revenue') num get todayRevenue;@JsonKey(name: 'revenue_change_percent') num? get revenueChangePercent;@JsonKey(name: 'today_orders') int get todayOrders;@JsonKey(name: 'average_order') num get averageOrder;@JsonKey(name: 'estimated_profit') num? get estimatedProfit;@JsonKey(name: 'food_cost_percent') num? get foodCostPercent;@JsonKey(name: 'cost_data_complete') bool get costDataComplete;@JsonKey(name: 'alert_code') String? get alertCode;@JsonKey(name: 'alert_value') num? get alertValue;
/// Create a copy of PulseSnapshotResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PulseSnapshotResponseModelCopyWith<PulseSnapshotResponseModel> get copyWith => _$PulseSnapshotResponseModelCopyWithImpl<PulseSnapshotResponseModel>(this as PulseSnapshotResponseModel, _$identity);

  /// Serializes this PulseSnapshotResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PulseSnapshotResponseModel&&(identical(other.pulseScore, pulseScore) || other.pulseScore == pulseScore)&&(identical(other.pulseHealth, pulseHealth) || other.pulseHealth == pulseHealth)&&(identical(other.pulseChange, pulseChange) || other.pulseChange == pulseChange)&&(identical(other.pulseDataStatus, pulseDataStatus) || other.pulseDataStatus == pulseDataStatus)&&(identical(other.salesStatus, salesStatus) || other.salesStatus == salesStatus)&&(identical(other.profitabilityStatus, profitabilityStatus) || other.profitabilityStatus == profitabilityStatus)&&(identical(other.todayRevenue, todayRevenue) || other.todayRevenue == todayRevenue)&&(identical(other.revenueChangePercent, revenueChangePercent) || other.revenueChangePercent == revenueChangePercent)&&(identical(other.todayOrders, todayOrders) || other.todayOrders == todayOrders)&&(identical(other.averageOrder, averageOrder) || other.averageOrder == averageOrder)&&(identical(other.estimatedProfit, estimatedProfit) || other.estimatedProfit == estimatedProfit)&&(identical(other.foodCostPercent, foodCostPercent) || other.foodCostPercent == foodCostPercent)&&(identical(other.costDataComplete, costDataComplete) || other.costDataComplete == costDataComplete)&&(identical(other.alertCode, alertCode) || other.alertCode == alertCode)&&(identical(other.alertValue, alertValue) || other.alertValue == alertValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pulseScore,pulseHealth,pulseChange,pulseDataStatus,salesStatus,profitabilityStatus,todayRevenue,revenueChangePercent,todayOrders,averageOrder,estimatedProfit,foodCostPercent,costDataComplete,alertCode,alertValue);

@override
String toString() {
  return 'PulseSnapshotResponseModel(pulseScore: $pulseScore, pulseHealth: $pulseHealth, pulseChange: $pulseChange, pulseDataStatus: $pulseDataStatus, salesStatus: $salesStatus, profitabilityStatus: $profitabilityStatus, todayRevenue: $todayRevenue, revenueChangePercent: $revenueChangePercent, todayOrders: $todayOrders, averageOrder: $averageOrder, estimatedProfit: $estimatedProfit, foodCostPercent: $foodCostPercent, costDataComplete: $costDataComplete, alertCode: $alertCode, alertValue: $alertValue)';
}


}

/// @nodoc
abstract mixin class $PulseSnapshotResponseModelCopyWith<$Res>  {
  factory $PulseSnapshotResponseModelCopyWith(PulseSnapshotResponseModel value, $Res Function(PulseSnapshotResponseModel) _then) = _$PulseSnapshotResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pulse_score') int? pulseScore,@JsonKey(name: 'pulse_health') String? pulseHealth,@JsonKey(name: 'pulse_change') int? pulseChange,@JsonKey(name: 'pulse_data_status') String? pulseDataStatus,@JsonKey(name: 'sales_status') String? salesStatus,@JsonKey(name: 'profitability_status') String? profitabilityStatus,@JsonKey(name: 'today_revenue') num todayRevenue,@JsonKey(name: 'revenue_change_percent') num? revenueChangePercent,@JsonKey(name: 'today_orders') int todayOrders,@JsonKey(name: 'average_order') num averageOrder,@JsonKey(name: 'estimated_profit') num? estimatedProfit,@JsonKey(name: 'food_cost_percent') num? foodCostPercent,@JsonKey(name: 'cost_data_complete') bool costDataComplete,@JsonKey(name: 'alert_code') String? alertCode,@JsonKey(name: 'alert_value') num? alertValue
});




}
/// @nodoc
class _$PulseSnapshotResponseModelCopyWithImpl<$Res>
    implements $PulseSnapshotResponseModelCopyWith<$Res> {
  _$PulseSnapshotResponseModelCopyWithImpl(this._self, this._then);

  final PulseSnapshotResponseModel _self;
  final $Res Function(PulseSnapshotResponseModel) _then;

/// Create a copy of PulseSnapshotResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pulseScore = freezed,Object? pulseHealth = freezed,Object? pulseChange = freezed,Object? pulseDataStatus = freezed,Object? salesStatus = freezed,Object? profitabilityStatus = freezed,Object? todayRevenue = null,Object? revenueChangePercent = freezed,Object? todayOrders = null,Object? averageOrder = null,Object? estimatedProfit = freezed,Object? foodCostPercent = freezed,Object? costDataComplete = null,Object? alertCode = freezed,Object? alertValue = freezed,}) {
  return _then(_self.copyWith(
pulseScore: freezed == pulseScore ? _self.pulseScore : pulseScore // ignore: cast_nullable_to_non_nullable
as int?,pulseHealth: freezed == pulseHealth ? _self.pulseHealth : pulseHealth // ignore: cast_nullable_to_non_nullable
as String?,pulseChange: freezed == pulseChange ? _self.pulseChange : pulseChange // ignore: cast_nullable_to_non_nullable
as int?,pulseDataStatus: freezed == pulseDataStatus ? _self.pulseDataStatus : pulseDataStatus // ignore: cast_nullable_to_non_nullable
as String?,salesStatus: freezed == salesStatus ? _self.salesStatus : salesStatus // ignore: cast_nullable_to_non_nullable
as String?,profitabilityStatus: freezed == profitabilityStatus ? _self.profitabilityStatus : profitabilityStatus // ignore: cast_nullable_to_non_nullable
as String?,todayRevenue: null == todayRevenue ? _self.todayRevenue : todayRevenue // ignore: cast_nullable_to_non_nullable
as num,revenueChangePercent: freezed == revenueChangePercent ? _self.revenueChangePercent : revenueChangePercent // ignore: cast_nullable_to_non_nullable
as num?,todayOrders: null == todayOrders ? _self.todayOrders : todayOrders // ignore: cast_nullable_to_non_nullable
as int,averageOrder: null == averageOrder ? _self.averageOrder : averageOrder // ignore: cast_nullable_to_non_nullable
as num,estimatedProfit: freezed == estimatedProfit ? _self.estimatedProfit : estimatedProfit // ignore: cast_nullable_to_non_nullable
as num?,foodCostPercent: freezed == foodCostPercent ? _self.foodCostPercent : foodCostPercent // ignore: cast_nullable_to_non_nullable
as num?,costDataComplete: null == costDataComplete ? _self.costDataComplete : costDataComplete // ignore: cast_nullable_to_non_nullable
as bool,alertCode: freezed == alertCode ? _self.alertCode : alertCode // ignore: cast_nullable_to_non_nullable
as String?,alertValue: freezed == alertValue ? _self.alertValue : alertValue // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [PulseSnapshotResponseModel].
extension PulseSnapshotResponseModelPatterns on PulseSnapshotResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PulseSnapshotResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PulseSnapshotResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PulseSnapshotResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _PulseSnapshotResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PulseSnapshotResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _PulseSnapshotResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pulse_score')  int? pulseScore, @JsonKey(name: 'pulse_health')  String? pulseHealth, @JsonKey(name: 'pulse_change')  int? pulseChange, @JsonKey(name: 'pulse_data_status')  String? pulseDataStatus, @JsonKey(name: 'sales_status')  String? salesStatus, @JsonKey(name: 'profitability_status')  String? profitabilityStatus, @JsonKey(name: 'today_revenue')  num todayRevenue, @JsonKey(name: 'revenue_change_percent')  num? revenueChangePercent, @JsonKey(name: 'today_orders')  int todayOrders, @JsonKey(name: 'average_order')  num averageOrder, @JsonKey(name: 'estimated_profit')  num? estimatedProfit, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'cost_data_complete')  bool costDataComplete, @JsonKey(name: 'alert_code')  String? alertCode, @JsonKey(name: 'alert_value')  num? alertValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PulseSnapshotResponseModel() when $default != null:
return $default(_that.pulseScore,_that.pulseHealth,_that.pulseChange,_that.pulseDataStatus,_that.salesStatus,_that.profitabilityStatus,_that.todayRevenue,_that.revenueChangePercent,_that.todayOrders,_that.averageOrder,_that.estimatedProfit,_that.foodCostPercent,_that.costDataComplete,_that.alertCode,_that.alertValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pulse_score')  int? pulseScore, @JsonKey(name: 'pulse_health')  String? pulseHealth, @JsonKey(name: 'pulse_change')  int? pulseChange, @JsonKey(name: 'pulse_data_status')  String? pulseDataStatus, @JsonKey(name: 'sales_status')  String? salesStatus, @JsonKey(name: 'profitability_status')  String? profitabilityStatus, @JsonKey(name: 'today_revenue')  num todayRevenue, @JsonKey(name: 'revenue_change_percent')  num? revenueChangePercent, @JsonKey(name: 'today_orders')  int todayOrders, @JsonKey(name: 'average_order')  num averageOrder, @JsonKey(name: 'estimated_profit')  num? estimatedProfit, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'cost_data_complete')  bool costDataComplete, @JsonKey(name: 'alert_code')  String? alertCode, @JsonKey(name: 'alert_value')  num? alertValue)  $default,) {final _that = this;
switch (_that) {
case _PulseSnapshotResponseModel():
return $default(_that.pulseScore,_that.pulseHealth,_that.pulseChange,_that.pulseDataStatus,_that.salesStatus,_that.profitabilityStatus,_that.todayRevenue,_that.revenueChangePercent,_that.todayOrders,_that.averageOrder,_that.estimatedProfit,_that.foodCostPercent,_that.costDataComplete,_that.alertCode,_that.alertValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pulse_score')  int? pulseScore, @JsonKey(name: 'pulse_health')  String? pulseHealth, @JsonKey(name: 'pulse_change')  int? pulseChange, @JsonKey(name: 'pulse_data_status')  String? pulseDataStatus, @JsonKey(name: 'sales_status')  String? salesStatus, @JsonKey(name: 'profitability_status')  String? profitabilityStatus, @JsonKey(name: 'today_revenue')  num todayRevenue, @JsonKey(name: 'revenue_change_percent')  num? revenueChangePercent, @JsonKey(name: 'today_orders')  int todayOrders, @JsonKey(name: 'average_order')  num averageOrder, @JsonKey(name: 'estimated_profit')  num? estimatedProfit, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'cost_data_complete')  bool costDataComplete, @JsonKey(name: 'alert_code')  String? alertCode, @JsonKey(name: 'alert_value')  num? alertValue)?  $default,) {final _that = this;
switch (_that) {
case _PulseSnapshotResponseModel() when $default != null:
return $default(_that.pulseScore,_that.pulseHealth,_that.pulseChange,_that.pulseDataStatus,_that.salesStatus,_that.profitabilityStatus,_that.todayRevenue,_that.revenueChangePercent,_that.todayOrders,_that.averageOrder,_that.estimatedProfit,_that.foodCostPercent,_that.costDataComplete,_that.alertCode,_that.alertValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PulseSnapshotResponseModel extends PulseSnapshotResponseModel {
  const _PulseSnapshotResponseModel({@JsonKey(name: 'pulse_score') this.pulseScore, @JsonKey(name: 'pulse_health') this.pulseHealth, @JsonKey(name: 'pulse_change') this.pulseChange, @JsonKey(name: 'pulse_data_status') this.pulseDataStatus, @JsonKey(name: 'sales_status') this.salesStatus, @JsonKey(name: 'profitability_status') this.profitabilityStatus, @JsonKey(name: 'today_revenue') this.todayRevenue = 0, @JsonKey(name: 'revenue_change_percent') this.revenueChangePercent, @JsonKey(name: 'today_orders') this.todayOrders = 0, @JsonKey(name: 'average_order') this.averageOrder = 0, @JsonKey(name: 'estimated_profit') this.estimatedProfit, @JsonKey(name: 'food_cost_percent') this.foodCostPercent, @JsonKey(name: 'cost_data_complete') this.costDataComplete = true, @JsonKey(name: 'alert_code') this.alertCode, @JsonKey(name: 'alert_value') this.alertValue}): super._();
  factory _PulseSnapshotResponseModel.fromJson(Map<String, dynamic> json) => _$PulseSnapshotResponseModelFromJson(json);

@override@JsonKey(name: 'pulse_score') final  int? pulseScore;
@override@JsonKey(name: 'pulse_health') final  String? pulseHealth;
@override@JsonKey(name: 'pulse_change') final  int? pulseChange;
@override@JsonKey(name: 'pulse_data_status') final  String? pulseDataStatus;
@override@JsonKey(name: 'sales_status') final  String? salesStatus;
@override@JsonKey(name: 'profitability_status') final  String? profitabilityStatus;
@override@JsonKey(name: 'today_revenue') final  num todayRevenue;
@override@JsonKey(name: 'revenue_change_percent') final  num? revenueChangePercent;
@override@JsonKey(name: 'today_orders') final  int todayOrders;
@override@JsonKey(name: 'average_order') final  num averageOrder;
@override@JsonKey(name: 'estimated_profit') final  num? estimatedProfit;
@override@JsonKey(name: 'food_cost_percent') final  num? foodCostPercent;
@override@JsonKey(name: 'cost_data_complete') final  bool costDataComplete;
@override@JsonKey(name: 'alert_code') final  String? alertCode;
@override@JsonKey(name: 'alert_value') final  num? alertValue;

/// Create a copy of PulseSnapshotResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PulseSnapshotResponseModelCopyWith<_PulseSnapshotResponseModel> get copyWith => __$PulseSnapshotResponseModelCopyWithImpl<_PulseSnapshotResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PulseSnapshotResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PulseSnapshotResponseModel&&(identical(other.pulseScore, pulseScore) || other.pulseScore == pulseScore)&&(identical(other.pulseHealth, pulseHealth) || other.pulseHealth == pulseHealth)&&(identical(other.pulseChange, pulseChange) || other.pulseChange == pulseChange)&&(identical(other.pulseDataStatus, pulseDataStatus) || other.pulseDataStatus == pulseDataStatus)&&(identical(other.salesStatus, salesStatus) || other.salesStatus == salesStatus)&&(identical(other.profitabilityStatus, profitabilityStatus) || other.profitabilityStatus == profitabilityStatus)&&(identical(other.todayRevenue, todayRevenue) || other.todayRevenue == todayRevenue)&&(identical(other.revenueChangePercent, revenueChangePercent) || other.revenueChangePercent == revenueChangePercent)&&(identical(other.todayOrders, todayOrders) || other.todayOrders == todayOrders)&&(identical(other.averageOrder, averageOrder) || other.averageOrder == averageOrder)&&(identical(other.estimatedProfit, estimatedProfit) || other.estimatedProfit == estimatedProfit)&&(identical(other.foodCostPercent, foodCostPercent) || other.foodCostPercent == foodCostPercent)&&(identical(other.costDataComplete, costDataComplete) || other.costDataComplete == costDataComplete)&&(identical(other.alertCode, alertCode) || other.alertCode == alertCode)&&(identical(other.alertValue, alertValue) || other.alertValue == alertValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pulseScore,pulseHealth,pulseChange,pulseDataStatus,salesStatus,profitabilityStatus,todayRevenue,revenueChangePercent,todayOrders,averageOrder,estimatedProfit,foodCostPercent,costDataComplete,alertCode,alertValue);

@override
String toString() {
  return 'PulseSnapshotResponseModel(pulseScore: $pulseScore, pulseHealth: $pulseHealth, pulseChange: $pulseChange, pulseDataStatus: $pulseDataStatus, salesStatus: $salesStatus, profitabilityStatus: $profitabilityStatus, todayRevenue: $todayRevenue, revenueChangePercent: $revenueChangePercent, todayOrders: $todayOrders, averageOrder: $averageOrder, estimatedProfit: $estimatedProfit, foodCostPercent: $foodCostPercent, costDataComplete: $costDataComplete, alertCode: $alertCode, alertValue: $alertValue)';
}


}

/// @nodoc
abstract mixin class _$PulseSnapshotResponseModelCopyWith<$Res> implements $PulseSnapshotResponseModelCopyWith<$Res> {
  factory _$PulseSnapshotResponseModelCopyWith(_PulseSnapshotResponseModel value, $Res Function(_PulseSnapshotResponseModel) _then) = __$PulseSnapshotResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pulse_score') int? pulseScore,@JsonKey(name: 'pulse_health') String? pulseHealth,@JsonKey(name: 'pulse_change') int? pulseChange,@JsonKey(name: 'pulse_data_status') String? pulseDataStatus,@JsonKey(name: 'sales_status') String? salesStatus,@JsonKey(name: 'profitability_status') String? profitabilityStatus,@JsonKey(name: 'today_revenue') num todayRevenue,@JsonKey(name: 'revenue_change_percent') num? revenueChangePercent,@JsonKey(name: 'today_orders') int todayOrders,@JsonKey(name: 'average_order') num averageOrder,@JsonKey(name: 'estimated_profit') num? estimatedProfit,@JsonKey(name: 'food_cost_percent') num? foodCostPercent,@JsonKey(name: 'cost_data_complete') bool costDataComplete,@JsonKey(name: 'alert_code') String? alertCode,@JsonKey(name: 'alert_value') num? alertValue
});




}
/// @nodoc
class __$PulseSnapshotResponseModelCopyWithImpl<$Res>
    implements _$PulseSnapshotResponseModelCopyWith<$Res> {
  __$PulseSnapshotResponseModelCopyWithImpl(this._self, this._then);

  final _PulseSnapshotResponseModel _self;
  final $Res Function(_PulseSnapshotResponseModel) _then;

/// Create a copy of PulseSnapshotResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pulseScore = freezed,Object? pulseHealth = freezed,Object? pulseChange = freezed,Object? pulseDataStatus = freezed,Object? salesStatus = freezed,Object? profitabilityStatus = freezed,Object? todayRevenue = null,Object? revenueChangePercent = freezed,Object? todayOrders = null,Object? averageOrder = null,Object? estimatedProfit = freezed,Object? foodCostPercent = freezed,Object? costDataComplete = null,Object? alertCode = freezed,Object? alertValue = freezed,}) {
  return _then(_PulseSnapshotResponseModel(
pulseScore: freezed == pulseScore ? _self.pulseScore : pulseScore // ignore: cast_nullable_to_non_nullable
as int?,pulseHealth: freezed == pulseHealth ? _self.pulseHealth : pulseHealth // ignore: cast_nullable_to_non_nullable
as String?,pulseChange: freezed == pulseChange ? _self.pulseChange : pulseChange // ignore: cast_nullable_to_non_nullable
as int?,pulseDataStatus: freezed == pulseDataStatus ? _self.pulseDataStatus : pulseDataStatus // ignore: cast_nullable_to_non_nullable
as String?,salesStatus: freezed == salesStatus ? _self.salesStatus : salesStatus // ignore: cast_nullable_to_non_nullable
as String?,profitabilityStatus: freezed == profitabilityStatus ? _self.profitabilityStatus : profitabilityStatus // ignore: cast_nullable_to_non_nullable
as String?,todayRevenue: null == todayRevenue ? _self.todayRevenue : todayRevenue // ignore: cast_nullable_to_non_nullable
as num,revenueChangePercent: freezed == revenueChangePercent ? _self.revenueChangePercent : revenueChangePercent // ignore: cast_nullable_to_non_nullable
as num?,todayOrders: null == todayOrders ? _self.todayOrders : todayOrders // ignore: cast_nullable_to_non_nullable
as int,averageOrder: null == averageOrder ? _self.averageOrder : averageOrder // ignore: cast_nullable_to_non_nullable
as num,estimatedProfit: freezed == estimatedProfit ? _self.estimatedProfit : estimatedProfit // ignore: cast_nullable_to_non_nullable
as num?,foodCostPercent: freezed == foodCostPercent ? _self.foodCostPercent : foodCostPercent // ignore: cast_nullable_to_non_nullable
as num?,costDataComplete: null == costDataComplete ? _self.costDataComplete : costDataComplete // ignore: cast_nullable_to_non_nullable
as bool,alertCode: freezed == alertCode ? _self.alertCode : alertCode // ignore: cast_nullable_to_non_nullable
as String?,alertValue: freezed == alertValue ? _self.alertValue : alertValue // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}

// dart format on
