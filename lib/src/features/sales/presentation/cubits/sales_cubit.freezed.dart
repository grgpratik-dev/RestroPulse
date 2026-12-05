// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SalesState {

 SalesStatus get status;/// The restaurant's current date (`RestaurantContextCubit`).
 DateTime get today; AppPeriod get period;/// Set when [period] is [AppPeriod.custom].
 DateTimeRange? get customRange; OrderChannel? get channel; SalesSummary? get summary; List<ChannelSales> get channels; List<SalesTrendPoint> get trend; List<SalesOrder> get orders;/// Today's best sellers; empty for any other period.
 List<TopDish> get topDishes; bool get ordersLoading; bool get hasMoreOrders; bool get loadingMore; String? get message;
/// Create a copy of SalesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesStateCopyWith<SalesState> get copyWith => _$SalesStateCopyWithImpl<SalesState>(this as SalesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.channels, channels)&&const DeepCollectionEquality().equals(other.trend, trend)&&const DeepCollectionEquality().equals(other.orders, orders)&&const DeepCollectionEquality().equals(other.topDishes, topDishes)&&(identical(other.ordersLoading, ordersLoading) || other.ordersLoading == ordersLoading)&&(identical(other.hasMoreOrders, hasMoreOrders) || other.hasMoreOrders == hasMoreOrders)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,channel,summary,const DeepCollectionEquality().hash(channels),const DeepCollectionEquality().hash(trend),const DeepCollectionEquality().hash(orders),const DeepCollectionEquality().hash(topDishes),ordersLoading,hasMoreOrders,loadingMore,message);

@override
String toString() {
  return 'SalesState(status: $status, today: $today, period: $period, customRange: $customRange, channel: $channel, summary: $summary, channels: $channels, trend: $trend, orders: $orders, topDishes: $topDishes, ordersLoading: $ordersLoading, hasMoreOrders: $hasMoreOrders, loadingMore: $loadingMore, message: $message)';
}


}

/// @nodoc
abstract mixin class $SalesStateCopyWith<$Res>  {
  factory $SalesStateCopyWith(SalesState value, $Res Function(SalesState) _then) = _$SalesStateCopyWithImpl;
@useResult
$Res call({
 SalesStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, OrderChannel? channel, SalesSummary? summary, List<ChannelSales> channels, List<SalesTrendPoint> trend, List<SalesOrder> orders, List<TopDish> topDishes, bool ordersLoading, bool hasMoreOrders, bool loadingMore, String? message
});




}
/// @nodoc
class _$SalesStateCopyWithImpl<$Res>
    implements $SalesStateCopyWith<$Res> {
  _$SalesStateCopyWithImpl(this._self, this._then);

  final SalesState _self;
  final $Res Function(SalesState) _then;

/// Create a copy of SalesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? channel = freezed,Object? summary = freezed,Object? channels = null,Object? trend = null,Object? orders = null,Object? topDishes = null,Object? ordersLoading = null,Object? hasMoreOrders = null,Object? loadingMore = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SalesStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as OrderChannel?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SalesSummary?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<ChannelSales>,trend: null == trend ? _self.trend : trend // ignore: cast_nullable_to_non_nullable
as List<SalesTrendPoint>,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<SalesOrder>,topDishes: null == topDishes ? _self.topDishes : topDishes // ignore: cast_nullable_to_non_nullable
as List<TopDish>,ordersLoading: null == ordersLoading ? _self.ordersLoading : ordersLoading // ignore: cast_nullable_to_non_nullable
as bool,hasMoreOrders: null == hasMoreOrders ? _self.hasMoreOrders : hasMoreOrders // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesState].
extension SalesStatePatterns on SalesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesState value)  $default,){
final _that = this;
switch (_that) {
case _SalesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesState value)?  $default,){
final _that = this;
switch (_that) {
case _SalesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SalesStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  OrderChannel? channel,  SalesSummary? summary,  List<ChannelSales> channels,  List<SalesTrendPoint> trend,  List<SalesOrder> orders,  List<TopDish> topDishes,  bool ordersLoading,  bool hasMoreOrders,  bool loadingMore,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.channel,_that.summary,_that.channels,_that.trend,_that.orders,_that.topDishes,_that.ordersLoading,_that.hasMoreOrders,_that.loadingMore,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SalesStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  OrderChannel? channel,  SalesSummary? summary,  List<ChannelSales> channels,  List<SalesTrendPoint> trend,  List<SalesOrder> orders,  List<TopDish> topDishes,  bool ordersLoading,  bool hasMoreOrders,  bool loadingMore,  String? message)  $default,) {final _that = this;
switch (_that) {
case _SalesState():
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.channel,_that.summary,_that.channels,_that.trend,_that.orders,_that.topDishes,_that.ordersLoading,_that.hasMoreOrders,_that.loadingMore,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SalesStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  OrderChannel? channel,  SalesSummary? summary,  List<ChannelSales> channels,  List<SalesTrendPoint> trend,  List<SalesOrder> orders,  List<TopDish> topDishes,  bool ordersLoading,  bool hasMoreOrders,  bool loadingMore,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _SalesState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.channel,_that.summary,_that.channels,_that.trend,_that.orders,_that.topDishes,_that.ordersLoading,_that.hasMoreOrders,_that.loadingMore,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _SalesState extends SalesState {
  const _SalesState({this.status = SalesStatus.initial, required this.today, this.period = AppPeriod.today, this.customRange, this.channel, this.summary, final  List<ChannelSales> channels = const <ChannelSales>[], final  List<SalesTrendPoint> trend = const <SalesTrendPoint>[], final  List<SalesOrder> orders = const <SalesOrder>[], final  List<TopDish> topDishes = const <TopDish>[], this.ordersLoading = false, this.hasMoreOrders = false, this.loadingMore = false, this.message}): _channels = channels,_trend = trend,_orders = orders,_topDishes = topDishes,super._();
  

@override@JsonKey() final  SalesStatus status;
/// The restaurant's current date (`RestaurantContextCubit`).
@override final  DateTime today;
@override@JsonKey() final  AppPeriod period;
/// Set when [period] is [AppPeriod.custom].
@override final  DateTimeRange? customRange;
@override final  OrderChannel? channel;
@override final  SalesSummary? summary;
 final  List<ChannelSales> _channels;
@override@JsonKey() List<ChannelSales> get channels {
  if (_channels is EqualUnmodifiableListView) return _channels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_channels);
}

 final  List<SalesTrendPoint> _trend;
@override@JsonKey() List<SalesTrendPoint> get trend {
  if (_trend is EqualUnmodifiableListView) return _trend;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trend);
}

 final  List<SalesOrder> _orders;
@override@JsonKey() List<SalesOrder> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

/// Today's best sellers; empty for any other period.
 final  List<TopDish> _topDishes;
/// Today's best sellers; empty for any other period.
@override@JsonKey() List<TopDish> get topDishes {
  if (_topDishes is EqualUnmodifiableListView) return _topDishes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topDishes);
}

