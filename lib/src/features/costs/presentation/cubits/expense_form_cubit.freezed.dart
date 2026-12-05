// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpenseFormState {

 ExpenseFormCategories get categoriesStatus; List<ExpenseCategory> get categories; ExpenseFormSubmit get submit;/// Set when a category was just added, so the form can select it.
 String? get addedCategoryId;/// A link to the receipt already stored, when editing one.
 String? get receiptUrl; String? get message;
/// Create a copy of ExpenseFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseFormStateCopyWith<ExpenseFormState> get copyWith => _$ExpenseFormStateCopyWithImpl<ExpenseFormState>(this as ExpenseFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseFormState&&(identical(other.categoriesStatus, categoriesStatus) || other.categoriesStatus == categoriesStatus)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.addedCategoryId, addedCategoryId) || other.addedCategoryId == addedCategoryId)&&(identical(other.receiptUrl, receiptUrl) || other.receiptUrl == receiptUrl)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,categoriesStatus,const DeepCollectionEquality().hash(categories),submit,addedCategoryId,receiptUrl,message);

@override
String toString() {
  return 'ExpenseFormState(categoriesStatus: $categoriesStatus, categories: $categories, submit: $submit, addedCategoryId: $addedCategoryId, receiptUrl: $receiptUrl, message: $message)';
}


}

/// @nodoc
abstract mixin class $ExpenseFormStateCopyWith<$Res>  {
  factory $ExpenseFormStateCopyWith(ExpenseFormState value, $Res Function(ExpenseFormState) _then) = _$ExpenseFormStateCopyWithImpl;
@useResult
$Res call({
 ExpenseFormCategories categoriesStatus, List<ExpenseCategory> categories, ExpenseFormSubmit submit, String? addedCategoryId, String? receiptUrl, String? message
});




}
/// @nodoc
class _$ExpenseFormStateCopyWithImpl<$Res>
    implements $ExpenseFormStateCopyWith<$Res> {
  _$ExpenseFormStateCopyWithImpl(this._self, this._then);

  final ExpenseFormState _self;
  final $Res Function(ExpenseFormState) _then;

/// Create a copy of ExpenseFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoriesStatus = null,Object? categories = null,Object? submit = null,Object? addedCategoryId = freezed,Object? receiptUrl = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
categoriesStatus: null == categoriesStatus ? _self.categoriesStatus : categoriesStatus // ignore: cast_nullable_to_non_nullable
as ExpenseFormCategories,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategory>,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as ExpenseFormSubmit,addedCategoryId: freezed == addedCategoryId ? _self.addedCategoryId : addedCategoryId // ignore: cast_nullable_to_non_nullable
as String?,receiptUrl: freezed == receiptUrl ? _self.receiptUrl : receiptUrl // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseFormState].
extension ExpenseFormStatePatterns on ExpenseFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseFormState value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseFormState value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExpenseFormCategories categoriesStatus,  List<ExpenseCategory> categories,  ExpenseFormSubmit submit,  String? addedCategoryId,  String? receiptUrl,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseFormState() when $default != null:
return $default(_that.categoriesStatus,_that.categories,_that.submit,_that.addedCategoryId,_that.receiptUrl,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExpenseFormCategories categoriesStatus,  List<ExpenseCategory> categories,  ExpenseFormSubmit submit,  String? addedCategoryId,  String? receiptUrl,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ExpenseFormState():
return $default(_that.categoriesStatus,_that.categories,_that.submit,_that.addedCategoryId,_that.receiptUrl,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExpenseFormCategories categoriesStatus,  List<ExpenseCategory> categories,  ExpenseFormSubmit submit,  String? addedCategoryId,  String? receiptUrl,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseFormState() when $default != null:
return $default(_that.categoriesStatus,_that.categories,_that.submit,_that.addedCategoryId,_that.receiptUrl,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseFormState implements ExpenseFormState {
  const _ExpenseFormState({this.categoriesStatus = ExpenseFormCategories.loading, final  List<ExpenseCategory> categories = const <ExpenseCategory>[], this.submit = ExpenseFormSubmit.idle, this.addedCategoryId, this.receiptUrl, this.message}): _categories = categories;
  

@override@JsonKey() final  ExpenseFormCategories categoriesStatus;
 final  List<ExpenseCategory> _categories;
@override@JsonKey() List<ExpenseCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  ExpenseFormSubmit submit;
/// Set when a category was just added, so the form can select it.
@override final  String? addedCategoryId;
/// A link to the receipt already stored, when editing one.
@override final  String? receiptUrl;
@override final  String? message;

/// Create a copy of ExpenseFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseFormStateCopyWith<_ExpenseFormState> get copyWith => __$ExpenseFormStateCopyWithImpl<_ExpenseFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseFormState&&(identical(other.categoriesStatus, categoriesStatus) || other.categoriesStatus == categoriesStatus)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.addedCategoryId, addedCategoryId) || other.addedCategoryId == addedCategoryId)&&(identical(other.receiptUrl, receiptUrl) || other.receiptUrl == receiptUrl)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,categoriesStatus,const DeepCollectionEquality().hash(_categories),submit,addedCategoryId,receiptUrl,message);

@override
String toString() {
  return 'ExpenseFormState(categoriesStatus: $categoriesStatus, categories: $categories, submit: $submit, addedCategoryId: $addedCategoryId, receiptUrl: $receiptUrl, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ExpenseFormStateCopyWith<$Res> implements $ExpenseFormStateCopyWith<$Res> {
  factory _$ExpenseFormStateCopyWith(_ExpenseFormState value, $Res Function(_ExpenseFormState) _then) = __$ExpenseFormStateCopyWithImpl;
@override @useResult
$Res call({
 ExpenseFormCategories categoriesStatus, List<ExpenseCategory> categories, ExpenseFormSubmit submit, String? addedCategoryId, String? receiptUrl, String? message
});




}
/// @nodoc
class __$ExpenseFormStateCopyWithImpl<$Res>
    implements _$ExpenseFormStateCopyWith<$Res> {
  __$ExpenseFormStateCopyWithImpl(this._self, this._then);

  final _ExpenseFormState _self;
  final $Res Function(_ExpenseFormState) _then;

/// Create a copy of ExpenseFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoriesStatus = null,Object? categories = null,Object? submit = null,Object? addedCategoryId = freezed,Object? receiptUrl = freezed,Object? message = freezed,}) {
  return _then(_ExpenseFormState(
categoriesStatus: null == categoriesStatus ? _self.categoriesStatus : categoriesStatus // ignore: cast_nullable_to_non_nullable
as ExpenseFormCategories,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategory>,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as ExpenseFormSubmit,addedCategoryId: freezed == addedCategoryId ? _self.addedCategoryId : addedCategoryId // ignore: cast_nullable_to_non_nullable
as String?,receiptUrl: freezed == receiptUrl ? _self.receiptUrl : receiptUrl // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
