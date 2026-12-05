// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MenuCategoryResponseModel {

 String get id; String get name;@JsonKey(name: 'sort_order') int get sortOrder;@JsonKey(name: 'item_count') int get itemCount;
/// Create a copy of MenuCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuCategoryResponseModelCopyWith<MenuCategoryResponseModel> get copyWith => _$MenuCategoryResponseModelCopyWithImpl<MenuCategoryResponseModel>(this as MenuCategoryResponseModel, _$identity);

  /// Serializes this MenuCategoryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuCategoryResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,sortOrder,itemCount);

@override
String toString() {
  return 'MenuCategoryResponseModel(id: $id, name: $name, sortOrder: $sortOrder, itemCount: $itemCount)';
}


}

/// @nodoc
abstract mixin class $MenuCategoryResponseModelCopyWith<$Res>  {
  factory $MenuCategoryResponseModelCopyWith(MenuCategoryResponseModel value, $Res Function(MenuCategoryResponseModel) _then) = _$MenuCategoryResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'item_count') int itemCount
});




}
/// @nodoc
class _$MenuCategoryResponseModelCopyWithImpl<$Res>
    implements $MenuCategoryResponseModelCopyWith<$Res> {
  _$MenuCategoryResponseModelCopyWithImpl(this._self, this._then);

  final MenuCategoryResponseModel _self;
  final $Res Function(MenuCategoryResponseModel) _then;

/// Create a copy of MenuCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sortOrder = null,Object? itemCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuCategoryResponseModel].
extension MenuCategoryResponseModelPatterns on MenuCategoryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuCategoryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuCategoryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuCategoryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuCategoryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuCategoryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuCategoryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'item_count')  int itemCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuCategoryResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.sortOrder,_that.itemCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'item_count')  int itemCount)  $default,) {final _that = this;
switch (_that) {
case _MenuCategoryResponseModel():
return $default(_that.id,_that.name,_that.sortOrder,_that.itemCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'item_count')  int itemCount)?  $default,) {final _that = this;
switch (_that) {
case _MenuCategoryResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.sortOrder,_that.itemCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuCategoryResponseModel extends MenuCategoryResponseModel {
  const _MenuCategoryResponseModel({required this.id, required this.name, @JsonKey(name: 'sort_order') this.sortOrder = 0, @JsonKey(name: 'item_count') this.itemCount = 0}): super._();
  factory _MenuCategoryResponseModel.fromJson(Map<String, dynamic> json) => _$MenuCategoryResponseModelFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'sort_order') final  int sortOrder;
@override@JsonKey(name: 'item_count') final  int itemCount;

/// Create a copy of MenuCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuCategoryResponseModelCopyWith<_MenuCategoryResponseModel> get copyWith => __$MenuCategoryResponseModelCopyWithImpl<_MenuCategoryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuCategoryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuCategoryResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,sortOrder,itemCount);

@override
String toString() {
  return 'MenuCategoryResponseModel(id: $id, name: $name, sortOrder: $sortOrder, itemCount: $itemCount)';
}


}

/// @nodoc
abstract mixin class _$MenuCategoryResponseModelCopyWith<$Res> implements $MenuCategoryResponseModelCopyWith<$Res> {
  factory _$MenuCategoryResponseModelCopyWith(_MenuCategoryResponseModel value, $Res Function(_MenuCategoryResponseModel) _then) = __$MenuCategoryResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'item_count') int itemCount
});




}
/// @nodoc
class __$MenuCategoryResponseModelCopyWithImpl<$Res>
    implements _$MenuCategoryResponseModelCopyWith<$Res> {
  __$MenuCategoryResponseModelCopyWithImpl(this._self, this._then);

  final _MenuCategoryResponseModel _self;
  final $Res Function(_MenuCategoryResponseModel) _then;

/// Create a copy of MenuCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sortOrder = null,Object? itemCount = null,}) {
  return _then(_MenuCategoryResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MenuItemRowResponseModel {

@JsonKey(name: 'item_id') String get itemId;@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'image_path') String? get imagePath;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'image_thumb_url') String? get imageThumbUrl;@JsonKey(name: 'category_id') String? get categoryId;@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'selling_price') num get sellingPrice;@JsonKey(name: 'cost_price') num? get costPrice;@JsonKey(name: 'units_sold') num? get unitsSold; num? get revenue; String? get status; String? get description;
/// Create a copy of MenuItemRowResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuItemRowResponseModelCopyWith<MenuItemRowResponseModel> get copyWith => _$MenuItemRowResponseModelCopyWithImpl<MenuItemRowResponseModel>(this as MenuItemRowResponseModel, _$identity);

  /// Serializes this MenuItemRowResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuItemRowResponseModel&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageThumbUrl, imageThumbUrl) || other.imageThumbUrl == imageThumbUrl)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.unitsSold, unitsSold) || other.unitsSold == unitsSold)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,itemName,imagePath,imageUrl,imageThumbUrl,categoryId,categoryName,sellingPrice,costPrice,unitsSold,revenue,status,description);

