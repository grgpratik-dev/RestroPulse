// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SalesSummaryResponseModel {

@JsonKey(name: 'total_sales') num get totalSales;@JsonKey(name: 'total_orders') int get totalOrders;@JsonKey(name: 'average_order') num get averageOrder;@JsonKey(name: 'previous_sales') num get previousSales;@JsonKey(name: 'sales_change_percent') num? get salesChangePercent;
/// Create a copy of SalesSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesSummaryResponseModelCopyWith<SalesSummaryResponseModel> get copyWith => _$SalesSummaryResponseModelCopyWithImpl<SalesSummaryResponseModel>(this as SalesSummaryResponseModel, _$identity);

  /// Serializes this SalesSummaryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesSummaryResponseModel&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.averageOrder, averageOrder) || other.averageOrder == averageOrder)&&(identical(other.previousSales, previousSales) || other.previousSales == previousSales)&&(identical(other.salesChangePercent, salesChangePercent) || other.salesChangePercent == salesChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalSales,totalOrders,averageOrder,previousSales,salesChangePercent);

@override
String toString() {
  return 'SalesSummaryResponseModel(totalSales: $totalSales, totalOrders: $totalOrders, averageOrder: $averageOrder, previousSales: $previousSales, salesChangePercent: $salesChangePercent)';
}


}

