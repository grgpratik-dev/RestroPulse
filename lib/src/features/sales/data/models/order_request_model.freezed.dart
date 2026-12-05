// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderRequestModel {

 String get channel; List<OrderLineRequestModel> get items;@JsonKey(name: 'discount_amount') num get discountAmount; String? get notes;
/// Create a copy of OrderRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderRequestModelCopyWith<OrderRequestModel> get copyWith => _$OrderRequestModelCopyWithImpl<OrderRequestModel>(this as OrderRequestModel, _$identity);

  /// Serializes this OrderRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderRequestModel&&(identical(other.channel, channel) || other.channel == channel)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,channel,const DeepCollectionEquality().hash(items),discountAmount,notes);

@override
String toString() {
  return 'OrderRequestModel(channel: $channel, items: $items, discountAmount: $discountAmount, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $OrderRequestModelCopyWith<$Res>  {
  factory $OrderRequestModelCopyWith(OrderRequestModel value, $Res Function(OrderRequestModel) _then) = _$OrderRequestModelCopyWithImpl;
@useResult
$Res call({
 String channel, List<OrderLineRequestModel> items,@JsonKey(name: 'discount_amount') num discountAmount, String? notes
});




}
/// @nodoc
class _$OrderRequestModelCopyWithImpl<$Res>
    implements $OrderRequestModelCopyWith<$Res> {
  _$OrderRequestModelCopyWithImpl(this._self, this._then);

  final OrderRequestModel _self;
  final $Res Function(OrderRequestModel) _then;

/// Create a copy of OrderRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? channel = null,Object? items = null,Object? discountAmount = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderLineRequestModel>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as num,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderRequestModel].
extension OrderRequestModelPatterns on OrderRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String channel,  List<OrderLineRequestModel> items, @JsonKey(name: 'discount_amount')  num discountAmount,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderRequestModel() when $default != null:
return $default(_that.channel,_that.items,_that.discountAmount,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String channel,  List<OrderLineRequestModel> items, @JsonKey(name: 'discount_amount')  num discountAmount,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _OrderRequestModel():
return $default(_that.channel,_that.items,_that.discountAmount,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String channel,  List<OrderLineRequestModel> items, @JsonKey(name: 'discount_amount')  num discountAmount,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _OrderRequestModel() when $default != null:
return $default(_that.channel,_that.items,_that.discountAmount,_that.notes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _OrderRequestModel implements OrderRequestModel {
  const _OrderRequestModel({required this.channel, required final  List<OrderLineRequestModel> items, @JsonKey(name: 'discount_amount') required this.discountAmount, this.notes}): _items = items;
  factory _OrderRequestModel.fromJson(Map<String, dynamic> json) => _$OrderRequestModelFromJson(json);

@override final  String channel;
 final  List<OrderLineRequestModel> _items;
@override List<OrderLineRequestModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'discount_amount') final  num discountAmount;
@override final  String? notes;

/// Create a copy of OrderRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderRequestModelCopyWith<_OrderRequestModel> get copyWith => __$OrderRequestModelCopyWithImpl<_OrderRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderRequestModel&&(identical(other.channel, channel) || other.channel == channel)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,channel,const DeepCollectionEquality().hash(_items),discountAmount,notes);

@override
String toString() {
  return 'OrderRequestModel(channel: $channel, items: $items, discountAmount: $discountAmount, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$OrderRequestModelCopyWith<$Res> implements $OrderRequestModelCopyWith<$Res> {
  factory _$OrderRequestModelCopyWith(_OrderRequestModel value, $Res Function(_OrderRequestModel) _then) = __$OrderRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String channel, List<OrderLineRequestModel> items,@JsonKey(name: 'discount_amount') num discountAmount, String? notes
});




}
/// @nodoc
class __$OrderRequestModelCopyWithImpl<$Res>
    implements _$OrderRequestModelCopyWith<$Res> {
  __$OrderRequestModelCopyWithImpl(this._self, this._then);

  final _OrderRequestModel _self;
  final $Res Function(_OrderRequestModel) _then;

/// Create a copy of OrderRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? channel = null,Object? items = null,Object? discountAmount = null,Object? notes = freezed,}) {
  return _then(_OrderRequestModel(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderLineRequestModel>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as num,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderLineRequestModel {

@JsonKey(name: 'menu_item_id') String get menuItemId; int get quantity;
/// Create a copy of OrderLineRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderLineRequestModelCopyWith<OrderLineRequestModel> get copyWith => _$OrderLineRequestModelCopyWithImpl<OrderLineRequestModel>(this as OrderLineRequestModel, _$identity);

  /// Serializes this OrderLineRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderLineRequestModel&&(identical(other.menuItemId, menuItemId) || other.menuItemId == menuItemId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,menuItemId,quantity);

@override
String toString() {
  return 'OrderLineRequestModel(menuItemId: $menuItemId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $OrderLineRequestModelCopyWith<$Res>  {
  factory $OrderLineRequestModelCopyWith(OrderLineRequestModel value, $Res Function(OrderLineRequestModel) _then) = _$OrderLineRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'menu_item_id') String menuItemId, int quantity
});




}
/// @nodoc
class _$OrderLineRequestModelCopyWithImpl<$Res>
    implements $OrderLineRequestModelCopyWith<$Res> {
  _$OrderLineRequestModelCopyWithImpl(this._self, this._then);

  final OrderLineRequestModel _self;
  final $Res Function(OrderLineRequestModel) _then;

/// Create a copy of OrderLineRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? menuItemId = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
menuItemId: null == menuItemId ? _self.menuItemId : menuItemId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderLineRequestModel].
extension OrderLineRequestModelPatterns on OrderLineRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderLineRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderLineRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderLineRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderLineRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderLineRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderLineRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'menu_item_id')  String menuItemId,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderLineRequestModel() when $default != null:
return $default(_that.menuItemId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'menu_item_id')  String menuItemId,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _OrderLineRequestModel():
return $default(_that.menuItemId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'menu_item_id')  String menuItemId,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _OrderLineRequestModel() when $default != null:
return $default(_that.menuItemId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderLineRequestModel implements OrderLineRequestModel {
  const _OrderLineRequestModel({@JsonKey(name: 'menu_item_id') required this.menuItemId, required this.quantity});
  factory _OrderLineRequestModel.fromJson(Map<String, dynamic> json) => _$OrderLineRequestModelFromJson(json);

@override@JsonKey(name: 'menu_item_id') final  String menuItemId;
@override final  int quantity;

/// Create a copy of OrderLineRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderLineRequestModelCopyWith<_OrderLineRequestModel> get copyWith => __$OrderLineRequestModelCopyWithImpl<_OrderLineRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderLineRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderLineRequestModel&&(identical(other.menuItemId, menuItemId) || other.menuItemId == menuItemId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,menuItemId,quantity);

@override
String toString() {
  return 'OrderLineRequestModel(menuItemId: $menuItemId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$OrderLineRequestModelCopyWith<$Res> implements $OrderLineRequestModelCopyWith<$Res> {
  factory _$OrderLineRequestModelCopyWith(_OrderLineRequestModel value, $Res Function(_OrderLineRequestModel) _then) = __$OrderLineRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'menu_item_id') String menuItemId, int quantity
});




}
/// @nodoc
class __$OrderLineRequestModelCopyWithImpl<$Res>
    implements _$OrderLineRequestModelCopyWith<$Res> {
  __$OrderLineRequestModelCopyWithImpl(this._self, this._then);

  final _OrderLineRequestModel _self;
  final $Res Function(_OrderLineRequestModel) _then;

/// Create a copy of OrderLineRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? menuItemId = null,Object? quantity = null,}) {
  return _then(_OrderLineRequestModel(
menuItemId: null == menuItemId ? _self.menuItemId : menuItemId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
