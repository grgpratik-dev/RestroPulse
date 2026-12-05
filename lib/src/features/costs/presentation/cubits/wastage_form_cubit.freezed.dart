// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wastage_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WastageFormState {

 WastageFormSubmit get submit; String? get message;
/// Create a copy of WastageFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WastageFormStateCopyWith<WastageFormState> get copyWith => _$WastageFormStateCopyWithImpl<WastageFormState>(this as WastageFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WastageFormState&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,submit,message);

@override
String toString() {
  return 'WastageFormState(submit: $submit, message: $message)';
}


}

/// @nodoc
abstract mixin class $WastageFormStateCopyWith<$Res>  {
  factory $WastageFormStateCopyWith(WastageFormState value, $Res Function(WastageFormState) _then) = _$WastageFormStateCopyWithImpl;
@useResult
$Res call({
 WastageFormSubmit submit, String? message
});




}
/// @nodoc
class _$WastageFormStateCopyWithImpl<$Res>
    implements $WastageFormStateCopyWith<$Res> {
  _$WastageFormStateCopyWithImpl(this._self, this._then);

  final WastageFormState _self;
  final $Res Function(WastageFormState) _then;

/// Create a copy of WastageFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? submit = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as WastageFormSubmit,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WastageFormState].
extension WastageFormStatePatterns on WastageFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WastageFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WastageFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WastageFormState value)  $default,){
final _that = this;
switch (_that) {
case _WastageFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WastageFormState value)?  $default,){
final _that = this;
switch (_that) {
case _WastageFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WastageFormSubmit submit,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WastageFormState() when $default != null:
return $default(_that.submit,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WastageFormSubmit submit,  String? message)  $default,) {final _that = this;
switch (_that) {
case _WastageFormState():
return $default(_that.submit,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WastageFormSubmit submit,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _WastageFormState() when $default != null:
return $default(_that.submit,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _WastageFormState implements WastageFormState {
  const _WastageFormState({this.submit = WastageFormSubmit.idle, this.message});
  

@override@JsonKey() final  WastageFormSubmit submit;
@override final  String? message;

/// Create a copy of WastageFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WastageFormStateCopyWith<_WastageFormState> get copyWith => __$WastageFormStateCopyWithImpl<_WastageFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WastageFormState&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,submit,message);

@override
String toString() {
  return 'WastageFormState(submit: $submit, message: $message)';
}


}

/// @nodoc
abstract mixin class _$WastageFormStateCopyWith<$Res> implements $WastageFormStateCopyWith<$Res> {
  factory _$WastageFormStateCopyWith(_WastageFormState value, $Res Function(_WastageFormState) _then) = __$WastageFormStateCopyWithImpl;
@override @useResult
$Res call({
 WastageFormSubmit submit, String? message
});




}
/// @nodoc
class __$WastageFormStateCopyWithImpl<$Res>
    implements _$WastageFormStateCopyWith<$Res> {
  __$WastageFormStateCopyWithImpl(this._self, this._then);

  final _WastageFormState _self;
  final $Res Function(_WastageFormState) _then;

/// Create a copy of WastageFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? submit = null,Object? message = freezed,}) {
  return _then(_WastageFormState(
submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as WastageFormSubmit,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
