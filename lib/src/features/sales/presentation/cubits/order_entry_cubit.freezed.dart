// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_entry_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderEntryState {

 MenuItemsStatus get itemsStatus; List<MenuItemSnapshot> get items; OrderSubmitStatus get submitStatus; String? get message;
/// Create a copy of OrderEntryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderEntryStateCopyWith<OrderEntryState> get copyWith => _$OrderEntryStateCopyWithImpl<OrderEntryState>(this as OrderEntryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderEntryState&&(identical(other.itemsStatus, itemsStatus) || other.itemsStatus == itemsStatus)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,itemsStatus,const DeepCollectionEquality().hash(items),submitStatus,message);

@override
String toString() {
  return 'OrderEntryState(itemsStatus: $itemsStatus, items: $items, submitStatus: $submitStatus, message: $message)';
}


}

/// @nodoc
abstract mixin class $OrderEntryStateCopyWith<$Res>  {
  factory $OrderEntryStateCopyWith(OrderEntryState value, $Res Function(OrderEntryState) _then) = _$OrderEntryStateCopyWithImpl;
@useResult
$Res call({
 MenuItemsStatus itemsStatus, List<MenuItemSnapshot> items, OrderSubmitStatus submitStatus, String? message
});




}
/// @nodoc
class _$OrderEntryStateCopyWithImpl<$Res>
    implements $OrderEntryStateCopyWith<$Res> {
  _$OrderEntryStateCopyWithImpl(this._self, this._then);

  final OrderEntryState _self;
  final $Res Function(OrderEntryState) _then;

/// Create a copy of OrderEntryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemsStatus = null,Object? items = null,Object? submitStatus = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
itemsStatus: null == itemsStatus ? _self.itemsStatus : itemsStatus // ignore: cast_nullable_to_non_nullable
as MenuItemsStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MenuItemSnapshot>,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as OrderSubmitStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderEntryState].
extension OrderEntryStatePatterns on OrderEntryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderEntryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderEntryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderEntryState value)  $default,){
final _that = this;
switch (_that) {
case _OrderEntryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderEntryState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderEntryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MenuItemsStatus itemsStatus,  List<MenuItemSnapshot> items,  OrderSubmitStatus submitStatus,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderEntryState() when $default != null:
return $default(_that.itemsStatus,_that.items,_that.submitStatus,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MenuItemsStatus itemsStatus,  List<MenuItemSnapshot> items,  OrderSubmitStatus submitStatus,  String? message)  $default,) {final _that = this;
switch (_that) {
case _OrderEntryState():
return $default(_that.itemsStatus,_that.items,_that.submitStatus,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MenuItemsStatus itemsStatus,  List<MenuItemSnapshot> items,  OrderSubmitStatus submitStatus,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _OrderEntryState() when $default != null:
return $default(_that.itemsStatus,_that.items,_that.submitStatus,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _OrderEntryState implements OrderEntryState {
  const _OrderEntryState({this.itemsStatus = MenuItemsStatus.loading, final  List<MenuItemSnapshot> items = const <MenuItemSnapshot>[], this.submitStatus = OrderSubmitStatus.idle, this.message}): _items = items;
  

@override@JsonKey() final  MenuItemsStatus itemsStatus;
 final  List<MenuItemSnapshot> _items;
@override@JsonKey() List<MenuItemSnapshot> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  OrderSubmitStatus submitStatus;
@override final  String? message;

/// Create a copy of OrderEntryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderEntryStateCopyWith<_OrderEntryState> get copyWith => __$OrderEntryStateCopyWithImpl<_OrderEntryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderEntryState&&(identical(other.itemsStatus, itemsStatus) || other.itemsStatus == itemsStatus)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,itemsStatus,const DeepCollectionEquality().hash(_items),submitStatus,message);

@override
String toString() {
  return 'OrderEntryState(itemsStatus: $itemsStatus, items: $items, submitStatus: $submitStatus, message: $message)';
}


}

/// @nodoc
abstract mixin class _$OrderEntryStateCopyWith<$Res> implements $OrderEntryStateCopyWith<$Res> {
  factory _$OrderEntryStateCopyWith(_OrderEntryState value, $Res Function(_OrderEntryState) _then) = __$OrderEntryStateCopyWithImpl;
@override @useResult
$Res call({
 MenuItemsStatus itemsStatus, List<MenuItemSnapshot> items, OrderSubmitStatus submitStatus, String? message
});




}
/// @nodoc
class __$OrderEntryStateCopyWithImpl<$Res>
    implements _$OrderEntryStateCopyWith<$Res> {
  __$OrderEntryStateCopyWithImpl(this._self, this._then);

  final _OrderEntryState _self;
  final $Res Function(_OrderEntryState) _then;

/// Create a copy of OrderEntryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemsStatus = null,Object? items = null,Object? submitStatus = null,Object? message = freezed,}) {
  return _then(_OrderEntryState(
itemsStatus: null == itemsStatus ? _self.itemsStatus : itemsStatus // ignore: cast_nullable_to_non_nullable
as MenuItemsStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MenuItemSnapshot>,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as OrderSubmitStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
