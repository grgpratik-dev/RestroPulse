// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_problem_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReportProblemState {

 ReportProblemStatus get status; String? get message;
/// Create a copy of ReportProblemState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportProblemStateCopyWith<ReportProblemState> get copyWith => _$ReportProblemStateCopyWithImpl<ReportProblemState>(this as ReportProblemState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportProblemState&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,message);

@override
String toString() {
  return 'ReportProblemState(status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class $ReportProblemStateCopyWith<$Res>  {
  factory $ReportProblemStateCopyWith(ReportProblemState value, $Res Function(ReportProblemState) _then) = _$ReportProblemStateCopyWithImpl;
@useResult
$Res call({
 ReportProblemStatus status, String? message
});




}
/// @nodoc
class _$ReportProblemStateCopyWithImpl<$Res>
    implements $ReportProblemStateCopyWith<$Res> {
  _$ReportProblemStateCopyWithImpl(this._self, this._then);

  final ReportProblemState _self;
  final $Res Function(ReportProblemState) _then;

/// Create a copy of ReportProblemState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportProblemStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportProblemState].
extension ReportProblemStatePatterns on ReportProblemState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportProblemState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportProblemState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportProblemState value)  $default,){
final _that = this;
switch (_that) {
case _ReportProblemState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportProblemState value)?  $default,){
final _that = this;
switch (_that) {
case _ReportProblemState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReportProblemStatus status,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportProblemState() when $default != null:
return $default(_that.status,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReportProblemStatus status,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ReportProblemState():
return $default(_that.status,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReportProblemStatus status,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ReportProblemState() when $default != null:
return $default(_that.status,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ReportProblemState implements ReportProblemState {
  const _ReportProblemState({this.status = ReportProblemStatus.idle, this.message});
  

@override@JsonKey() final  ReportProblemStatus status;
@override final  String? message;

/// Create a copy of ReportProblemState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportProblemStateCopyWith<_ReportProblemState> get copyWith => __$ReportProblemStateCopyWithImpl<_ReportProblemState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportProblemState&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,message);

@override
String toString() {
  return 'ReportProblemState(status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ReportProblemStateCopyWith<$Res> implements $ReportProblemStateCopyWith<$Res> {
  factory _$ReportProblemStateCopyWith(_ReportProblemState value, $Res Function(_ReportProblemState) _then) = __$ReportProblemStateCopyWithImpl;
@override @useResult
$Res call({
 ReportProblemStatus status, String? message
});




}
/// @nodoc
class __$ReportProblemStateCopyWithImpl<$Res>
    implements _$ReportProblemStateCopyWith<$Res> {
  __$ReportProblemStateCopyWithImpl(this._self, this._then);

  final _ReportProblemState _self;
  final $Res Function(_ReportProblemState) _then;

/// Create a copy of ReportProblemState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = freezed,}) {
  return _then(_ReportProblemState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportProblemStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