/// @nodoc
abstract mixin class $SalesSummaryResponseModelCopyWith<$Res>  {
  factory $SalesSummaryResponseModelCopyWith(SalesSummaryResponseModel value, $Res Function(SalesSummaryResponseModel) _then) = _$SalesSummaryResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_sales') num totalSales,@JsonKey(name: 'total_orders') int totalOrders,@JsonKey(name: 'average_order') num averageOrder,@JsonKey(name: 'previous_sales') num previousSales,@JsonKey(name: 'sales_change_percent') num? salesChangePercent
});




}
/// @nodoc
class _$SalesSummaryResponseModelCopyWithImpl<$Res>
    implements $SalesSummaryResponseModelCopyWith<$Res> {
  _$SalesSummaryResponseModelCopyWithImpl(this._self, this._then);

  final SalesSummaryResponseModel _self;
  final $Res Function(SalesSummaryResponseModel) _then;

/// Create a copy of SalesSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalSales = null,Object? totalOrders = null,Object? averageOrder = null,Object? previousSales = null,Object? salesChangePercent = freezed,}) {
  return _then(_self.copyWith(
totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,averageOrder: null == averageOrder ? _self.averageOrder : averageOrder // ignore: cast_nullable_to_non_nullable
as num,previousSales: null == previousSales ? _self.previousSales : previousSales // ignore: cast_nullable_to_non_nullable
as num,salesChangePercent: freezed == salesChangePercent ? _self.salesChangePercent : salesChangePercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesSummaryResponseModel].
extension SalesSummaryResponseModelPatterns on SalesSummaryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesSummaryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesSummaryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _SalesSummaryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesSummaryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _SalesSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'average_order')  num averageOrder, @JsonKey(name: 'previous_sales')  num previousSales, @JsonKey(name: 'sales_change_percent')  num? salesChangePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesSummaryResponseModel() when $default != null:
return $default(_that.totalSales,_that.totalOrders,_that.averageOrder,_that.previousSales,_that.salesChangePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'average_order')  num averageOrder, @JsonKey(name: 'previous_sales')  num previousSales, @JsonKey(name: 'sales_change_percent')  num? salesChangePercent)  $default,) {final _that = this;
switch (_that) {
case _SalesSummaryResponseModel():
return $default(_that.totalSales,_that.totalOrders,_that.averageOrder,_that.previousSales,_that.salesChangePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'average_order')  num averageOrder, @JsonKey(name: 'previous_sales')  num previousSales, @JsonKey(name: 'sales_change_percent')  num? salesChangePercent)?  $default,) {final _that = this;
switch (_that) {
case _SalesSummaryResponseModel() when $default != null:
return $default(_that.totalSales,_that.totalOrders,_that.averageOrder,_that.previousSales,_that.salesChangePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SalesSummaryResponseModel extends SalesSummaryResponseModel {
  const _SalesSummaryResponseModel({@JsonKey(name: 'total_sales') required this.totalSales, @JsonKey(name: 'total_orders') required this.totalOrders, @JsonKey(name: 'average_order') required this.averageOrder, @JsonKey(name: 'previous_sales') required this.previousSales, @JsonKey(name: 'sales_change_percent') this.salesChangePercent}): super._();
  factory _SalesSummaryResponseModel.fromJson(Map<String, dynamic> json) => _$SalesSummaryResponseModelFromJson(json);

@override@JsonKey(name: 'total_sales') final  num totalSales;
@override@JsonKey(name: 'total_orders') final  int totalOrders;
@override@JsonKey(name: 'average_order') final  num averageOrder;
@override@JsonKey(name: 'previous_sales') final  num previousSales;
@override@JsonKey(name: 'sales_change_percent') final  num? salesChangePercent;

/// Create a copy of SalesSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesSummaryResponseModelCopyWith<_SalesSummaryResponseModel> get copyWith => __$SalesSummaryResponseModelCopyWithImpl<_SalesSummaryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalesSummaryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesSummaryResponseModel&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.averageOrder, averageOrder) || other.averageOrder == averageOrder)&&(identical(other.previousSales, previousSales) || other.previousSales == previousSales)&&(identical(other.salesChangePercent, salesChangePercent) || other.salesChangePercent == salesChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalSales,totalOrders,averageOrder,previousSales,salesChangePercent);

@override
String toString() {
  return 'SalesSummaryResponseModel(totalSales: $totalSales, totalOrders: $totalOrders, averageOrder: $averageOrder, previousSales: $previousSales, salesChangePercent: $salesChangePercent)';
}


}

/// @nodoc
abstract mixin class _$SalesSummaryResponseModelCopyWith<$Res> implements $SalesSummaryResponseModelCopyWith<$Res> {
  factory _$SalesSummaryResponseModelCopyWith(_SalesSummaryResponseModel value, $Res Function(_SalesSummaryResponseModel) _then) = __$SalesSummaryResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_sales') num totalSales,@JsonKey(name: 'total_orders') int totalOrders,@JsonKey(name: 'average_order') num averageOrder,@JsonKey(name: 'previous_sales') num previousSales,@JsonKey(name: 'sales_change_percent') num? salesChangePercent
});




}
/// @nodoc
class __$SalesSummaryResponseModelCopyWithImpl<$Res>
    implements _$SalesSummaryResponseModelCopyWith<$Res> {
  __$SalesSummaryResponseModelCopyWithImpl(this._self, this._then);

  final _SalesSummaryResponseModel _self;
  final $Res Function(_SalesSummaryResponseModel) _then;

/// Create a copy of SalesSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalSales = null,Object? totalOrders = null,Object? averageOrder = null,Object? previousSales = null,Object? salesChangePercent = freezed,}) {
  return _then(_SalesSummaryResponseModel(
totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,averageOrder: null == averageOrder ? _self.averageOrder : averageOrder // ignore: cast_nullable_to_non_nullable
as num,previousSales: null == previousSales ? _self.previousSales : previousSales // ignore: cast_nullable_to_non_nullable
as num,salesChangePercent: freezed == salesChangePercent ? _self.salesChangePercent : salesChangePercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$ChannelSalesResponseModel {

 String get channel;@JsonKey(name: 'total_sales') num get totalSales;@JsonKey(name: 'total_orders') int get totalOrders;@JsonKey(name: 'sales_share_percent') num get salesSharePercent;
/// Create a copy of ChannelSalesResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelSalesResponseModelCopyWith<ChannelSalesResponseModel> get copyWith => _$ChannelSalesResponseModelCopyWithImpl<ChannelSalesResponseModel>(this as ChannelSalesResponseModel, _$identity);

  /// Serializes this ChannelSalesResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelSalesResponseModel&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.salesSharePercent, salesSharePercent) || other.salesSharePercent == salesSharePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,channel,totalSales,totalOrders,salesSharePercent);

@override
String toString() {
  return 'ChannelSalesResponseModel(channel: $channel, totalSales: $totalSales, totalOrders: $totalOrders, salesSharePercent: $salesSharePercent)';
}


}

/// @nodoc
abstract mixin class $ChannelSalesResponseModelCopyWith<$Res>  {
  factory $ChannelSalesResponseModelCopyWith(ChannelSalesResponseModel value, $Res Function(ChannelSalesResponseModel) _then) = _$ChannelSalesResponseModelCopyWithImpl;
@useResult
$Res call({
 String channel,@JsonKey(name: 'total_sales') num totalSales,@JsonKey(name: 'total_orders') int totalOrders,@JsonKey(name: 'sales_share_percent') num salesSharePercent
});




}
/// @nodoc
class _$ChannelSalesResponseModelCopyWithImpl<$Res>
    implements $ChannelSalesResponseModelCopyWith<$Res> {
  _$ChannelSalesResponseModelCopyWithImpl(this._self, this._then);

  final ChannelSalesResponseModel _self;
  final $Res Function(ChannelSalesResponseModel) _then;

/// Create a copy of ChannelSalesResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? channel = null,Object? totalSales = null,Object? totalOrders = null,Object? salesSharePercent = null,}) {
  return _then(_self.copyWith(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,salesSharePercent: null == salesSharePercent ? _self.salesSharePercent : salesSharePercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelSalesResponseModel].
extension ChannelSalesResponseModelPatterns on ChannelSalesResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelSalesResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelSalesResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelSalesResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ChannelSalesResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelSalesResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelSalesResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String channel, @JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'sales_share_percent')  num salesSharePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelSalesResponseModel() when $default != null:
return $default(_that.channel,_that.totalSales,_that.totalOrders,_that.salesSharePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String channel, @JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'sales_share_percent')  num salesSharePercent)  $default,) {final _that = this;
switch (_that) {
case _ChannelSalesResponseModel():
return $default(_that.channel,_that.totalSales,_that.totalOrders,_that.salesSharePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String channel, @JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders, @JsonKey(name: 'sales_share_percent')  num salesSharePercent)?  $default,) {final _that = this;
switch (_that) {
case _ChannelSalesResponseModel() when $default != null:
return $default(_that.channel,_that.totalSales,_that.totalOrders,_that.salesSharePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChannelSalesResponseModel extends ChannelSalesResponseModel {
  const _ChannelSalesResponseModel({required this.channel, @JsonKey(name: 'total_sales') required this.totalSales, @JsonKey(name: 'total_orders') required this.totalOrders, @JsonKey(name: 'sales_share_percent') required this.salesSharePercent}): super._();
  factory _ChannelSalesResponseModel.fromJson(Map<String, dynamic> json) => _$ChannelSalesResponseModelFromJson(json);

@override final  String channel;
@override@JsonKey(name: 'total_sales') final  num totalSales;
@override@JsonKey(name: 'total_orders') final  int totalOrders;
@override@JsonKey(name: 'sales_share_percent') final  num salesSharePercent;

/// Create a copy of ChannelSalesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelSalesResponseModelCopyWith<_ChannelSalesResponseModel> get copyWith => __$ChannelSalesResponseModelCopyWithImpl<_ChannelSalesResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelSalesResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelSalesResponseModel&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.salesSharePercent, salesSharePercent) || other.salesSharePercent == salesSharePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,channel,totalSales,totalOrders,salesSharePercent);

@override
String toString() {
  return 'ChannelSalesResponseModel(channel: $channel, totalSales: $totalSales, totalOrders: $totalOrders, salesSharePercent: $salesSharePercent)';
}


}

/// @nodoc
abstract mixin class _$ChannelSalesResponseModelCopyWith<$Res> implements $ChannelSalesResponseModelCopyWith<$Res> {
  factory _$ChannelSalesResponseModelCopyWith(_ChannelSalesResponseModel value, $Res Function(_ChannelSalesResponseModel) _then) = __$ChannelSalesResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String channel,@JsonKey(name: 'total_sales') num totalSales,@JsonKey(name: 'total_orders') int totalOrders,@JsonKey(name: 'sales_share_percent') num salesSharePercent
});




}
/// @nodoc
class __$ChannelSalesResponseModelCopyWithImpl<$Res>
    implements _$ChannelSalesResponseModelCopyWith<$Res> {
  __$ChannelSalesResponseModelCopyWithImpl(this._self, this._then);

  final _ChannelSalesResponseModel _self;
  final $Res Function(_ChannelSalesResponseModel) _then;

/// Create a copy of ChannelSalesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? channel = null,Object? totalSales = null,Object? totalOrders = null,Object? salesSharePercent = null,}) {
  return _then(_ChannelSalesResponseModel(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,salesSharePercent: null == salesSharePercent ? _self.salesSharePercent : salesSharePercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$SalesTrendPointResponseModel {

@JsonKey(name: 'period_start') String get periodStart;@JsonKey(name: 'total_sales') num get totalSales;@JsonKey(name: 'total_orders') int get totalOrders;
/// Create a copy of SalesTrendPointResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesTrendPointResponseModelCopyWith<SalesTrendPointResponseModel> get copyWith => _$SalesTrendPointResponseModelCopyWithImpl<SalesTrendPointResponseModel>(this as SalesTrendPointResponseModel, _$identity);

  /// Serializes this SalesTrendPointResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesTrendPointResponseModel&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,periodStart,totalSales,totalOrders);

@override
String toString() {
  return 'SalesTrendPointResponseModel(periodStart: $periodStart, totalSales: $totalSales, totalOrders: $totalOrders)';
}


}

/// @nodoc
abstract mixin class $SalesTrendPointResponseModelCopyWith<$Res>  {
  factory $SalesTrendPointResponseModelCopyWith(SalesTrendPointResponseModel value, $Res Function(SalesTrendPointResponseModel) _then) = _$SalesTrendPointResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'period_start') String periodStart,@JsonKey(name: 'total_sales') num totalSales,@JsonKey(name: 'total_orders') int totalOrders
});




}
/// @nodoc
class _$SalesTrendPointResponseModelCopyWithImpl<$Res>
    implements $SalesTrendPointResponseModelCopyWith<$Res> {
  _$SalesTrendPointResponseModelCopyWithImpl(this._self, this._then);

  final SalesTrendPointResponseModel _self;
  final $Res Function(SalesTrendPointResponseModel) _then;

/// Create a copy of SalesTrendPointResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? periodStart = null,Object? totalSales = null,Object? totalOrders = null,}) {
  return _then(_self.copyWith(
periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesTrendPointResponseModel].
extension SalesTrendPointResponseModelPatterns on SalesTrendPointResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesTrendPointResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesTrendPointResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesTrendPointResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _SalesTrendPointResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesTrendPointResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _SalesTrendPointResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'period_start')  String periodStart, @JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesTrendPointResponseModel() when $default != null:
return $default(_that.periodStart,_that.totalSales,_that.totalOrders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'period_start')  String periodStart, @JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders)  $default,) {final _that = this;
switch (_that) {
case _SalesTrendPointResponseModel():
return $default(_that.periodStart,_that.totalSales,_that.totalOrders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'period_start')  String periodStart, @JsonKey(name: 'total_sales')  num totalSales, @JsonKey(name: 'total_orders')  int totalOrders)?  $default,) {final _that = this;
switch (_that) {
case _SalesTrendPointResponseModel() when $default != null:
return $default(_that.periodStart,_that.totalSales,_that.totalOrders);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SalesTrendPointResponseModel extends SalesTrendPointResponseModel {
  const _SalesTrendPointResponseModel({@JsonKey(name: 'period_start') required this.periodStart, @JsonKey(name: 'total_sales') required this.totalSales, @JsonKey(name: 'total_orders') required this.totalOrders}): super._();
  factory _SalesTrendPointResponseModel.fromJson(Map<String, dynamic> json) => _$SalesTrendPointResponseModelFromJson(json);

@override@JsonKey(name: 'period_start') final  String periodStart;
@override@JsonKey(name: 'total_sales') final  num totalSales;
@override@JsonKey(name: 'total_orders') final  int totalOrders;

/// Create a copy of SalesTrendPointResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesTrendPointResponseModelCopyWith<_SalesTrendPointResponseModel> get copyWith => __$SalesTrendPointResponseModelCopyWithImpl<_SalesTrendPointResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalesTrendPointResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesTrendPointResponseModel&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,periodStart,totalSales,totalOrders);

@override
String toString() {
  return 'SalesTrendPointResponseModel(periodStart: $periodStart, totalSales: $totalSales, totalOrders: $totalOrders)';
}


}

/// @nodoc
abstract mixin class _$SalesTrendPointResponseModelCopyWith<$Res> implements $SalesTrendPointResponseModelCopyWith<$Res> {
  factory _$SalesTrendPointResponseModelCopyWith(_SalesTrendPointResponseModel value, $Res Function(_SalesTrendPointResponseModel) _then) = __$SalesTrendPointResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'period_start') String periodStart,@JsonKey(name: 'total_sales') num totalSales,@JsonKey(name: 'total_orders') int totalOrders
});




}
/// @nodoc
class __$SalesTrendPointResponseModelCopyWithImpl<$Res>
    implements _$SalesTrendPointResponseModelCopyWith<$Res> {
  __$SalesTrendPointResponseModelCopyWithImpl(this._self, this._then);

  final _SalesTrendPointResponseModel _self;
  final $Res Function(_SalesTrendPointResponseModel) _then;

/// Create a copy of SalesTrendPointResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? periodStart = null,Object? totalSales = null,Object? totalOrders = null,}) {
  return _then(_SalesTrendPointResponseModel(
periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as num,totalOrders: null == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OrderItemResponseModel {

 String get id;@JsonKey(name: 'menu_item_id') String? get menuItemId;@JsonKey(name: 'item_name') String get itemName; int get quantity;@JsonKey(name: 'unit_price') num get unitPrice;@JsonKey(name: 'unit_cost') num? get unitCost;
/// Create a copy of OrderItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemResponseModelCopyWith<OrderItemResponseModel> get copyWith => _$OrderItemResponseModelCopyWithImpl<OrderItemResponseModel>(this as OrderItemResponseModel, _$identity);

  /// Serializes this OrderItemResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.menuItemId, menuItemId) || other.menuItemId == menuItemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.unitCost, unitCost) || other.unitCost == unitCost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,menuItemId,itemName,quantity,unitPrice,unitCost);

@override
String toString() {
  return 'OrderItemResponseModel(id: $id, menuItemId: $menuItemId, itemName: $itemName, quantity: $quantity, unitPrice: $unitPrice, unitCost: $unitCost)';
}


}

/// @nodoc
abstract mixin class $OrderItemResponseModelCopyWith<$Res>  {
  factory $OrderItemResponseModelCopyWith(OrderItemResponseModel value, $Res Function(OrderItemResponseModel) _then) = _$OrderItemResponseModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'menu_item_id') String? menuItemId,@JsonKey(name: 'item_name') String itemName, int quantity,@JsonKey(name: 'unit_price') num unitPrice,@JsonKey(name: 'unit_cost') num? unitCost
});




}
/// @nodoc
class _$OrderItemResponseModelCopyWithImpl<$Res>
    implements $OrderItemResponseModelCopyWith<$Res> {
  _$OrderItemResponseModelCopyWithImpl(this._self, this._then);

  final OrderItemResponseModel _self;
  final $Res Function(OrderItemResponseModel) _then;

/// Create a copy of OrderItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? menuItemId = freezed,Object? itemName = null,Object? quantity = null,Object? unitPrice = null,Object? unitCost = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,menuItemId: freezed == menuItemId ? _self.menuItemId : menuItemId // ignore: cast_nullable_to_non_nullable
as String?,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as num,unitCost: freezed == unitCost ? _self.unitCost : unitCost // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItemResponseModel].
extension OrderItemResponseModelPatterns on OrderItemResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'menu_item_id')  String? menuItemId, @JsonKey(name: 'item_name')  String itemName,  int quantity, @JsonKey(name: 'unit_price')  num unitPrice, @JsonKey(name: 'unit_cost')  num? unitCost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemResponseModel() when $default != null:
return $default(_that.id,_that.menuItemId,_that.itemName,_that.quantity,_that.unitPrice,_that.unitCost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'menu_item_id')  String? menuItemId, @JsonKey(name: 'item_name')  String itemName,  int quantity, @JsonKey(name: 'unit_price')  num unitPrice, @JsonKey(name: 'unit_cost')  num? unitCost)  $default,) {final _that = this;
switch (_that) {
case _OrderItemResponseModel():
return $default(_that.id,_that.menuItemId,_that.itemName,_that.quantity,_that.unitPrice,_that.unitCost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'menu_item_id')  String? menuItemId, @JsonKey(name: 'item_name')  String itemName,  int quantity, @JsonKey(name: 'unit_price')  num unitPrice, @JsonKey(name: 'unit_cost')  num? unitCost)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemResponseModel() when $default != null:
return $default(_that.id,_that.menuItemId,_that.itemName,_that.quantity,_that.unitPrice,_that.unitCost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemResponseModel extends OrderItemResponseModel {
  const _OrderItemResponseModel({required this.id, @JsonKey(name: 'menu_item_id') this.menuItemId, @JsonKey(name: 'item_name') required this.itemName, required this.quantity, @JsonKey(name: 'unit_price') required this.unitPrice, @JsonKey(name: 'unit_cost') this.unitCost}): super._();
  factory _OrderItemResponseModel.fromJson(Map<String, dynamic> json) => _$OrderItemResponseModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'menu_item_id') final  String? menuItemId;
@override@JsonKey(name: 'item_name') final  String itemName;
@override final  int quantity;
@override@JsonKey(name: 'unit_price') final  num unitPrice;
@override@JsonKey(name: 'unit_cost') final  num? unitCost;

/// Create a copy of OrderItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemResponseModelCopyWith<_OrderItemResponseModel> get copyWith => __$OrderItemResponseModelCopyWithImpl<_OrderItemResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.menuItemId, menuItemId) || other.menuItemId == menuItemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.unitCost, unitCost) || other.unitCost == unitCost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,menuItemId,itemName,quantity,unitPrice,unitCost);

@override
String toString() {
  return 'OrderItemResponseModel(id: $id, menuItemId: $menuItemId, itemName: $itemName, quantity: $quantity, unitPrice: $unitPrice, unitCost: $unitCost)';
}


}

/// @nodoc
abstract mixin class _$OrderItemResponseModelCopyWith<$Res> implements $OrderItemResponseModelCopyWith<$Res> {
  factory _$OrderItemResponseModelCopyWith(_OrderItemResponseModel value, $Res Function(_OrderItemResponseModel) _then) = __$OrderItemResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'menu_item_id') String? menuItemId,@JsonKey(name: 'item_name') String itemName, int quantity,@JsonKey(name: 'unit_price') num unitPrice,@JsonKey(name: 'unit_cost') num? unitCost
});




}
/// @nodoc
class __$OrderItemResponseModelCopyWithImpl<$Res>
    implements _$OrderItemResponseModelCopyWith<$Res> {
  __$OrderItemResponseModelCopyWithImpl(this._self, this._then);

  final _OrderItemResponseModel _self;
  final $Res Function(_OrderItemResponseModel) _then;

/// Create a copy of OrderItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? menuItemId = freezed,Object? itemName = null,Object? quantity = null,Object? unitPrice = null,Object? unitCost = freezed,}) {
  return _then(_OrderItemResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,menuItemId: freezed == menuItemId ? _self.menuItemId : menuItemId // ignore: cast_nullable_to_non_nullable
as String?,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as num,unitCost: freezed == unitCost ? _self.unitCost : unitCost // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$OrderResponseModel {

 String get id;@JsonKey(name: 'order_number') int get orderNumber;@JsonKey(name: 'local_ordered_at') String get localOrderedAt; String get channel;@JsonKey(name: 'discount_amount') num get discountAmount; String? get notes; List<OrderItemResponseModel> get items;
/// Create a copy of OrderResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderResponseModelCopyWith<OrderResponseModel> get copyWith => _$OrderResponseModelCopyWithImpl<OrderResponseModel>(this as OrderResponseModel, _$identity);

  /// Serializes this OrderResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.localOrderedAt, localOrderedAt) || other.localOrderedAt == localOrderedAt)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderNumber,localOrderedAt,channel,discountAmount,notes,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'OrderResponseModel(id: $id, orderNumber: $orderNumber, localOrderedAt: $localOrderedAt, channel: $channel, discountAmount: $discountAmount, notes: $notes, items: $items)';
}


}

