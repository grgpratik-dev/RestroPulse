// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_context_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RestaurantContextState {

 RestaurantContextStatus get status; RestaurantContext? get context; String? get message;
/// Create a copy of RestaurantContextState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestaurantContextStateCopyWith<RestaurantContextState> get copyWith => _$RestaurantContextStateCopyWithImpl<RestaurantContextState>(this as RestaurantContextState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantContextState&&(identical(other.status, status) || other.status == status)&&(identical(other.context, context) || other.context == context)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,context,message);

@override
String toString() {
  return 'RestaurantContextState(status: $status, context: $context, message: $message)';
}


}

/// @nodoc
abstract mixin class $RestaurantContextStateCopyWith<$Res>  {
  factory $RestaurantContextStateCopyWith(RestaurantContextState value, $Res Function(RestaurantContextState) _then) = _$RestaurantContextStateCopyWithImpl;
@useResult
$Res call({
 RestaurantContextStatus status, RestaurantContext? context, String? message
});




}
/// @nodoc
class _$RestaurantContextStateCopyWithImpl<$Res>
    implements $RestaurantContextStateCopyWith<$Res> {
  _$RestaurantContextStateCopyWithImpl(this._self, this._then);

  final RestaurantContextState _self;
  final $Res Function(RestaurantContextState) _then;

/// Create a copy of RestaurantContextState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? context = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RestaurantContextStatus,context: freezed == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as RestaurantContext?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RestaurantContextState].
extension RestaurantContextStatePatterns on RestaurantContextState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestaurantContextState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantContextState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestaurantContextState value)  $default,){
final _that = this;
switch (_that) {
case _RestaurantContextState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestaurantContextState value)?  $default,){
final _that = this;
switch (_that) {
case _RestaurantContextState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RestaurantContextStatus status,  RestaurantContext? context,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantContextState() when $default != null:
return $default(_that.status,_that.context,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RestaurantContextStatus status,  RestaurantContext? context,  String? message)  $default,) {final _that = this;
switch (_that) {
case _RestaurantContextState():
return $default(_that.status,_that.context,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RestaurantContextStatus status,  RestaurantContext? context,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _RestaurantContextState() when $default != null:
return $default(_that.status,_that.context,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _RestaurantContextState extends RestaurantContextState {
  const _RestaurantContextState({this.status = RestaurantContextStatus.initial, this.context, this.message}): super._();
  

@override@JsonKey() final  RestaurantContextStatus status;
@override final  RestaurantContext? context;
@override final  String? message;

/// Create a copy of RestaurantContextState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantContextStateCopyWith<_RestaurantContextState> get copyWith => __$RestaurantContextStateCopyWithImpl<_RestaurantContextState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantContextState&&(identical(other.status, status) || other.status == status)&&(identical(other.context, context) || other.context == context)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,context,message);

@override
String toString() {
  return 'RestaurantContextState(status: $status, context: $context, message: $message)';
}


}

/// @nodoc
abstract mixin class _$RestaurantContextStateCopyWith<$Res> implements $RestaurantContextStateCopyWith<$Res> {
  factory _$RestaurantContextStateCopyWith(_RestaurantContextState value, $Res Function(_RestaurantContextState) _then) = __$RestaurantContextStateCopyWithImpl;
@override @useResult
$Res call({
 RestaurantContextStatus status, RestaurantContext? context, String? message
});




}
/// @nodoc
class __$RestaurantContextStateCopyWithImpl<$Res>
    implements _$RestaurantContextStateCopyWith<$Res> {
  __$RestaurantContextStateCopyWithImpl(this._self, this._then);

  final _RestaurantContextState _self;
  final $Res Function(_RestaurantContextState) _then;

/// Create a copy of RestaurantContextState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? context = freezed,Object? message = freezed,}) {
  return _then(_RestaurantContextState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RestaurantContextStatus,context: freezed == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as RestaurantContext?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
