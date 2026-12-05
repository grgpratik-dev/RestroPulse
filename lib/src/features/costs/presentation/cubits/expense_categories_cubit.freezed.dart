// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_categories_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpenseCategoriesState {

 ExpenseCategoriesStatus get status; List<ExpenseCategory> get categories; ExpenseCategoryAction get action; String? get message;
/// Create a copy of ExpenseCategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoriesStateCopyWith<ExpenseCategoriesState> get copyWith => _$ExpenseCategoriesStateCopyWithImpl<ExpenseCategoriesState>(this as ExpenseCategoriesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoriesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.action, action) || other.action == action)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(categories),action,message);

@override
String toString() {
  return 'ExpenseCategoriesState(status: $status, categories: $categories, action: $action, message: $message)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoriesStateCopyWith<$Res>  {
  factory $ExpenseCategoriesStateCopyWith(ExpenseCategoriesState value, $Res Function(ExpenseCategoriesState) _then) = _$ExpenseCategoriesStateCopyWithImpl;
@useResult
$Res call({
 ExpenseCategoriesStatus status, List<ExpenseCategory> categories, ExpenseCategoryAction action, String? message
});




}
/// @nodoc
class _$ExpenseCategoriesStateCopyWithImpl<$Res>
    implements $ExpenseCategoriesStateCopyWith<$Res> {
  _$ExpenseCategoriesStateCopyWithImpl(this._self, this._then);

  final ExpenseCategoriesState _self;
  final $Res Function(ExpenseCategoriesState) _then;

/// Create a copy of ExpenseCategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? categories = null,Object? action = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpenseCategoriesStatus,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategory>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ExpenseCategoryAction,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseCategoriesState].
extension ExpenseCategoriesStatePatterns on ExpenseCategoriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseCategoriesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseCategoriesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseCategoriesState value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseCategoriesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseCategoriesState value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseCategoriesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExpenseCategoriesStatus status,  List<ExpenseCategory> categories,  ExpenseCategoryAction action,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseCategoriesState() when $default != null:
return $default(_that.status,_that.categories,_that.action,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExpenseCategoriesStatus status,  List<ExpenseCategory> categories,  ExpenseCategoryAction action,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ExpenseCategoriesState():
return $default(_that.status,_that.categories,_that.action,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExpenseCategoriesStatus status,  List<ExpenseCategory> categories,  ExpenseCategoryAction action,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseCategoriesState() when $default != null:
return $default(_that.status,_that.categories,_that.action,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseCategoriesState extends ExpenseCategoriesState {
  const _ExpenseCategoriesState({this.status = ExpenseCategoriesStatus.loading, final  List<ExpenseCategory> categories = const <ExpenseCategory>[], this.action = ExpenseCategoryAction.idle, this.message}): _categories = categories,super._();
  

@override@JsonKey() final  ExpenseCategoriesStatus status;
 final  List<ExpenseCategory> _categories;
@override@JsonKey() List<ExpenseCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  ExpenseCategoryAction action;
@override final  String? message;

/// Create a copy of ExpenseCategoriesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseCategoriesStateCopyWith<_ExpenseCategoriesState> get copyWith => __$ExpenseCategoriesStateCopyWithImpl<_ExpenseCategoriesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseCategoriesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.action, action) || other.action == action)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_categories),action,message);

@override
String toString() {
  return 'ExpenseCategoriesState(status: $status, categories: $categories, action: $action, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ExpenseCategoriesStateCopyWith<$Res> implements $ExpenseCategoriesStateCopyWith<$Res> {
  factory _$ExpenseCategoriesStateCopyWith(_ExpenseCategoriesState value, $Res Function(_ExpenseCategoriesState) _then) = __$ExpenseCategoriesStateCopyWithImpl;
@override @useResult
$Res call({
 ExpenseCategoriesStatus status, List<ExpenseCategory> categories, ExpenseCategoryAction action, String? message
});




}
/// @nodoc
class __$ExpenseCategoriesStateCopyWithImpl<$Res>
    implements _$ExpenseCategoriesStateCopyWith<$Res> {
  __$ExpenseCategoriesStateCopyWithImpl(this._self, this._then);

  final _ExpenseCategoriesState _self;
  final $Res Function(_ExpenseCategoriesState) _then;

/// Create a copy of ExpenseCategoriesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? categories = null,Object? action = null,Object? message = freezed,}) {
  return _then(_ExpenseCategoriesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpenseCategoriesStatus,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategory>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ExpenseCategoryAction,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
