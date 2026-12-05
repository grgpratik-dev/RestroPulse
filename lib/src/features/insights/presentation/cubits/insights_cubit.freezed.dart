// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insights_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InsightsState {

 InsightsStatus get status;/// The restaurant's current date (`RestaurantContextCubit`).
 DateTime get today; AppPeriod get period;/// Set when [period] is [AppPeriod.custom].
 DateTimeRange? get customRange; InsightsOverview? get overview; InsightsDrivers? get drivers;/// Always the last 7 days and today, whatever the period.
 PulseSnapshot? get pulse; String? get message;
/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsightsStateCopyWith<InsightsState> get copyWith => _$InsightsStateCopyWithImpl<InsightsState>(this as InsightsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsightsState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.drivers, drivers) || other.drivers == drivers)&&(identical(other.pulse, pulse) || other.pulse == pulse)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,overview,drivers,pulse,message);

@override
String toString() {
  return 'InsightsState(status: $status, today: $today, period: $period, customRange: $customRange, overview: $overview, drivers: $drivers, pulse: $pulse, message: $message)';
}


}

/// @nodoc
abstract mixin class $InsightsStateCopyWith<$Res>  {
  factory $InsightsStateCopyWith(InsightsState value, $Res Function(InsightsState) _then) = _$InsightsStateCopyWithImpl;
@useResult
$Res call({
 InsightsStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, InsightsOverview? overview, InsightsDrivers? drivers, PulseSnapshot? pulse, String? message
});




}
/// @nodoc
class _$InsightsStateCopyWithImpl<$Res>
    implements $InsightsStateCopyWith<$Res> {
  _$InsightsStateCopyWithImpl(this._self, this._then);

  final InsightsState _self;
  final $Res Function(InsightsState) _then;

/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? overview = freezed,Object? drivers = freezed,Object? pulse = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InsightsStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as InsightsOverview?,drivers: freezed == drivers ? _self.drivers : drivers // ignore: cast_nullable_to_non_nullable
as InsightsDrivers?,pulse: freezed == pulse ? _self.pulse : pulse // ignore: cast_nullable_to_non_nullable
as PulseSnapshot?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InsightsState].
extension InsightsStatePatterns on InsightsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InsightsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InsightsState value)  $default,){
final _that = this;
switch (_that) {
case _InsightsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InsightsState value)?  $default,){
final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InsightsStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  InsightsOverview? overview,  InsightsDrivers? drivers,  PulseSnapshot? pulse,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.overview,_that.drivers,_that.pulse,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InsightsStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  InsightsOverview? overview,  InsightsDrivers? drivers,  PulseSnapshot? pulse,  String? message)  $default,) {final _that = this;
switch (_that) {
case _InsightsState():
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.overview,_that.drivers,_that.pulse,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InsightsStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  InsightsOverview? overview,  InsightsDrivers? drivers,  PulseSnapshot? pulse,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _InsightsState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.overview,_that.drivers,_that.pulse,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _InsightsState extends InsightsState {
  const _InsightsState({this.status = InsightsStatus.initial, required this.today, this.period = AppPeriod.month, this.customRange, this.overview, this.drivers, this.pulse, this.message}): super._();
  

@override@JsonKey() final  InsightsStatus status;
/// The restaurant's current date (`RestaurantContextCubit`).
@override final  DateTime today;
@override@JsonKey() final  AppPeriod period;
/// Set when [period] is [AppPeriod.custom].
@override final  DateTimeRange? customRange;
@override final  InsightsOverview? overview;
@override final  InsightsDrivers? drivers;
/// Always the last 7 days and today, whatever the period.
@override final  PulseSnapshot? pulse;
@override final  String? message;

/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsightsStateCopyWith<_InsightsState> get copyWith => __$InsightsStateCopyWithImpl<_InsightsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsightsState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.drivers, drivers) || other.drivers == drivers)&&(identical(other.pulse, pulse) || other.pulse == pulse)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,overview,drivers,pulse,message);

@override
String toString() {
  return 'InsightsState(status: $status, today: $today, period: $period, customRange: $customRange, overview: $overview, drivers: $drivers, pulse: $pulse, message: $message)';
}


}

/// @nodoc
abstract mixin class _$InsightsStateCopyWith<$Res> implements $InsightsStateCopyWith<$Res> {
  factory _$InsightsStateCopyWith(_InsightsState value, $Res Function(_InsightsState) _then) = __$InsightsStateCopyWithImpl;
@override @useResult
$Res call({
 InsightsStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, InsightsOverview? overview, InsightsDrivers? drivers, PulseSnapshot? pulse, String? message
});




}
/// @nodoc
class __$InsightsStateCopyWithImpl<$Res>
    implements _$InsightsStateCopyWith<$Res> {
  __$InsightsStateCopyWithImpl(this._self, this._then);

  final _InsightsState _self;
  final $Res Function(_InsightsState) _then;

/// Create a copy of InsightsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? overview = freezed,Object? drivers = freezed,Object? pulse = freezed,Object? message = freezed,}) {
  return _then(_InsightsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InsightsStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as InsightsOverview?,drivers: freezed == drivers ? _self.drivers : drivers // ignore: cast_nullable_to_non_nullable
as InsightsDrivers?,pulse: freezed == pulse ? _self.pulse : pulse // ignore: cast_nullable_to_non_nullable
as PulseSnapshot?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
