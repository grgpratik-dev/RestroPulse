// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_restaurant_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateRestaurantState {

 bool get loading; bool get success; String? get restaurantId; String? get message;/// Chosen at setup and locked afterwards: changing either later would
/// relabel or re-slice every past record.
 String? get currencyCode; String? get timezone;/// What the pickers offer. The chosen country's currencies come first.
 List<String> get currencies; List<String> get timezones;
/// Create a copy of CreateRestaurantState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateRestaurantStateCopyWith<CreateRestaurantState> get copyWith => _$CreateRestaurantStateCopyWithImpl<CreateRestaurantState>(this as CreateRestaurantState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateRestaurantState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.success, success) || other.success == success)&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.message, message) || other.message == message)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other.currencies, currencies)&&const DeepCollectionEquality().equals(other.timezones, timezones));
}


@override
int get hashCode => Object.hash(runtimeType,loading,success,restaurantId,message,currencyCode,timezone,const DeepCollectionEquality().hash(currencies),const DeepCollectionEquality().hash(timezones));

@override
String toString() {
  return 'CreateRestaurantState(loading: $loading, success: $success, restaurantId: $restaurantId, message: $message, currencyCode: $currencyCode, timezone: $timezone, currencies: $currencies, timezones: $timezones)';
}


}

/// @nodoc
abstract mixin class $CreateRestaurantStateCopyWith<$Res>  {
  factory $CreateRestaurantStateCopyWith(CreateRestaurantState value, $Res Function(CreateRestaurantState) _then) = _$CreateRestaurantStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool success, String? restaurantId, String? message, String? currencyCode, String? timezone, List<String> currencies, List<String> timezones
});




}
/// @nodoc
class _$CreateRestaurantStateCopyWithImpl<$Res>
    implements $CreateRestaurantStateCopyWith<$Res> {
  _$CreateRestaurantStateCopyWithImpl(this._self, this._then);

  final CreateRestaurantState _self;
  final $Res Function(CreateRestaurantState) _then;

/// Create a copy of CreateRestaurantState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? success = null,Object? restaurantId = freezed,Object? message = freezed,Object? currencyCode = freezed,Object? timezone = freezed,Object? currencies = null,Object? timezones = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,restaurantId: freezed == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,currencies: null == currencies ? _self.currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<String>,timezones: null == timezones ? _self.timezones : timezones // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateRestaurantState].
extension CreateRestaurantStatePatterns on CreateRestaurantState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateRestaurantState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateRestaurantState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateRestaurantState value)  $default,){
final _that = this;
switch (_that) {
case _CreateRestaurantState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateRestaurantState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateRestaurantState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool success,  String? restaurantId,  String? message,  String? currencyCode,  String? timezone,  List<String> currencies,  List<String> timezones)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateRestaurantState() when $default != null:
return $default(_that.loading,_that.success,_that.restaurantId,_that.message,_that.currencyCode,_that.timezone,_that.currencies,_that.timezones);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool success,  String? restaurantId,  String? message,  String? currencyCode,  String? timezone,  List<String> currencies,  List<String> timezones)  $default,) {final _that = this;
switch (_that) {
case _CreateRestaurantState():
return $default(_that.loading,_that.success,_that.restaurantId,_that.message,_that.currencyCode,_that.timezone,_that.currencies,_that.timezones);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool success,  String? restaurantId,  String? message,  String? currencyCode,  String? timezone,  List<String> currencies,  List<String> timezones)?  $default,) {final _that = this;
switch (_that) {
case _CreateRestaurantState() when $default != null:
return $default(_that.loading,_that.success,_that.restaurantId,_that.message,_that.currencyCode,_that.timezone,_that.currencies,_that.timezones);case _:
  return null;

}
}

}

/// @nodoc


class _CreateRestaurantState implements CreateRestaurantState {
  const _CreateRestaurantState({this.loading = false, this.success = false, this.restaurantId, this.message, this.currencyCode, this.timezone, final  List<String> currencies = const <String>[], final  List<String> timezones = const <String>[]}): _currencies = currencies,_timezones = timezones;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool success;
@override final  String? restaurantId;
@override final  String? message;
/// Chosen at setup and locked afterwards: changing either later would
/// relabel or re-slice every past record.
@override final  String? currencyCode;
@override final  String? timezone;
/// What the pickers offer. The chosen country's currencies come first.
 final  List<String> _currencies;
/// What the pickers offer. The chosen country's currencies come first.
@override@JsonKey() List<String> get currencies {
  if (_currencies is EqualUnmodifiableListView) return _currencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currencies);
}

 final  List<String> _timezones;
@override@JsonKey() List<String> get timezones {
  if (_timezones is EqualUnmodifiableListView) return _timezones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timezones);
}


/// Create a copy of CreateRestaurantState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRestaurantStateCopyWith<_CreateRestaurantState> get copyWith => __$CreateRestaurantStateCopyWithImpl<_CreateRestaurantState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRestaurantState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.success, success) || other.success == success)&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.message, message) || other.message == message)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other._currencies, _currencies)&&const DeepCollectionEquality().equals(other._timezones, _timezones));
}


@override
int get hashCode => Object.hash(runtimeType,loading,success,restaurantId,message,currencyCode,timezone,const DeepCollectionEquality().hash(_currencies),const DeepCollectionEquality().hash(_timezones));

@override
String toString() {
  return 'CreateRestaurantState(loading: $loading, success: $success, restaurantId: $restaurantId, message: $message, currencyCode: $currencyCode, timezone: $timezone, currencies: $currencies, timezones: $timezones)';
}


}

/// @nodoc
abstract mixin class _$CreateRestaurantStateCopyWith<$Res> implements $CreateRestaurantStateCopyWith<$Res> {
  factory _$CreateRestaurantStateCopyWith(_CreateRestaurantState value, $Res Function(_CreateRestaurantState) _then) = __$CreateRestaurantStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool success, String? restaurantId, String? message, String? currencyCode, String? timezone, List<String> currencies, List<String> timezones
});




}
/// @nodoc
class __$CreateRestaurantStateCopyWithImpl<$Res>
    implements _$CreateRestaurantStateCopyWith<$Res> {
  __$CreateRestaurantStateCopyWithImpl(this._self, this._then);

  final _CreateRestaurantState _self;
  final $Res Function(_CreateRestaurantState) _then;

/// Create a copy of CreateRestaurantState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? success = null,Object? restaurantId = freezed,Object? message = freezed,Object? currencyCode = freezed,Object? timezone = freezed,Object? currencies = null,Object? timezones = null,}) {
  return _then(_CreateRestaurantState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,restaurantId: freezed == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,currencies: null == currencies ? _self._currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<String>,timezones: null == timezones ? _self._timezones : timezones // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