@override
String toString() {
  return 'MenuItemRowResponseModel(itemId: $itemId, itemName: $itemName, imagePath: $imagePath, imageUrl: $imageUrl, imageThumbUrl: $imageThumbUrl, categoryId: $categoryId, categoryName: $categoryName, sellingPrice: $sellingPrice, costPrice: $costPrice, unitsSold: $unitsSold, revenue: $revenue, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class $MenuItemRowResponseModelCopyWith<$Res>  {
  factory $MenuItemRowResponseModelCopyWith(MenuItemRowResponseModel value, $Res Function(MenuItemRowResponseModel) _then) = _$MenuItemRowResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_id') String itemId,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_path') String? imagePath,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'image_thumb_url') String? imageThumbUrl,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'selling_price') num sellingPrice,@JsonKey(name: 'cost_price') num? costPrice,@JsonKey(name: 'units_sold') num? unitsSold, num? revenue, String? status, String? description
});




}
/// @nodoc
class _$MenuItemRowResponseModelCopyWithImpl<$Res>
    implements $MenuItemRowResponseModelCopyWith<$Res> {
  _$MenuItemRowResponseModelCopyWithImpl(this._self, this._then);

  final MenuItemRowResponseModel _self;
  final $Res Function(MenuItemRowResponseModel) _then;

/// Create a copy of MenuItemRowResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? itemName = null,Object? imagePath = freezed,Object? imageUrl = freezed,Object? imageThumbUrl = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? sellingPrice = null,Object? costPrice = freezed,Object? unitsSold = freezed,Object? revenue = freezed,Object? status = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageThumbUrl: freezed == imageThumbUrl ? _self.imageThumbUrl : imageThumbUrl // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as num,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as num?,unitsSold: freezed == unitsSold ? _self.unitsSold : unitsSold // ignore: cast_nullable_to_non_nullable
as num?,revenue: freezed == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuItemRowResponseModel].
extension MenuItemRowResponseModelPatterns on MenuItemRowResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuItemRowResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuItemRowResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuItemRowResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuItemRowResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuItemRowResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuItemRowResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_path')  String? imagePath, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'cost_price')  num? costPrice, @JsonKey(name: 'units_sold')  num? unitsSold,  num? revenue,  String? status,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuItemRowResponseModel() when $default != null:
return $default(_that.itemId,_that.itemName,_that.imagePath,_that.imageUrl,_that.imageThumbUrl,_that.categoryId,_that.categoryName,_that.sellingPrice,_that.costPrice,_that.unitsSold,_that.revenue,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_path')  String? imagePath, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'cost_price')  num? costPrice, @JsonKey(name: 'units_sold')  num? unitsSold,  num? revenue,  String? status,  String? description)  $default,) {final _that = this;
switch (_that) {
case _MenuItemRowResponseModel():
return $default(_that.itemId,_that.itemName,_that.imagePath,_that.imageUrl,_that.imageThumbUrl,_that.categoryId,_that.categoryName,_that.sellingPrice,_that.costPrice,_that.unitsSold,_that.revenue,_that.status,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_path')  String? imagePath, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'cost_price')  num? costPrice, @JsonKey(name: 'units_sold')  num? unitsSold,  num? revenue,  String? status,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _MenuItemRowResponseModel() when $default != null:
return $default(_that.itemId,_that.itemName,_that.imagePath,_that.imageUrl,_that.imageThumbUrl,_that.categoryId,_that.categoryName,_that.sellingPrice,_that.costPrice,_that.unitsSold,_that.revenue,_that.status,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuItemRowResponseModel extends MenuItemRowResponseModel {
  const _MenuItemRowResponseModel({@JsonKey(name: 'item_id') required this.itemId, @JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'image_path') this.imagePath, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'image_thumb_url') this.imageThumbUrl, @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'selling_price') required this.sellingPrice, @JsonKey(name: 'cost_price') this.costPrice, @JsonKey(name: 'units_sold') this.unitsSold, this.revenue, this.status, this.description}): super._();
  factory _MenuItemRowResponseModel.fromJson(Map<String, dynamic> json) => _$MenuItemRowResponseModelFromJson(json);

@override@JsonKey(name: 'item_id') final  String itemId;
@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'image_path') final  String? imagePath;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'image_thumb_url') final  String? imageThumbUrl;
@override@JsonKey(name: 'category_id') final  String? categoryId;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'selling_price') final  num sellingPrice;
@override@JsonKey(name: 'cost_price') final  num? costPrice;
@override@JsonKey(name: 'units_sold') final  num? unitsSold;
@override final  num? revenue;
@override final  String? status;
@override final  String? description;

/// Create a copy of MenuItemRowResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuItemRowResponseModelCopyWith<_MenuItemRowResponseModel> get copyWith => __$MenuItemRowResponseModelCopyWithImpl<_MenuItemRowResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuItemRowResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuItemRowResponseModel&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageThumbUrl, imageThumbUrl) || other.imageThumbUrl == imageThumbUrl)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.costPrice, costPrice) || other.costPrice == costPrice)&&(identical(other.unitsSold, unitsSold) || other.unitsSold == unitsSold)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,itemName,imagePath,imageUrl,imageThumbUrl,categoryId,categoryName,sellingPrice,costPrice,unitsSold,revenue,status,description);

