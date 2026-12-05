// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_item_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuItemFormState {

 List<MenuCategory> get categories; bool get categoriesLoaded;/// Set after "+ Add New Category" so the form can select it.
 String? get createdCategoryId; MenuItemFormSubmit get submit; String? get message;
/// Create a copy of MenuItemFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuItemFormStateCopyWith<MenuItemFormState> get copyWith => _$MenuItemFormStateCopyWithImpl<MenuItemFormState>(this as MenuItemFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuItemFormState&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.categoriesLoaded, categoriesLoaded) || other.categoriesLoaded == categoriesLoaded)&&(identical(other.createdCategoryId, createdCategoryId) || other.createdCategoryId == createdCategoryId)&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(categories),categoriesLoaded,createdCategoryId,submit,message);

@override
String toString() {
  return 'MenuItemFormState(categories: $categories, categoriesLoaded: $categoriesLoaded, createdCategoryId: $createdCategoryId, submit: $submit, message: $message)';
}


}

/// @nodoc
abstract mixin class $MenuItemFormStateCopyWith<$Res>  {
  factory $MenuItemFormStateCopyWith(MenuItemFormState value, $Res Function(MenuItemFormState) _then) = _$MenuItemFormStateCopyWithImpl;
@useResult
$Res call({
 List<MenuCategory> categories, bool categoriesLoaded, String? createdCategoryId, MenuItemFormSubmit submit, String? message
});




}
/// @nodoc
class _$MenuItemFormStateCopyWithImpl<$Res>
    implements $MenuItemFormStateCopyWith<$Res> {
  _$MenuItemFormStateCopyWithImpl(this._self, this._then);

  final MenuItemFormState _self;
  final $Res Function(MenuItemFormState) _then;

/// Create a copy of MenuItemFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,Object? categoriesLoaded = null,Object? createdCategoryId = freezed,Object? submit = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<MenuCategory>,categoriesLoaded: null == categoriesLoaded ? _self.categoriesLoaded : categoriesLoaded // ignore: cast_nullable_to_non_nullable
as bool,createdCategoryId: freezed == createdCategoryId ? _self.createdCategoryId : createdCategoryId // ignore: cast_nullable_to_non_nullable
as String?,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as MenuItemFormSubmit,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuItemFormState].
extension MenuItemFormStatePatterns on MenuItemFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuItemFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuItemFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuItemFormState value)  $default,){
final _that = this;
switch (_that) {
case _MenuItemFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuItemFormState value)?  $default,){
final _that = this;
switch (_that) {
case _MenuItemFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MenuCategory> categories,  bool categoriesLoaded,  String? createdCategoryId,  MenuItemFormSubmit submit,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuItemFormState() when $default != null:
return $default(_that.categories,_that.categoriesLoaded,_that.createdCategoryId,_that.submit,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MenuCategory> categories,  bool categoriesLoaded,  String? createdCategoryId,  MenuItemFormSubmit submit,  String? message)  $default,) {final _that = this;
switch (_that) {
case _MenuItemFormState():
return $default(_that.categories,_that.categoriesLoaded,_that.createdCategoryId,_that.submit,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MenuCategory> categories,  bool categoriesLoaded,  String? createdCategoryId,  MenuItemFormSubmit submit,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _MenuItemFormState() when $default != null:
return $default(_that.categories,_that.categoriesLoaded,_that.createdCategoryId,_that.submit,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _MenuItemFormState implements MenuItemFormState {
  const _MenuItemFormState({final  List<MenuCategory> categories = const <MenuCategory>[], this.categoriesLoaded = false, this.createdCategoryId, this.submit = MenuItemFormSubmit.idle, this.message}): _categories = categories;
  

 final  List<MenuCategory> _categories;
@override@JsonKey() List<MenuCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  bool categoriesLoaded;
/// Set after "+ Add New Category" so the form can select it.
@override final  String? createdCategoryId;
@override@JsonKey() final  MenuItemFormSubmit submit;
@override final  String? message;

/// Create a copy of MenuItemFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuItemFormStateCopyWith<_MenuItemFormState> get copyWith => __$MenuItemFormStateCopyWithImpl<_MenuItemFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuItemFormState&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.categoriesLoaded, categoriesLoaded) || other.categoriesLoaded == categoriesLoaded)&&(identical(other.createdCategoryId, createdCategoryId) || other.createdCategoryId == createdCategoryId)&&(identical(other.submit, submit) || other.submit == submit)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),categoriesLoaded,createdCategoryId,submit,message);

@override
String toString() {
  return 'MenuItemFormState(categories: $categories, categoriesLoaded: $categoriesLoaded, createdCategoryId: $createdCategoryId, submit: $submit, message: $message)';
}


}

/// @nodoc
abstract mixin class _$MenuItemFormStateCopyWith<$Res> implements $MenuItemFormStateCopyWith<$Res> {
  factory _$MenuItemFormStateCopyWith(_MenuItemFormState value, $Res Function(_MenuItemFormState) _then) = __$MenuItemFormStateCopyWithImpl;
@override @useResult
$Res call({
 List<MenuCategory> categories, bool categoriesLoaded, String? createdCategoryId, MenuItemFormSubmit submit, String? message
});




}
/// @nodoc
class __$MenuItemFormStateCopyWithImpl<$Res>
    implements _$MenuItemFormStateCopyWith<$Res> {
  __$MenuItemFormStateCopyWithImpl(this._self, this._then);

  final _MenuItemFormState _self;
  final $Res Function(_MenuItemFormState) _then;

/// Create a copy of MenuItemFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? categoriesLoaded = null,Object? createdCategoryId = freezed,Object? submit = null,Object? message = freezed,}) {
  return _then(_MenuItemFormState(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<MenuCategory>,categoriesLoaded: null == categoriesLoaded ? _self.categoriesLoaded : categoriesLoaded // ignore: cast_nullable_to_non_nullable
as bool,createdCategoryId: freezed == createdCategoryId ? _self.createdCategoryId : createdCategoryId // ignore: cast_nullable_to_non_nullable
as String?,submit: null == submit ? _self.submit : submit // ignore: cast_nullable_to_non_nullable
as MenuItemFormSubmit,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