/// @nodoc
abstract mixin class $OrderResponseModelCopyWith<$Res>  {
  factory $OrderResponseModelCopyWith(OrderResponseModel value, $Res Function(OrderResponseModel) _then) = _$OrderResponseModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'order_number') int orderNumber,@JsonKey(name: 'local_ordered_at') String localOrderedAt, String channel,@JsonKey(name: 'discount_amount') num discountAmount, String? notes, List<OrderItemResponseModel> items
});




}
/// @nodoc
class _$OrderResponseModelCopyWithImpl<$Res>
    implements $OrderResponseModelCopyWith<$Res> {
  _$OrderResponseModelCopyWithImpl(this._self, this._then);

  final OrderResponseModel _self;
  final $Res Function(OrderResponseModel) _then;

/// Create a copy of OrderResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orderNumber = null,Object? localOrderedAt = null,Object? channel = null,Object? discountAmount = null,Object? notes = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as int,localOrderedAt: null == localOrderedAt ? _self.localOrderedAt : localOrderedAt // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as num,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemResponseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderResponseModel].
extension OrderResponseModelPatterns on OrderResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'order_number')  int orderNumber, @JsonKey(name: 'local_ordered_at')  String localOrderedAt,  String channel, @JsonKey(name: 'discount_amount')  num discountAmount,  String? notes,  List<OrderItemResponseModel> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderResponseModel() when $default != null:
return $default(_that.id,_that.orderNumber,_that.localOrderedAt,_that.channel,_that.discountAmount,_that.notes,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'order_number')  int orderNumber, @JsonKey(name: 'local_ordered_at')  String localOrderedAt,  String channel, @JsonKey(name: 'discount_amount')  num discountAmount,  String? notes,  List<OrderItemResponseModel> items)  $default,) {final _that = this;
switch (_that) {
case _OrderResponseModel():
return $default(_that.id,_that.orderNumber,_that.localOrderedAt,_that.channel,_that.discountAmount,_that.notes,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'order_number')  int orderNumber, @JsonKey(name: 'local_ordered_at')  String localOrderedAt,  String channel, @JsonKey(name: 'discount_amount')  num discountAmount,  String? notes,  List<OrderItemResponseModel> items)?  $default,) {final _that = this;
switch (_that) {
case _OrderResponseModel() when $default != null:
return $default(_that.id,_that.orderNumber,_that.localOrderedAt,_that.channel,_that.discountAmount,_that.notes,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderResponseModel extends OrderResponseModel {
  const _OrderResponseModel({required this.id, @JsonKey(name: 'order_number') required this.orderNumber, @JsonKey(name: 'local_ordered_at') required this.localOrderedAt, required this.channel, @JsonKey(name: 'discount_amount') required this.discountAmount, this.notes, final  List<OrderItemResponseModel> items = const <OrderItemResponseModel>[]}): _items = items,super._();
  factory _OrderResponseModel.fromJson(Map<String, dynamic> json) => _$OrderResponseModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'order_number') final  int orderNumber;
@override@JsonKey(name: 'local_ordered_at') final  String localOrderedAt;
@override final  String channel;
@override@JsonKey(name: 'discount_amount') final  num discountAmount;
@override final  String? notes;
 final  List<OrderItemResponseModel> _items;
@override@JsonKey() List<OrderItemResponseModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OrderResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderResponseModelCopyWith<_OrderResponseModel> get copyWith => __$OrderResponseModelCopyWithImpl<_OrderResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.localOrderedAt, localOrderedAt) || other.localOrderedAt == localOrderedAt)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderNumber,localOrderedAt,channel,discountAmount,notes,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'OrderResponseModel(id: $id, orderNumber: $orderNumber, localOrderedAt: $localOrderedAt, channel: $channel, discountAmount: $discountAmount, notes: $notes, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OrderResponseModelCopyWith<$Res> implements $OrderResponseModelCopyWith<$Res> {
  factory _$OrderResponseModelCopyWith(_OrderResponseModel value, $Res Function(_OrderResponseModel) _then) = __$OrderResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'order_number') int orderNumber,@JsonKey(name: 'local_ordered_at') String localOrderedAt, String channel,@JsonKey(name: 'discount_amount') num discountAmount, String? notes, List<OrderItemResponseModel> items
});




}
/// @nodoc
class __$OrderResponseModelCopyWithImpl<$Res>
    implements _$OrderResponseModelCopyWith<$Res> {
  __$OrderResponseModelCopyWithImpl(this._self, this._then);

  final _OrderResponseModel _self;
  final $Res Function(_OrderResponseModel) _then;

/// Create a copy of OrderResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orderNumber = null,Object? localOrderedAt = null,Object? channel = null,Object? discountAmount = null,Object? notes = freezed,Object? items = null,}) {
  return _then(_OrderResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as int,localOrderedAt: null == localOrderedAt ? _self.localOrderedAt : localOrderedAt // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as num,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemResponseModel>,
  ));
}


}