@override
String toString() {
  return 'MenuItemRowResponseModel(itemId: $itemId, itemName: $itemName, imagePath: $imagePath, imageUrl: $imageUrl, imageThumbUrl: $imageThumbUrl, categoryId: $categoryId, categoryName: $categoryName, sellingPrice: $sellingPrice, costPrice: $costPrice, unitsSold: $unitsSold, revenue: $revenue, status: $status, description: $description)';
}


}

/// @nodoc
abstract mixin class _$MenuItemRowResponseModelCopyWith<$Res> implements $MenuItemRowResponseModelCopyWith<$Res> {
  factory _$MenuItemRowResponseModelCopyWith(_MenuItemRowResponseModel value, $Res Function(_MenuItemRowResponseModel) _then) = __$MenuItemRowResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_id') String itemId,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_path') String? imagePath,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'image_thumb_url') String? imageThumbUrl,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'selling_price') num sellingPrice,@JsonKey(name: 'cost_price') num? costPrice,@JsonKey(name: 'units_sold') num? unitsSold, num? revenue, String? status, String? description
});




}
/// @nodoc
class __$MenuItemRowResponseModelCopyWithImpl<$Res>
    implements _$MenuItemRowResponseModelCopyWith<$Res> {
  __$MenuItemRowResponseModelCopyWithImpl(this._self, this._then);

  final _MenuItemRowResponseModel _self;
  final $Res Function(_MenuItemRowResponseModel) _then;

/// Create a copy of MenuItemRowResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,Object? imagePath = freezed,Object? imageUrl = freezed,Object? imageThumbUrl = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? sellingPrice = null,Object? costPrice = freezed,Object? unitsSold = freezed,Object? revenue = freezed,Object? status = freezed,Object? description = freezed,}) {
  return _then(_MenuItemRowResponseModel(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageThumbUrl: freezed == imageThumbUrl ? _self.imageThumbUrl : imageThumbUrl // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as num,costPrice: freezed == costPrice ? _self.costPrice : costPrice // ignore: cast_nullable_to_non_nullable
as num?,unitsSold: freezed == unitsSold ? _self.unitsSold : unitsSold // ignore: cast_nullable_to_non_nullable
as num?,revenue: freezed == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MenuSummaryResponseModel {

@JsonKey(name: 'best_seller_item_name') String? get bestSellerItemName;@JsonKey(name: 'best_seller_units_sold') num? get bestSellerUnitsSold;@JsonKey(name: 'most_profitable_item_name') String? get mostProfitableItemName;@JsonKey(name: 'most_profitable_margin_percent') num? get mostProfitableMarginPercent;
/// Create a copy of MenuSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuSummaryResponseModelCopyWith<MenuSummaryResponseModel> get copyWith => _$MenuSummaryResponseModelCopyWithImpl<MenuSummaryResponseModel>(this as MenuSummaryResponseModel, _$identity);

  /// Serializes this MenuSummaryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuSummaryResponseModel&&(identical(other.bestSellerItemName, bestSellerItemName) || other.bestSellerItemName == bestSellerItemName)&&(identical(other.bestSellerUnitsSold, bestSellerUnitsSold) || other.bestSellerUnitsSold == bestSellerUnitsSold)&&(identical(other.mostProfitableItemName, mostProfitableItemName) || other.mostProfitableItemName == mostProfitableItemName)&&(identical(other.mostProfitableMarginPercent, mostProfitableMarginPercent) || other.mostProfitableMarginPercent == mostProfitableMarginPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bestSellerItemName,bestSellerUnitsSold,mostProfitableItemName,mostProfitableMarginPercent);

@override
String toString() {
  return 'MenuSummaryResponseModel(bestSellerItemName: $bestSellerItemName, bestSellerUnitsSold: $bestSellerUnitsSold, mostProfitableItemName: $mostProfitableItemName, mostProfitableMarginPercent: $mostProfitableMarginPercent)';
}


}

/// @nodoc
abstract mixin class $MenuSummaryResponseModelCopyWith<$Res>  {
  factory $MenuSummaryResponseModelCopyWith(MenuSummaryResponseModel value, $Res Function(MenuSummaryResponseModel) _then) = _$MenuSummaryResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'best_seller_item_name') String? bestSellerItemName,@JsonKey(name: 'best_seller_units_sold') num? bestSellerUnitsSold,@JsonKey(name: 'most_profitable_item_name') String? mostProfitableItemName,@JsonKey(name: 'most_profitable_margin_percent') num? mostProfitableMarginPercent
});




}
/// @nodoc
class _$MenuSummaryResponseModelCopyWithImpl<$Res>
    implements $MenuSummaryResponseModelCopyWith<$Res> {
  _$MenuSummaryResponseModelCopyWithImpl(this._self, this._then);

  final MenuSummaryResponseModel _self;
  final $Res Function(MenuSummaryResponseModel) _then;

/// Create a copy of MenuSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bestSellerItemName = freezed,Object? bestSellerUnitsSold = freezed,Object? mostProfitableItemName = freezed,Object? mostProfitableMarginPercent = freezed,}) {
  return _then(_self.copyWith(
bestSellerItemName: freezed == bestSellerItemName ? _self.bestSellerItemName : bestSellerItemName // ignore: cast_nullable_to_non_nullable
as String?,bestSellerUnitsSold: freezed == bestSellerUnitsSold ? _self.bestSellerUnitsSold : bestSellerUnitsSold // ignore: cast_nullable_to_non_nullable
as num?,mostProfitableItemName: freezed == mostProfitableItemName ? _self.mostProfitableItemName : mostProfitableItemName // ignore: cast_nullable_to_non_nullable
as String?,mostProfitableMarginPercent: freezed == mostProfitableMarginPercent ? _self.mostProfitableMarginPercent : mostProfitableMarginPercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuSummaryResponseModel].
extension MenuSummaryResponseModelPatterns on MenuSummaryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuSummaryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuSummaryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuSummaryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuSummaryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'best_seller_item_name')  String? bestSellerItemName, @JsonKey(name: 'best_seller_units_sold')  num? bestSellerUnitsSold, @JsonKey(name: 'most_profitable_item_name')  String? mostProfitableItemName, @JsonKey(name: 'most_profitable_margin_percent')  num? mostProfitableMarginPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuSummaryResponseModel() when $default != null:
return $default(_that.bestSellerItemName,_that.bestSellerUnitsSold,_that.mostProfitableItemName,_that.mostProfitableMarginPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'best_seller_item_name')  String? bestSellerItemName, @JsonKey(name: 'best_seller_units_sold')  num? bestSellerUnitsSold, @JsonKey(name: 'most_profitable_item_name')  String? mostProfitableItemName, @JsonKey(name: 'most_profitable_margin_percent')  num? mostProfitableMarginPercent)  $default,) {final _that = this;
switch (_that) {
case _MenuSummaryResponseModel():
return $default(_that.bestSellerItemName,_that.bestSellerUnitsSold,_that.mostProfitableItemName,_that.mostProfitableMarginPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'best_seller_item_name')  String? bestSellerItemName, @JsonKey(name: 'best_seller_units_sold')  num? bestSellerUnitsSold, @JsonKey(name: 'most_profitable_item_name')  String? mostProfitableItemName, @JsonKey(name: 'most_profitable_margin_percent')  num? mostProfitableMarginPercent)?  $default,) {final _that = this;
switch (_that) {
case _MenuSummaryResponseModel() when $default != null:
return $default(_that.bestSellerItemName,_that.bestSellerUnitsSold,_that.mostProfitableItemName,_that.mostProfitableMarginPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuSummaryResponseModel extends MenuSummaryResponseModel {
  const _MenuSummaryResponseModel({@JsonKey(name: 'best_seller_item_name') this.bestSellerItemName, @JsonKey(name: 'best_seller_units_sold') this.bestSellerUnitsSold, @JsonKey(name: 'most_profitable_item_name') this.mostProfitableItemName, @JsonKey(name: 'most_profitable_margin_percent') this.mostProfitableMarginPercent}): super._();
  factory _MenuSummaryResponseModel.fromJson(Map<String, dynamic> json) => _$MenuSummaryResponseModelFromJson(json);

@override@JsonKey(name: 'best_seller_item_name') final  String? bestSellerItemName;
@override@JsonKey(name: 'best_seller_units_sold') final  num? bestSellerUnitsSold;
@override@JsonKey(name: 'most_profitable_item_name') final  String? mostProfitableItemName;
@override@JsonKey(name: 'most_profitable_margin_percent') final  num? mostProfitableMarginPercent;

/// Create a copy of MenuSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuSummaryResponseModelCopyWith<_MenuSummaryResponseModel> get copyWith => __$MenuSummaryResponseModelCopyWithImpl<_MenuSummaryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuSummaryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuSummaryResponseModel&&(identical(other.bestSellerItemName, bestSellerItemName) || other.bestSellerItemName == bestSellerItemName)&&(identical(other.bestSellerUnitsSold, bestSellerUnitsSold) || other.bestSellerUnitsSold == bestSellerUnitsSold)&&(identical(other.mostProfitableItemName, mostProfitableItemName) || other.mostProfitableItemName == mostProfitableItemName)&&(identical(other.mostProfitableMarginPercent, mostProfitableMarginPercent) || other.mostProfitableMarginPercent == mostProfitableMarginPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bestSellerItemName,bestSellerUnitsSold,mostProfitableItemName,mostProfitableMarginPercent);

@override
String toString() {
  return 'MenuSummaryResponseModel(bestSellerItemName: $bestSellerItemName, bestSellerUnitsSold: $bestSellerUnitsSold, mostProfitableItemName: $mostProfitableItemName, mostProfitableMarginPercent: $mostProfitableMarginPercent)';
}


}

/// @nodoc
abstract mixin class _$MenuSummaryResponseModelCopyWith<$Res> implements $MenuSummaryResponseModelCopyWith<$Res> {
  factory _$MenuSummaryResponseModelCopyWith(_MenuSummaryResponseModel value, $Res Function(_MenuSummaryResponseModel) _then) = __$MenuSummaryResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'best_seller_item_name') String? bestSellerItemName,@JsonKey(name: 'best_seller_units_sold') num? bestSellerUnitsSold,@JsonKey(name: 'most_profitable_item_name') String? mostProfitableItemName,@JsonKey(name: 'most_profitable_margin_percent') num? mostProfitableMarginPercent
});




}
/// @nodoc
class __$MenuSummaryResponseModelCopyWithImpl<$Res>
    implements _$MenuSummaryResponseModelCopyWith<$Res> {
  __$MenuSummaryResponseModelCopyWithImpl(this._self, this._then);

  final _MenuSummaryResponseModel _self;
  final $Res Function(_MenuSummaryResponseModel) _then;

/// Create a copy of MenuSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bestSellerItemName = freezed,Object? bestSellerUnitsSold = freezed,Object? mostProfitableItemName = freezed,Object? mostProfitableMarginPercent = freezed,}) {
  return _then(_MenuSummaryResponseModel(
bestSellerItemName: freezed == bestSellerItemName ? _self.bestSellerItemName : bestSellerItemName // ignore: cast_nullable_to_non_nullable
as String?,bestSellerUnitsSold: freezed == bestSellerUnitsSold ? _self.bestSellerUnitsSold : bestSellerUnitsSold // ignore: cast_nullable_to_non_nullable
as num?,mostProfitableItemName: freezed == mostProfitableItemName ? _self.mostProfitableItemName : mostProfitableItemName // ignore: cast_nullable_to_non_nullable
as String?,mostProfitableMarginPercent: freezed == mostProfitableMarginPercent ? _self.mostProfitableMarginPercent : mostProfitableMarginPercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$MenuItemPerformanceResponseModel {

@JsonKey(name: 'item_id') String get itemId;@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'image_path') String? get imagePath;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'image_thumb_url') String? get imageThumbUrl;@JsonKey(name: 'category_id') String? get categoryId;@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'selling_price') num get sellingPrice;@JsonKey(name: 'estimated_cost') num? get estimatedCost;@JsonKey(name: 'food_cost_percent') num? get foodCostPercent;@JsonKey(name: 'contribution_per_unit') num? get contributionPerUnit;@JsonKey(name: 'units_sold') num get unitsSold; num get revenue;@JsonKey(name: 'estimated_total_cost') num? get estimatedTotalCost;@JsonKey(name: 'total_contribution') num? get totalContribution;@JsonKey(name: 'orders_containing_item') int get ordersContainingItem;@JsonKey(name: 'previous_units_sold') num get previousUnitsSold;@JsonKey(name: 'units_sold_change_percent') num? get unitsSoldChangePercent; String? get status;
/// Create a copy of MenuItemPerformanceResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuItemPerformanceResponseModelCopyWith<MenuItemPerformanceResponseModel> get copyWith => _$MenuItemPerformanceResponseModelCopyWithImpl<MenuItemPerformanceResponseModel>(this as MenuItemPerformanceResponseModel, _$identity);

  /// Serializes this MenuItemPerformanceResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuItemPerformanceResponseModel&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageThumbUrl, imageThumbUrl) || other.imageThumbUrl == imageThumbUrl)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.estimatedCost, estimatedCost) || other.estimatedCost == estimatedCost)&&(identical(other.foodCostPercent, foodCostPercent) || other.foodCostPercent == foodCostPercent)&&(identical(other.contributionPerUnit, contributionPerUnit) || other.contributionPerUnit == contributionPerUnit)&&(identical(other.unitsSold, unitsSold) || other.unitsSold == unitsSold)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.estimatedTotalCost, estimatedTotalCost) || other.estimatedTotalCost == estimatedTotalCost)&&(identical(other.totalContribution, totalContribution) || other.totalContribution == totalContribution)&&(identical(other.ordersContainingItem, ordersContainingItem) || other.ordersContainingItem == ordersContainingItem)&&(identical(other.previousUnitsSold, previousUnitsSold) || other.previousUnitsSold == previousUnitsSold)&&(identical(other.unitsSoldChangePercent, unitsSoldChangePercent) || other.unitsSoldChangePercent == unitsSoldChangePercent)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,itemId,itemName,imagePath,imageUrl,imageThumbUrl,categoryId,categoryName,sellingPrice,estimatedCost,foodCostPercent,contributionPerUnit,unitsSold,revenue,estimatedTotalCost,totalContribution,ordersContainingItem,previousUnitsSold,unitsSoldChangePercent,status]);

@override
String toString() {
  return 'MenuItemPerformanceResponseModel(itemId: $itemId, itemName: $itemName, imagePath: $imagePath, imageUrl: $imageUrl, imageThumbUrl: $imageThumbUrl, categoryId: $categoryId, categoryName: $categoryName, sellingPrice: $sellingPrice, estimatedCost: $estimatedCost, foodCostPercent: $foodCostPercent, contributionPerUnit: $contributionPerUnit, unitsSold: $unitsSold, revenue: $revenue, estimatedTotalCost: $estimatedTotalCost, totalContribution: $totalContribution, ordersContainingItem: $ordersContainingItem, previousUnitsSold: $previousUnitsSold, unitsSoldChangePercent: $unitsSoldChangePercent, status: $status)';
}


}

