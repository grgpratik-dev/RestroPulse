// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_item_details_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuItemDetailsState {

 MenuItem get item; MenuItemDetailsStatus get status; MenuItemPerformance? get performance; String? get message;
/// Create a copy of MenuItemDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuItemDetailsStateCopyWith<MenuItemDetailsState> get copyWith => _$MenuItemDetailsStateCopyWithImpl<MenuItemDetailsState>(this as MenuItemDetailsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuItemDetailsState&&(identical(other.item, item) || other.item == item)&&(identical(other.status, status) || other.status == status)&&(identical(other.performance, performance) || other.performance == performance)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,item,status,performance,message);

@override
String toString() {
  return 'MenuItemDetailsState(item: $item, status: $status, performance: $performance, message: $message)';
}


}

/// @nodoc
abstract mixin class $MenuItemDetailsStateCopyWith<$Res>  {
  factory $MenuItemDetailsStateCopyWith(MenuItemDetailsState value, $Res Function(MenuItemDetailsState) _then) = _$MenuItemDetailsStateCopyWithImpl;
@useResult
$Res call({
 MenuItem item, MenuItemDetailsStatus status, MenuItemPerformance? performance, String? message
});




}
/// @nodoc
class _$MenuItemDetailsStateCopyWithImpl<$Res>
    implements $MenuItemDetailsStateCopyWith<$Res> {
  _$MenuItemDetailsStateCopyWithImpl(this._self, this._then);

  final MenuItemDetailsState _self;
  final $Res Function(MenuItemDetailsState) _then;

/// Create a copy of MenuItemDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? status = null,Object? performance = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MenuItem,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MenuItemDetailsStatus,performance: freezed == performance ? _self.performance : performance // ignore: cast_nullable_to_non_nullable
as MenuItemPerformance?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuItemDetailsState].
extension MenuItemDetailsStatePatterns on MenuItemDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuItemDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuItemDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuItemDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _MenuItemDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuItemDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _MenuItemDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MenuItem item,  MenuItemDetailsStatus status,  MenuItemPerformance? performance,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuItemDetailsState() when $default != null:
return $default(_that.item,_that.status,_that.performance,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MenuItem item,  MenuItemDetailsStatus status,  MenuItemPerformance? performance,  String? message)  $default,) {final _that = this;
switch (_that) {
case _MenuItemDetailsState():
return $default(_that.item,_that.status,_that.performance,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MenuItem item,  MenuItemDetailsStatus status,  MenuItemPerformance? performance,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _MenuItemDetailsState() when $default != null:
return $default(_that.item,_that.status,_that.performance,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _MenuItemDetailsState implements MenuItemDetailsState {
  const _MenuItemDetailsState({required this.item, this.status = MenuItemDetailsStatus.loading, this.performance, this.message});
  

@override final  MenuItem item;
@override@JsonKey() final  MenuItemDetailsStatus status;
@override final  MenuItemPerformance? performance;
@override final  String? message;

/// Create a copy of MenuItemDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuItemDetailsStateCopyWith<_MenuItemDetailsState> get copyWith => __$MenuItemDetailsStateCopyWithImpl<_MenuItemDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuItemDetailsState&&(identical(other.item, item) || other.item == item)&&(identical(other.status, status) || other.status == status)&&(identical(other.performance, performance) || other.performance == performance)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,item,status,performance,message);

@override
String toString() {
  return 'MenuItemDetailsState(item: $item, status: $status, performance: $performance, message: $message)';
}


}

/// @nodoc
abstract mixin class _$MenuItemDetailsStateCopyWith<$Res> implements $MenuItemDetailsStateCopyWith<$Res> {
  factory _$MenuItemDetailsStateCopyWith(_MenuItemDetailsState value, $Res Function(_MenuItemDetailsState) _then) = __$MenuItemDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 MenuItem item, MenuItemDetailsStatus status, MenuItemPerformance? performance, String? message
});




}
/// @nodoc
class __$MenuItemDetailsStateCopyWithImpl<$Res>
    implements _$MenuItemDetailsStateCopyWith<$Res> {
  __$MenuItemDetailsStateCopyWithImpl(this._self, this._then);

  final _MenuItemDetailsState _self;
  final $Res Function(_MenuItemDetailsState) _then;

/// Create a copy of MenuItemDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? status = null,Object? performance = freezed,Object? message = freezed,}) {
  return _then(_MenuItemDetailsState(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MenuItem,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MenuItemDetailsStatus,performance: freezed == performance ? _self.performance : performance // ignore: cast_nullable_to_non_nullable
as MenuItemPerformance?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