@override@JsonKey() final  bool ordersLoading;
@override@JsonKey() final  bool hasMoreOrders;
@override@JsonKey() final  bool loadingMore;
@override final  String? message;

/// Create a copy of SalesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesStateCopyWith<_SalesState> get copyWith => __$SalesStateCopyWithImpl<_SalesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._channels, _channels)&&const DeepCollectionEquality().equals(other._trend, _trend)&&const DeepCollectionEquality().equals(other._orders, _orders)&&const DeepCollectionEquality().equals(other._topDishes, _topDishes)&&(identical(other.ordersLoading, ordersLoading) || other.ordersLoading == ordersLoading)&&(identical(other.hasMoreOrders, hasMoreOrders) || other.hasMoreOrders == hasMoreOrders)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,channel,summary,const DeepCollectionEquality().hash(_channels),const DeepCollectionEquality().hash(_trend),const DeepCollectionEquality().hash(_orders),const DeepCollectionEquality().hash(_topDishes),ordersLoading,hasMoreOrders,loadingMore,message);

@override
String toString() {
  return 'SalesState(status: $status, today: $today, period: $period, customRange: $customRange, channel: $channel, summary: $summary, channels: $channels, trend: $trend, orders: $orders, topDishes: $topDishes, ordersLoading: $ordersLoading, hasMoreOrders: $hasMoreOrders, loadingMore: $loadingMore, message: $message)';
}


}

/// @nodoc
abstract mixin class _$SalesStateCopyWith<$Res> implements $SalesStateCopyWith<$Res> {
  factory _$SalesStateCopyWith(_SalesState value, $Res Function(_SalesState) _then) = __$SalesStateCopyWithImpl;
@override @useResult
$Res call({
 SalesStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, OrderChannel? channel, SalesSummary? summary, List<ChannelSales> channels, List<SalesTrendPoint> trend, List<SalesOrder> orders, List<TopDish> topDishes, bool ordersLoading, bool hasMoreOrders, bool loadingMore, String? message
});




}
/// @nodoc
class __$SalesStateCopyWithImpl<$Res>
    implements _$SalesStateCopyWith<$Res> {
  __$SalesStateCopyWithImpl(this._self, this._then);

  final _SalesState _self;
  final $Res Function(_SalesState) _then;

/// Create a copy of SalesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? channel = freezed,Object? summary = freezed,Object? channels = null,Object? trend = null,Object? orders = null,Object? topDishes = null,Object? ordersLoading = null,Object? hasMoreOrders = null,Object? loadingMore = null,Object? message = freezed,}) {
  return _then(_SalesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SalesStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as OrderChannel?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SalesSummary?,channels: null == channels ? _self._channels : channels // ignore: cast_nullable_to_non_nullable
as List<ChannelSales>,trend: null == trend ? _self._trend : trend // ignore: cast_nullable_to_non_nullable
as List<SalesTrendPoint>,orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<SalesOrder>,topDishes: null == topDishes ? _self._topDishes : topDishes // ignore: cast_nullable_to_non_nullable
as List<TopDish>,ordersLoading: null == ordersLoading ? _self.ordersLoading : ordersLoading // ignore: cast_nullable_to_non_nullable
as bool,hasMoreOrders: null == hasMoreOrders ? _self.hasMoreOrders : hasMoreOrders // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
