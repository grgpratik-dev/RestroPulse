// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_completion_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileCompletionState {

/// True once checked and the signed-in person has no name yet.
 bool get needsName; String? get phone; ProfileCompletionSubmit get submit; String? get message;
/// Create a copy of ProfileCompletionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCompletionStateCopyWith<ProfileCompletionState> get copyWith => _$ProfileCompletionStateCopyWithImpl<ProfileCompletionState>(this as ProfileCompletionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileCompletionState&&(identical(other.needsName, needsName) || other.needsName == needsName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,needsName,phone,submit,message);

@override
String toString() {
  return 'ProfileCompletionState(needsName: $needsName, phone: $phone, submit: $submit, message: $message)';
}


}

/// @nodoc
abstract mixin class $ProfileCompletionStateCopyWith<$Res>  {
  factory $ProfileCompletionStateCopyWith(ProfileCompletionState value, $Res Function(ProfileCompletionState) _then) = _$ProfileCompletionStateCopyWithImpl;
@useResult
$Res call({
 bool needsName, String? phone, ProfileCompletionSubmit submit, String? message
});




}
/// @nodoc
class _$ProfileCompletionStateCopyWithImpl<$Res>
    implements $ProfileCompletionStateCopyWith<$Res> {
  _$ProfileCompletionStateCopyWithImpl(this._self, this._then);

  final ProfileCompletionState _self;
  final $Res Function(ProfileCompletionState) _then;

/// Create a copy of ProfileCompletionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? needsName = null,Object? phone = freezed,Object? submit = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
needsName: null == needsName ? _self.needsName : needsName // ignore: cast_nullable_to_non_nullable
as bool,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as ProfileCompletionSubmit,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileCompletionState].
extension ProfileCompletionStatePatterns on ProfileCompletionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileCompletionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileCompletionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileCompletionState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileCompletionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileCompletionState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileCompletionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool needsName,  String? phone,  ProfileCompletionSubmit submit,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileCompletionState() when $default != null:
return $default(_that.needsName,_that.phone,_that.submit,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool needsName,  String? phone,  ProfileCompletionSubmit submit,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ProfileCompletionState():
return $default(_that.needsName,_that.phone,_that.submit,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool needsName,  String? phone,  ProfileCompletionSubmit submit,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ProfileCompletionState() when $default != null:
return $default(_that.needsName,_that.phone,_that.submit,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileCompletionState implements ProfileCompletionState {
  const _ProfileCompletionState({this.needsName = false, this.phone, this.submit = ProfileCompletionSubmit.idle, this.message});
  

/// True once checked and the signed-in person has no name yet.
@override@JsonKey() final  bool needsName;
@override final  String? phone;
@override@JsonKey() final  ProfileCompletionSubmit submit;
@override final  String? message;

/// Create a copy of ProfileCompletionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCompletionStateCopyWith<_ProfileCompletionState> get copyWith => __$ProfileCompletionStateCopyWithImpl<_ProfileCompletionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileCompletionState&&(identical(other.needsName, needsName) || other.needsName == needsName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,needsName,phone,submit,message);

@override
String toString() {
  return 'ProfileCompletionState(needsName: $needsName, phone: $phone, submit: $submit, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ProfileCompletionStateCopyWith<$Res> implements $ProfileCompletionStateCopyWith<$Res> {
  factory _$ProfileCompletionStateCopyWith(_ProfileCompletionState value, $Res Function(_ProfileCompletionState) _then) = __$ProfileCompletionStateCopyWithImpl;
@override @useResult
$Res call({
 bool needsName, String? phone, ProfileCompletionSubmit submit, String? message
});




}
/// @nodoc
class __$ProfileCompletionStateCopyWithImpl<$Res>
    implements _$ProfileCompletionStateCopyWith<$Res> {
  __$ProfileCompletionStateCopyWithImpl(this._self, this._then);

  final _ProfileCompletionState _self;
  final $Res Function(_ProfileCompletionState) _then;

/// Create a copy of ProfileCompletionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? needsName = null,Object? phone = freezed,Object? submit = null,Object? message = freezed,}) {
  return _then(_ProfileCompletionState(
needsName: null == needsName ? _self.needsName : needsName // ignore: cast_nullable_to_non_nullable
as bool,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as ProfileCompletionSubmit,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
