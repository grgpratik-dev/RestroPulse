// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_categories_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuCategoriesState {

 MenuCategoriesStatus get status; List<MenuCategory> get categories; MenuCategoryAction get action; String? get message;
/// Create a copy of MenuCategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuCategoriesStateCopyWith<MenuCategoriesState> get copyWith => _$MenuCategoriesStateCopyWithImpl<MenuCategoriesState>(this as MenuCategoriesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuCategoriesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.action, action) || other.action == action)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(categories),action,message);

@override
String toString() {
  return 'MenuCategoriesState(status: $status, categories: $categories, action: $action, message: $message)';
}


}

/// @nodoc
abstract mixin class $MenuCategoriesStateCopyWith<$Res>  {
  factory $MenuCategoriesStateCopyWith(MenuCategoriesState value, $Res Function(MenuCategoriesState) _then) = _$MenuCategoriesStateCopyWithImpl;
@useResult
$Res call({
 MenuCategoriesStatus status, List<MenuCategory> categories, MenuCategoryAction action, String? message
});




}
/// @nodoc
class _$MenuCategoriesStateCopyWithImpl<$Res>
    implements $MenuCategoriesStateCopyWith<$Res> {
  _$MenuCategoriesStateCopyWithImpl(this._self, this._then);

  final MenuCategoriesState _self;
  final $Res Function(MenuCategoriesState) _then;

/// Create a copy of MenuCategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? categories = null,Object? action = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MenuCategoriesStatus,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<MenuCategory>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as MenuCategoryAction,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuCategoriesState].
extension MenuCategoriesStatePatterns on MenuCategoriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuCategoriesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuCategoriesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuCategoriesState value)  $default,){
final _that = this;
switch (_that) {
case _MenuCategoriesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuCategoriesState value)?  $default,){
final _that = this;
switch (_that) {
case _MenuCategoriesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MenuCategoriesStatus status,  List<MenuCategory> categories,  MenuCategoryAction action,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuCategoriesState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MenuCategoriesStatus status,  List<MenuCategory> categories,  MenuCategoryAction action,  String? message)  $default,) {final _that = this;
switch (_that) {
case _MenuCategoriesState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MenuCategoriesStatus status,  List<MenuCategory> categories,  MenuCategoryAction action,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _MenuCategoriesState() when $default != null:
return $default(_that.status,_that.categories,_that.action,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _MenuCategoriesState extends MenuCategoriesState {
  const _MenuCategoriesState({this.status = MenuCategoriesStatus.loading, final  List<MenuCategory> categories = const <MenuCategory>[], this.action = MenuCategoryAction.idle, this.message}): _categories = categories,super._();
  

@override@JsonKey() final  MenuCategoriesStatus status;
 final  List<MenuCategory> _categories;
@override@JsonKey() List<MenuCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  MenuCategoryAction action;
@override final  String? message;

/// Create a copy of MenuCategoriesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuCategoriesStateCopyWith<_MenuCategoriesState> get copyWith => __$MenuCategoriesStateCopyWithImpl<_MenuCategoriesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuCategoriesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.action, action) || other.action == action)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_categories),action,message);

@override
String toString() {
  return 'MenuCategoriesState(status: $status, categories: $categories, action: $action, message: $message)';
}


}

/// @nodoc
abstract mixin class _$MenuCategoriesStateCopyWith<$Res> implements $MenuCategoriesStateCopyWith<$Res> {
  factory _$MenuCategoriesStateCopyWith(_MenuCategoriesState value, $Res Function(_MenuCategoriesState) _then) = __$MenuCategoriesStateCopyWithImpl;
@override @useResult
$Res call({
 MenuCategoriesStatus status, List<MenuCategory> categories, MenuCategoryAction action, String? message
});




}
/// @nodoc
class __$MenuCategoriesStateCopyWithImpl<$Res>
    implements _$MenuCategoriesStateCopyWith<$Res> {
  __$MenuCategoriesStateCopyWithImpl(this._self, this._then);

  final _MenuCategoriesState _self;
  final $Res Function(_MenuCategoriesState) _then;

/// Create a copy of MenuCategoriesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? categories = null,Object? action = null,Object? message = freezed,}) {
  return _then(_MenuCategoriesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MenuCategoriesStatus,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<MenuCategory>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as MenuCategoryAction,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