/// @nodoc
abstract mixin class $MenuItemPerformanceResponseModelCopyWith<$Res>  {
  factory $MenuItemPerformanceResponseModelCopyWith(MenuItemPerformanceResponseModel value, $Res Function(MenuItemPerformanceResponseModel) _then) = _$MenuItemPerformanceResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_id') String itemId,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_path') String? imagePath,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'image_thumb_url') String? imageThumbUrl,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'selling_price') num sellingPrice,@JsonKey(name: 'estimated_cost') num? estimatedCost,@JsonKey(name: 'food_cost_percent') num? foodCostPercent,@JsonKey(name: 'contribution_per_unit') num? contributionPerUnit,@JsonKey(name: 'units_sold') num unitsSold, num revenue,@JsonKey(name: 'estimated_total_cost') num? estimatedTotalCost,@JsonKey(name: 'total_contribution') num? totalContribution,@JsonKey(name: 'orders_containing_item') int ordersContainingItem,@JsonKey(name: 'previous_units_sold') num previousUnitsSold,@JsonKey(name: 'units_sold_change_percent') num? unitsSoldChangePercent, String? status
});




}
/// @nodoc
class _$MenuItemPerformanceResponseModelCopyWithImpl<$Res>
    implements $MenuItemPerformanceResponseModelCopyWith<$Res> {
  _$MenuItemPerformanceResponseModelCopyWithImpl(this._self, this._then);

  final MenuItemPerformanceResponseModel _self;
  final $Res Function(MenuItemPerformanceResponseModel) _then;

/// Create a copy of MenuItemPerformanceResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? itemName = null,Object? imagePath = freezed,Object? imageUrl = freezed,Object? imageThumbUrl = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? sellingPrice = null,Object? estimatedCost = freezed,Object? foodCostPercent = freezed,Object? contributionPerUnit = freezed,Object? unitsSold = null,Object? revenue = null,Object? estimatedTotalCost = freezed,Object? totalContribution = freezed,Object? ordersContainingItem = null,Object? previousUnitsSold = null,Object? unitsSoldChangePercent = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageThumbUrl: freezed == imageThumbUrl ? _self.imageThumbUrl : imageThumbUrl // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as num,estimatedCost: freezed == estimatedCost ? _self.estimatedCost : estimatedCost // ignore: cast_nullable_to_non_nullable
as num?,foodCostPercent: freezed == foodCostPercent ? _self.foodCostPercent : foodCostPercent // ignore: cast_nullable_to_non_nullable
as num?,contributionPerUnit: freezed == contributionPerUnit ? _self.contributionPerUnit : contributionPerUnit // ignore: cast_nullable_to_non_nullable
as num?,unitsSold: null == unitsSold ? _self.unitsSold : unitsSold // ignore: cast_nullable_to_non_nullable
as num,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num,estimatedTotalCost: freezed == estimatedTotalCost ? _self.estimatedTotalCost : estimatedTotalCost // ignore: cast_nullable_to_non_nullable
as num?,totalContribution: freezed == totalContribution ? _self.totalContribution : totalContribution // ignore: cast_nullable_to_non_nullable
as num?,ordersContainingItem: null == ordersContainingItem ? _self.ordersContainingItem : ordersContainingItem // ignore: cast_nullable_to_non_nullable
as int,previousUnitsSold: null == previousUnitsSold ? _self.previousUnitsSold : previousUnitsSold // ignore: cast_nullable_to_non_nullable
as num,unitsSoldChangePercent: freezed == unitsSoldChangePercent ? _self.unitsSoldChangePercent : unitsSoldChangePercent // ignore: cast_nullable_to_non_nullable
as num?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuItemPerformanceResponseModel].
extension MenuItemPerformanceResponseModelPatterns on MenuItemPerformanceResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuItemPerformanceResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuItemPerformanceResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuItemPerformanceResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MenuItemPerformanceResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuItemPerformanceResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MenuItemPerformanceResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_path')  String? imagePath, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'estimated_cost')  num? estimatedCost, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'contribution_per_unit')  num? contributionPerUnit, @JsonKey(name: 'units_sold')  num unitsSold,  num revenue, @JsonKey(name: 'estimated_total_cost')  num? estimatedTotalCost, @JsonKey(name: 'total_contribution')  num? totalContribution, @JsonKey(name: 'orders_containing_item')  int ordersContainingItem, @JsonKey(name: 'previous_units_sold')  num previousUnitsSold, @JsonKey(name: 'units_sold_change_percent')  num? unitsSoldChangePercent,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuItemPerformanceResponseModel() when $default != null:
return $default(_that.itemId,_that.itemName,_that.imagePath,_that.imageUrl,_that.imageThumbUrl,_that.categoryId,_that.categoryName,_that.sellingPrice,_that.estimatedCost,_that.foodCostPercent,_that.contributionPerUnit,_that.unitsSold,_that.revenue,_that.estimatedTotalCost,_that.totalContribution,_that.ordersContainingItem,_that.previousUnitsSold,_that.unitsSoldChangePercent,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_path')  String? imagePath, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'estimated_cost')  num? estimatedCost, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'contribution_per_unit')  num? contributionPerUnit, @JsonKey(name: 'units_sold')  num unitsSold,  num revenue, @JsonKey(name: 'estimated_total_cost')  num? estimatedTotalCost, @JsonKey(name: 'total_contribution')  num? totalContribution, @JsonKey(name: 'orders_containing_item')  int ordersContainingItem, @JsonKey(name: 'previous_units_sold')  num previousUnitsSold, @JsonKey(name: 'units_sold_change_percent')  num? unitsSoldChangePercent,  String? status)  $default,) {final _that = this;
switch (_that) {
case _MenuItemPerformanceResponseModel():
return $default(_that.itemId,_that.itemName,_that.imagePath,_that.imageUrl,_that.imageThumbUrl,_that.categoryId,_that.categoryName,_that.sellingPrice,_that.estimatedCost,_that.foodCostPercent,_that.contributionPerUnit,_that.unitsSold,_that.revenue,_that.estimatedTotalCost,_that.totalContribution,_that.ordersContainingItem,_that.previousUnitsSold,_that.unitsSoldChangePercent,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_id')  String itemId, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'image_path')  String? imagePath, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'image_thumb_url')  String? imageThumbUrl, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'selling_price')  num sellingPrice, @JsonKey(name: 'estimated_cost')  num? estimatedCost, @JsonKey(name: 'food_cost_percent')  num? foodCostPercent, @JsonKey(name: 'contribution_per_unit')  num? contributionPerUnit, @JsonKey(name: 'units_sold')  num unitsSold,  num revenue, @JsonKey(name: 'estimated_total_cost')  num? estimatedTotalCost, @JsonKey(name: 'total_contribution')  num? totalContribution, @JsonKey(name: 'orders_containing_item')  int ordersContainingItem, @JsonKey(name: 'previous_units_sold')  num previousUnitsSold, @JsonKey(name: 'units_sold_change_percent')  num? unitsSoldChangePercent,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _MenuItemPerformanceResponseModel() when $default != null:
return $default(_that.itemId,_that.itemName,_that.imagePath,_that.imageUrl,_that.imageThumbUrl,_that.categoryId,_that.categoryName,_that.sellingPrice,_that.estimatedCost,_that.foodCostPercent,_that.contributionPerUnit,_that.unitsSold,_that.revenue,_that.estimatedTotalCost,_that.totalContribution,_that.ordersContainingItem,_that.previousUnitsSold,_that.unitsSoldChangePercent,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuItemPerformanceResponseModel extends MenuItemPerformanceResponseModel {
  const _MenuItemPerformanceResponseModel({@JsonKey(name: 'item_id') required this.itemId, @JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'image_path') this.imagePath, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'image_thumb_url') this.imageThumbUrl, @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'selling_price') required this.sellingPrice, @JsonKey(name: 'estimated_cost') this.estimatedCost, @JsonKey(name: 'food_cost_percent') this.foodCostPercent, @JsonKey(name: 'contribution_per_unit') this.contributionPerUnit, @JsonKey(name: 'units_sold') this.unitsSold = 0, this.revenue = 0, @JsonKey(name: 'estimated_total_cost') this.estimatedTotalCost, @JsonKey(name: 'total_contribution') this.totalContribution, @JsonKey(name: 'orders_containing_item') this.ordersContainingItem = 0, @JsonKey(name: 'previous_units_sold') this.previousUnitsSold = 0, @JsonKey(name: 'units_sold_change_percent') this.unitsSoldChangePercent, this.status}): super._();
  factory _MenuItemPerformanceResponseModel.fromJson(Map<String, dynamic> json) => _$MenuItemPerformanceResponseModelFromJson(json);

@override@JsonKey(name: 'item_id') final  String itemId;
@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'image_path') final  String? imagePath;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'image_thumb_url') final  String? imageThumbUrl;
@override@JsonKey(name: 'category_id') final  String? categoryId;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'selling_price') final  num sellingPrice;
@override@JsonKey(name: 'estimated_cost') final  num? estimatedCost;
@override@JsonKey(name: 'food_cost_percent') final  num? foodCostPercent;
@override@JsonKey(name: 'contribution_per_unit') final  num? contributionPerUnit;
@override@JsonKey(name: 'units_sold') final  num unitsSold;
@override@JsonKey() final  num revenue;
@override@JsonKey(name: 'estimated_total_cost') final  num? estimatedTotalCost;
@override@JsonKey(name: 'total_contribution') final  num? totalContribution;
@override@JsonKey(name: 'orders_containing_item') final  int ordersContainingItem;
@override@JsonKey(name: 'previous_units_sold') final  num previousUnitsSold;
@override@JsonKey(name: 'units_sold_change_percent') final  num? unitsSoldChangePercent;
@override final  String? status;