/// @nodoc
mixin _$SellableItemResponseModel {

 String get id; String get name;@JsonKey(name: 'selling_price') num get sellingPrice;@JsonKey(name: 'cost_price') num? get costPrice;@JsonKey(name: 'menu_categories', readValue: _categoryName) String? get categoryName;
/// Create a copy of SellableItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SellableItemResponseModelCopyWith<SellableItemResponseModel> get copyWith => _$SellableItemResponseModelCopyWithImpl<SellableItemResponseModel>(this as SellableItemResponseModel, _$identity);

  /// Serializes this SellableItemResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SellableItemResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,sellingPrice,costPrice,categoryName);

@override
String toString() {
  return 'SellableItemResponseModel(id: $id, name: $name, sellingPrice: $sellingPrice, costPrice: $costPrice, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class $SellableItemResponseModelCopyWith<$Res>  {
  factory $SellableItemResponseModelCopyWith(SellableItemResponseModel value, $Res Function(SellableItemResponseModel) _then) = _$SellableItemResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'selling_price') num sellingPrice,@JsonKey(name: 'cost_price') num? costPrice,@JsonKey(name: 'menu_categories', readValue: _categoryName) String? categoryName
});




}
/// @nodoc
class _$SellableItemResponseModelCopyWithImpl<$Res>
    implements $SellableItemResponseModelCopyWith<$Res> {
  _$SellableItemResponseModelCopyWithImpl(this._self, this._then);

  final SellableItemResponseModel _self;
  final $Res Function(SellableItemResponseModel) _then;

/// Create a copy of SellableItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sellingPrice = null,Object? costPrice = freezed,Object? categoryName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as num,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as num?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SellableItemResponseModel].
extension SellableItemResponseModelPatterns on SellableItemResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SellableItemResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SellableItemResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SellableItemResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _SellableItemResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SellableItemResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _SellableItemResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'cost_price')  num? costPrice, @JsonKey(name: 'menu_categories', readValue: _categoryName)  String? categoryName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SellableItemResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.sellingPrice,_that.costPrice,_that.categoryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'cost_price')  num? costPrice, @JsonKey(name: 'menu_categories', readValue: _categoryName)  String? categoryName)  $default,) {final _that = this;
switch (_that) {
case _SellableItemResponseModel():
return $default(_that.id,_that.name,_that.sellingPrice,_that.costPrice,_that.categoryName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'cost_price')  num? costPrice, @JsonKey(name: 'menu_categories', readValue: _categoryName)  String? categoryName)?  $default,) {final _that = this;
switch (_that) {
case _SellableItemResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.sellingPrice,_that.costPrice,_that.categoryName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SellableItemResponseModel extends SellableItemResponseModel {
  const _SellableItemResponseModel({required this.id, required this.name, @JsonKey(name: 'selling_price') required this.sellingPrice, @JsonKey(name: 'cost_price') this.costPrice, @JsonKey(name: 'menu_categories', readValue: _categoryName) this.categoryName}): super._();
  factory _SellableItemResponseModel.fromJson(Map<String, dynamic> json) => _$SellableItemResponseModelFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'selling_price') final  num sellingPrice;
@override@JsonKey(name: 'cost_price') final  num? costPrice;
@override@JsonKey(name: 'menu_categories', readValue: _categoryName) final  String? categoryName;

/// Create a copy of SellableItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SellableItemResponseModelCopyWith<_SellableItemResponseModel> get copyWith => __$SellableItemResponseModelCopyWithImpl<_SellableItemResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SellableItemResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SellableItemResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,sellingPrice,costPrice,categoryName);

@override
String toString() {
  return 'SellableItemResponseModel(id: $id, name: $name, sellingPrice: $sellingPrice, costPrice: $costPrice, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class _$SellableItemResponseModelCopyWith<$Res> implements $SellableItemResponseModelCopyWith<$Res> {
  factory _$SellableItemResponseModelCopyWith(_SellableItemResponseModel value, $Res Function(_SellableItemResponseModel) _then) = __$SellableItemResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'selling_price') num sellingPrice,@JsonKey(name: 'cost_price') num? costPrice,@JsonKey(name: 'menu_categories', readValue: _categoryName) String? categoryName
});




}
/// @nodoc
class __$SellableItemResponseModelCopyWithImpl<$Res>
    implements _$SellableItemResponseModelCopyWith<$Res> {
  __$SellableItemResponseModelCopyWithImpl(this._self, this._then);

  final _SellableItemResponseModel _self;
  final $Res Function(_SellableItemResponseModel) _then;

/// Create a copy of SellableItemResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sellingPrice = null,Object? costPrice = freezed,Object? categoryName = freezed,}) {
  return _then(_SellableItemResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as num,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as num?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TopDishResponseModel {

@JsonKey(name: 'item_id') String get itemId;@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'image_thumb_url') String? get imageThumbUrl;@JsonKey(name: 'units_sold') num get unitsSold; num get revenue;
/// Create a copy of TopDishResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopDishResponseModelCopyWith<TopDishResponseModel> get copyWith => _$TopDishResponseModelCopyWithImpl<TopDishResponseModel>(this as TopDishResponseModel, _$identity);

  /// Serializes this TopDishResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopDishResponseModel&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageThumbUrl, imageThumbUrl) || other.imageThumbUrl == imageThumbUrl)&&(identical(other.unitsSold, unitsSold) || other.unitsSold == unitsSold)&&(identical(other.revenue, revenue) || other.revenue == revenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,itemName,imageUrl,imageThumbUrl,unitsSold,revenue);

@override
String toString() {
  return 'TopDishResponseModel(itemId: $itemId, itemName: $itemName, imageUrl: $imageUrl, imageThumbUrl: $imageThumbUrl, unitsSold: $unitsSold, revenue: $revenue)';
}


}

/// @nodoc
abstract mixin class $TopDishResponseModelCopyWith<$Res>  {
  factory $TopDishResponseModelCopyWith(TopDishResponseModel value, $Res Function(TopDishResponseModel) _then) = _$TopDishResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_id') String itemId,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'image_thumb_url') String? imageThumbUrl,@JsonKey(name: 'units_sold') num unitsSold, num revenue
});




}
/// @nodoc
class _$TopDishResponseModelCopyWithImpl<$Res>
    implements $TopDishResponseModelCopyWith<$Res> {
  _$TopDishResponseModelCopyWithImpl(this._self, this._then);

  final TopDishResponseModel _self;
  final $Res Function(TopDishResponseModel) _then;

/// Create a copy of TopDishResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? itemName = null,Object? imageUrl = freezed,Object? imageThumbUrl = freezed,Object? unitsSold = null,Object? revenue = null,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageThumbUrl: freezed == imageThumbUrl ? _self.imageThumbUrl : imageThumbUrl // ignore: cast_nullable_to_non_nullable
as String?,unitsSold: null == unitsSold ? _self.unitsSold : unitsSold // ignore: cast_nullable_to_non_nullable
as num,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [TopDishResponseModel].
extension TopDishResponseModelPatterns on TopDishResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopDishResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopDishResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopDishResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _TopDishResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopDishResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _TopDishResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'units_sold')  num unitsSold,  num revenue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopDishResponseModel() when $default != null:
return $default(_that.itemId,_that.itemName,_that.imageUrl,_that.imageThumbUrl,_that.unitsSold,_that.revenue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'units_sold')  num unitsSold,  num revenue)  $default,) {final _that = this;
switch (_that) {
case _TopDishResponseModel():
return $default(_that.itemId,_that.itemName,_that.imageUrl,_that.imageThumbUrl,_that.unitsSold,_that.revenue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'units_sold')  num unitsSold,  num revenue)?  $default,) {final _that = this;
switch (_that) {
case _TopDishResponseModel() when $default != null:
return $default(_that.itemId,_that.itemName,_that.imageUrl,_that.imageThumbUrl,_that.unitsSold,_that.revenue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopDishResponseModel extends TopDishResponseModel {
  const _TopDishResponseModel({@JsonKey(name: 'item_id') required this.itemId, @JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'image_thumb_url') this.imageThumbUrl, @JsonKey(name: 'units_sold') this.unitsSold = 0, this.revenue = 0}): super._();
  factory _TopDishResponseModel.fromJson(Map<String, dynamic> json) => _$TopDishResponseModelFromJson(json);

@override@JsonKey(name: 'item_id') final  String itemId;
@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'image_thumb_url') final  String? imageThumbUrl;
@override@JsonKey(name: 'units_sold') final  num unitsSold;
@override@JsonKey() final  num revenue;

/// Create a copy of TopDishResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopDishResponseModelCopyWith<_TopDishResponseModel> get copyWith => __$TopDishResponseModelCopyWithImpl<_TopDishResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopDishResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopDishResponseModel&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageThumbUrl, imageThumbUrl) || other.imageThumbUrl == imageThumbUrl)&&(identical(other.unitsSold, unitsSold) || other.unitsSold == unitsSold)&&(identical(other.revenue, revenue) || other.revenue == revenue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,itemName,imageUrl,imageThumbUrl,unitsSold,revenue);

@override
String toString() {
  return 'TopDishResponseModel(itemId: $itemId, itemName: $itemName, imageUrl: $imageUrl, imageThumbUrl: $imageThumbUrl, unitsSold: $unitsSold, revenue: $revenue)';
}


}

/// @nodoc
abstract mixin class _$TopDishResponseModelCopyWith<$Res> implements $TopDishResponseModelCopyWith<$Res> {
  factory _$TopDishResponseModelCopyWith(_TopDishResponseModel value, $Res Function(_TopDishResponseModel) _then) = __$TopDishResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_id') String itemId,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'image_thumb_url') String? imageThumbUrl,@JsonKey(name: 'units_sold') num unitsSold, num revenue
});




}
/// @nodoc
class __$TopDishResponseModelCopyWithImpl<$Res>
    implements _$TopDishResponseModelCopyWith<$Res> {
  __$TopDishResponseModelCopyWithImpl(this._self, this._then);

  final _TopDishResponseModel _self;
  final $Res Function(_TopDishResponseModel) _then;

/// Create a copy of TopDishResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,Object? imageUrl = freezed,Object? imageThumbUrl = freezed,Object? unitsSold = null,Object? revenue = null,}) {
  return _then(_TopDishResponseModel(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageThumbUrl: freezed == imageThumbUrl ? _self.imageThumbUrl : imageThumbUrl // ignore: cast_nullable_to_non_nullable
as String?,unitsSold: null == unitsSold ? _self.unitsSold : unitsSold // ignore: cast_nullable_to_non_nullable
as num,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

// dart format on
