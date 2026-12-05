// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_item_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MenuItemRequestModel {

 String get name;@JsonKey(name: 'category_id') String? get categoryId;@JsonKey(name: 'selling_price') double get sellingPrice;@JsonKey(name: 'cost_price') double? get costPrice; String? get description;
/// Create a copy of MenuItemRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuItemRequestModelCopyWith<MenuItemRequestModel> get copyWith => _$MenuItemRequestModelCopyWithImpl<MenuItemRequestModel>(this as MenuItemRequestModel, _$identity);

  /// Serializes this MenuItemRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuItemRequestModel&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,categoryId,sellingPrice,costPrice,description);

@override
String toString() {
  return 'MenuItemRequestModel(name: $name, categoryId: $categoryId, sellingPrice: $sellingPrice, costPrice: $costPrice, description: $description)';
}


}

/// @nodoc
abstract mixin class $MenuItemRequestModelCopyWith<$Res>  {
  factory $MenuItemRequestModelCopyWith(MenuItemRequestModel value, $Res Function(MenuItemRequestModel) _then) = _$MenuItemRequestModelCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'selling_price') double sellingPrice,@JsonKey(name: 'cost_price') double? costPrice, String? description
});




}
/// @nodoc
class _$MenuItemRequestModelCopyWithImpl<$Res>
    implements $MenuItemRequestModelCopyWith<$Res> {
  _$MenuItemRequestModelCopyWithImpl(this._self, this._then);

  final MenuItemRequestModel _self;
  final $Res Function(MenuItemRequestModel) _then;

/// Create a copy of MenuItemRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? categoryId = freezed,Object? sellingPrice = null,Object? costPrice = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as double,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuItemRequestModel].
extension MenuItemRequestModelPatterns on MenuItemRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuItemRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuItemRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuItemRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuItemRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuItemRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuItemRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'selling_price')  double sellingPrice, @JsonKey(name: 'cost_price')  double? costPrice,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuItemRequestModel() when $default != null:
return $default(_that.name,_that.categoryId,_that.sellingPrice,_that.costPrice,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'selling_price')  double sellingPrice, @JsonKey(name: 'cost_price')  double? costPrice,  String? description)  $default,) {final _that = this;
switch (_that) {
case _MenuItemRequestModel():
return $default(_that.name,_that.categoryId,_that.sellingPrice,_that.costPrice,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'selling_price')  double sellingPrice, @JsonKey(name: 'cost_price')  double? costPrice,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _MenuItemRequestModel() when $default != null:
return $default(_that.name,_that.categoryId,_that.sellingPrice,_that.costPrice,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuItemRequestModel implements MenuItemRequestModel {
  const _MenuItemRequestModel({required this.name, @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'selling_price') required this.sellingPrice, @JsonKey(name: 'cost_price') this.costPrice, this.description});
  factory _MenuItemRequestModel.fromJson(Map<String, dynamic> json) => _$MenuItemRequestModelFromJson(json);

@override final  String name;
@override@JsonKey(name: 'category_id') final  String? categoryId;
@override@JsonKey(name: 'selling_price') final  double sellingPrice;
@override@JsonKey(name: 'cost_price') final  double? costPrice;
@override final  String? description;

/// Create a copy of MenuItemRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuItemRequestModelCopyWith<_MenuItemRequestModel> get copyWith => __$MenuItemRequestModelCopyWithImpl<_MenuItemRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuItemRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuItemRequestModel&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,categoryId,sellingPrice,costPrice,description);

@override
String toString() {
  return 'MenuItemRequestModel(name: $name, categoryId: $categoryId, sellingPrice: $sellingPrice, costPrice: $costPrice, description: $description)';
}


}

/// @nodoc
abstract mixin class _$MenuItemRequestModelCopyWith<$Res> implements $MenuItemRequestModelCopyWith<$Res> {
  factory _$MenuItemRequestModelCopyWith(_MenuItemRequestModel value, $Res Function(_MenuItemRequestModel) _then) = __$MenuItemRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'selling_price') double sellingPrice,@JsonKey(name: 'cost_price') double? costPrice, String? description
});




}
/// @nodoc
class __$MenuItemRequestModelCopyWithImpl<$Res>
    implements _$MenuItemRequestModelCopyWith<$Res> {
  __$MenuItemRequestModelCopyWithImpl(this._self, this._then);

  final _MenuItemRequestModel _self;
  final $Res Function(_MenuItemRequestModel) _then;

/// Create a copy of MenuItemRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? categoryId = freezed,Object? sellingPrice = null,Object? costPrice = freezed,Object? description = freezed,}) {
  return _then(_MenuItemRequestModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as double,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as double?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
