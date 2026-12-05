// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_restaurant_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditRestaurantState {

 ProfileFormLoad get load; RestaurantDetails? get details; ProfileFormAction get action; String? get message;
/// Create a copy of EditRestaurantState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditRestaurantStateCopyWith<EditRestaurantState> get copyWith => _$EditRestaurantStateCopyWithImpl<EditRestaurantState>(this as EditRestaurantState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditRestaurantState&&(identical(other.load, load) || other.load == load)&&(identical(other.details, details) || other.details == details)&&(identical(other.action, action) || other.action == action)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,load,details,action,message);

@override
String toString() {
  return 'EditRestaurantState(load: $load, details: $details, action: $action, message: $message)';
}


}

/// @nodoc
abstract mixin class $EditRestaurantStateCopyWith<$Res>  {
  factory $EditRestaurantStateCopyWith(EditRestaurantState value, $Res Function(EditRestaurantState) _then) = _$EditRestaurantStateCopyWithImpl;
@useResult
$Res call({
 ProfileFormLoad load, RestaurantDetails? details, ProfileFormAction action, String? message
});




}
/// @nodoc
class _$EditRestaurantStateCopyWithImpl<$Res>
    implements $EditRestaurantStateCopyWith<$Res> {
  _$EditRestaurantStateCopyWithImpl(this._self, this._then);

  final EditRestaurantState _self;
  final $Res Function(EditRestaurantState) _then;

/// Create a copy of EditRestaurantState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? load = null,Object? details = freezed,Object? action = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
load: null == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as ProfileFormLoad,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as RestaurantDetails?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ProfileFormAction,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EditRestaurantState].
extension EditRestaurantStatePatterns on EditRestaurantState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditRestaurantState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditRestaurantState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditRestaurantState value)  $default,){
final _that = this;
switch (_that) {
case _EditRestaurantState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditRestaurantState value)?  $default,){
final _that = this;
switch (_that) {
case _EditRestaurantState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfileFormLoad load,  RestaurantDetails? details,  ProfileFormAction action,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditRestaurantState() when $default != null:
return $default(_that.load,_that.details,_that.action,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfileFormLoad load,  RestaurantDetails? details,  ProfileFormAction action,  String? message)  $default,) {final _that = this;
switch (_that) {
case _EditRestaurantState():
return $default(_that.load,_that.details,_that.action,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfileFormLoad load,  RestaurantDetails? details,  ProfileFormAction action,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _EditRestaurantState() when $default != null:
return $default(_that.load,_that.details,_that.action,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _EditRestaurantState implements EditRestaurantState {
  const _EditRestaurantState({this.load = ProfileFormLoad.loading, this.details, this.action = ProfileFormAction.idle, this.message});
  

@override@JsonKey() final  ProfileFormLoad load;
@override final  RestaurantDetails? details;
@override@JsonKey() final  ProfileFormAction action;
@override final  String? message;

/// Create a copy of EditRestaurantState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditRestaurantStateCopyWith<_EditRestaurantState> get copyWith => __$EditRestaurantStateCopyWithImpl<_EditRestaurantState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditRestaurantState&&(identical(other.load, load) || other.load == load)&&(identical(other.details, details) || other.details == details)&&(identical(other.action, action) || other.action == action)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,load,details,action,message);

@override
String toString() {
  return 'EditRestaurantState(load: $load, details: $details, action: $action, message: $message)';
}


}

/// @nodoc
abstract mixin class _$EditRestaurantStateCopyWith<$Res> implements $EditRestaurantStateCopyWith<$Res> {
  factory _$EditRestaurantStateCopyWith(_EditRestaurantState value, $Res Function(_EditRestaurantState) _then) = __$EditRestaurantStateCopyWithImpl;
@override @useResult
$Res call({
 ProfileFormLoad load, RestaurantDetails? details, ProfileFormAction action, String? message
});




}
/// @nodoc
class __$EditRestaurantStateCopyWithImpl<$Res>
    implements _$EditRestaurantStateCopyWith<$Res> {
  __$EditRestaurantStateCopyWithImpl(this._self, this._then);

  final _EditRestaurantState _self;
  final $Res Function(_EditRestaurantState) _then;

/// Create a copy of EditRestaurantState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? load = null,Object? details = freezed,Object? action = null,Object? message = freezed,}) {
  return _then(_EditRestaurantState(
load: null == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as ProfileFormLoad,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as RestaurantDetails?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ProfileFormAction,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