/// Create a copy of MenuItemPerformanceResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuItemPerformanceResponseModelCopyWith<_MenuItemPerformanceResponseModel> get copyWith => __$MenuItemPerformanceResponseModelCopyWithImpl<_MenuItemPerformanceResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuItemPerformanceResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuItemPerformanceResponseModel&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageThumbUrl, imageThumbUrl) || other.imageThumbUrl == imageThumbUrl)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.sellingPrice, sellingPrice) || other.sellingPrice == sellingPrice)&&(identical(other.estimatedCost, estimatedCost) || other.estimatedCost == estimatedCost)&&(identical(other.foodCostPercent, foodCostPercent) || other.foodCostPercent == foodCostPercent)&&(identical(other.contributionPerUnit, contributionPerUnit) || other.contributionPerUnit == contributionPerUnit)&&(identical(other.unitsSold, unitsSold) || other.unitsSold == unitsSold)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.estimatedTotalCost, estimatedTotalCost) || other.estimatedTotalCost == estimatedTotalCost)&&(identical(other.totalContribution, totalContribution) || other.totalContribution == totalContribution)&&(identical(other.ordersContainingItem, ordersContainingItem) || other.ordersContainingItem == ordersContainingItem)&&(identical(other.previousUnitsSold, previousUnitsSold) || other.previousUnitsSold == previousUnitsSold)&&(identical(other.unitsSoldChangePercent, unitsSoldChangePercent) || other.unitsSoldChangePercent == unitsSoldChangePercent)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,itemId,itemName,imagePath,imageUrl,imageThumbUrl,categoryId,categoryName,sellingPrice,estimatedCost,foodCostPercent,contributionPerUnit,unitsSold,revenue,estimatedTotalCost,totalContribution,ordersContainingItem,previousUnitsSold,unitsSoldChangePercent,status]);

@override
String toString() {
  return 'MenuItemPerformanceResponseModel(itemId: $itemId, itemName: $itemName, imagePath: $imagePath, imageUrl: $imageUrl, imageThumbUrl: $imageThumbUrl, categoryId: $categoryId, categoryName: $categoryName, sellingPrice: $sellingPrice, estimatedCost: $estimatedCost, foodCostPercent: $foodCostPercent, contributionPerUnit: $contributionPerUnit, unitsSold: $unitsSold, revenue: $revenue, estimatedTotalCost: $estimatedTotalCost, totalContribution: $totalContribution, ordersContainingItem: $ordersContainingItem, previousUnitsSold: $previousUnitsSold, unitsSoldChangePercent: $unitsSoldChangePercent, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MenuItemPerformanceResponseModelCopyWith<$Res> implements $MenuItemPerformanceResponseModelCopyWith<$Res> {
  factory _$MenuItemPerformanceResponseModelCopyWith(_MenuItemPerformanceResponseModel value, $Res Function(_MenuItemPerformanceResponseModel) _then) = __$MenuItemPerformanceResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_id') String itemId,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'image_path') String? imagePath,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'image_thumb_url') String? imageThumbUrl,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'selling_price') num sellingPrice,@JsonKey(name: 'estimated_cost') num? estimatedCost,@JsonKey(name: 'food_cost_percent') num? foodCostPercent,@JsonKey(name: 'contribution_per_unit') num? contributionPerUnit,@JsonKey(name: 'units_sold') num unitsSold, num revenue,@JsonKey(name: 'estimated_total_cost') num? estimatedTotalCost,@JsonKey(name: 'total_contribution') num? totalContribution,@JsonKey(name: 'orders_containing_item') int ordersContainingItem,@JsonKey(name: 'previous_units_sold') num previousUnitsSold,@JsonKey(name: 'units_sold_change_percent') num? unitsSoldChangePercent, String? status
});




}
/// @nodoc
class __$MenuItemPerformanceResponseModelCopyWithImpl<$Res>
    implements _$MenuItemPerformanceResponseModelCopyWith<$Res> {
  __$MenuItemPerformanceResponseModelCopyWithImpl(this._self, this._then);

  final _MenuItemPerformanceResponseModel _self;
  final $Res Function(_MenuItemPerformanceResponseModel) _then;

/// Create a copy of MenuItemPerformanceResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,Object? imagePath = freezed,Object? imageUrl = freezed,Object? imageThumbUrl = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? sellingPrice = null,Object? estimatedCost = freezed,Object? foodCostPercent = freezed,Object? contributionPerUnit = freezed,Object? unitsSold = null,Object? revenue = null,Object? estimatedTotalCost = freezed,Object? totalContribution = freezed,Object? ordersContainingItem = null,Object? previousUnitsSold = null,Object? unitsSoldChangePercent = freezed,Object? status = freezed,}) {
  return _then(_MenuItemPerformanceResponseModel(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageThumbUrl: freezed == imageThumbUrl ? _self.imageThumbUrl : imageThumbUrl // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,sellingPrice: null == sellingPrice ? _self.sellingPrice : sellingPrice // ignore: cast_nullable_to_non_nullable
as num,estimatedCost: freezed == estimatedCost ? _self.estimatedCost : estimatedCost // ignore: cast_nullable_to_non_nullable
as num?,foodCostPercent: freezed == foodCostPercent ? _self.foodCostPercent : foodCostPercent // ignore: cast_nullable_to_non_nullable
as num?,contributionPerUnit: freezed == contributionPerUnit ? _self.contributionPerUnit : contributionPerUnit // ignore: cast_nullable_to_non_nullable
as num?,unitsSold: null == unitsSold ? _self.unitsSold : unitsSold // ignore: cast_nullable_to_non_nullable
as num,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as num,estimatedTotalCost: freezed == estimatedTotalCost ? _self.estimatedTotalCost : estimatedTotalCost // ignore: cast_nullable_to_non_nullable
as num?,totalContribution: freezed == totalContribution ? _self.totalContribution : totalContribution // ignore: cast_nullable_to_non_nullable
as num?,ordersContainingItem: null == ordersContainingItem ? _self.ordersContainingItem : ordersContainingItem // ignore: cast_nullable_to_non_nullable
as int,previousUnitsSold: null == previousUnitsSold ? _self.previousUnitsSold : previousUnitsSold // ignore: cast_nullable_to_non_nullable
as num,unitsSoldChangePercent: freezed == unitsSoldChangePercent ? _self.unitsSoldChangePercent : unitsSoldChangePercent // ignore: cast_nullable_to_non_nullable
as num?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
