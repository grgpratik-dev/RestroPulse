// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wastage_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WastageRequestModel {

@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'estimated_loss') num get estimatedLoss; String get reason; num? get quantity; String? get unit;@JsonKey(name: 'wastage_date') String get wastageDate; String? get notes;
/// Create a copy of WastageRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WastageRequestModelCopyWith<WastageRequestModel> get copyWith => _$WastageRequestModelCopyWithImpl<WastageRequestModel>(this as WastageRequestModel, _$identity);

  /// Serializes this WastageRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WastageRequestModel&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.wastageDate, wastageDate) || other.wastageDate == wastageDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemName,estimatedLoss,reason,quantity,unit,wastageDate,notes);

@override
String toString() {
  return 'WastageRequestModel(itemName: $itemName, estimatedLoss: $estimatedLoss, reason: $reason, quantity: $quantity, unit: $unit, wastageDate: $wastageDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $WastageRequestModelCopyWith<$Res>  {
  factory $WastageRequestModelCopyWith(WastageRequestModel value, $Res Function(WastageRequestModel) _then) = _$WastageRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'estimated_loss') num estimatedLoss, String reason, num? quantity, String? unit,@JsonKey(name: 'wastage_date') String wastageDate, String? notes
});




}
/// @nodoc
class _$WastageRequestModelCopyWithImpl<$Res>
    implements $WastageRequestModelCopyWith<$Res> {
  _$WastageRequestModelCopyWithImpl(this._self, this._then);

  final WastageRequestModel _self;
  final $Res Function(WastageRequestModel) _then;

/// Create a copy of WastageRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemName = null,Object? estimatedLoss = null,Object? reason = null,Object? quantity = freezed,Object? unit = freezed,Object? wastageDate = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,estimatedLoss: null == estimatedLoss ? _self.estimatedLoss : estimatedLoss // ignore: cast_nullable_to_non_nullable
as num,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,wastageDate: null == wastageDate ? _self.wastageDate : wastageDate // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WastageRequestModel].
extension WastageRequestModelPatterns on WastageRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WastageRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WastageRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WastageRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _WastageRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WastageRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _WastageRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'estimated_loss')  num estimatedLoss,  String reason,  num? quantity,  String? unit, @JsonKey(name: 'wastage_date')  String wastageDate,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WastageRequestModel() when $default != null:
return $default(_that.itemName,_that.estimatedLoss,_that.reason,_that.quantity,_that.unit,_that.wastageDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'estimated_loss')  num estimatedLoss,  String reason,  num? quantity,  String? unit, @JsonKey(name: 'wastage_date')  String wastageDate,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WastageRequestModel():
return $default(_that.itemName,_that.estimatedLoss,_that.reason,_that.quantity,_that.unit,_that.wastageDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'estimated_loss')  num estimatedLoss,  String reason,  num? quantity,  String? unit, @JsonKey(name: 'wastage_date')  String wastageDate,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WastageRequestModel() when $default != null:
return $default(_that.itemName,_that.estimatedLoss,_that.reason,_that.quantity,_that.unit,_that.wastageDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WastageRequestModel implements WastageRequestModel {
  const _WastageRequestModel({@JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'estimated_loss') required this.estimatedLoss, required this.reason, this.quantity, this.unit, @JsonKey(name: 'wastage_date') required this.wastageDate, this.notes});
  factory _WastageRequestModel.fromJson(Map<String, dynamic> json) => _$WastageRequestModelFromJson(json);

@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'estimated_loss') final  num estimatedLoss;
@override final  String reason;
@override final  num? quantity;
@override final  String? unit;
@override@JsonKey(name: 'wastage_date') final  String wastageDate;
@override final  String? notes;

/// Create a copy of WastageRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WastageRequestModelCopyWith<_WastageRequestModel> get copyWith => __$WastageRequestModelCopyWithImpl<_WastageRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WastageRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WastageRequestModel&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.wastageDate, wastageDate) || other.wastageDate == wastageDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemName,estimatedLoss,reason,quantity,unit,wastageDate,notes);

@override
String toString() {
  return 'WastageRequestModel(itemName: $itemName, estimatedLoss: $estimatedLoss, reason: $reason, quantity: $quantity, unit: $unit, wastageDate: $wastageDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WastageRequestModelCopyWith<$Res> implements $WastageRequestModelCopyWith<$Res> {
  factory _$WastageRequestModelCopyWith(_WastageRequestModel value, $Res Function(_WastageRequestModel) _then) = __$WastageRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'estimated_loss') num estimatedLoss, String reason, num? quantity, String? unit,@JsonKey(name: 'wastage_date') String wastageDate, String? notes
});




}
/// @nodoc
class __$WastageRequestModelCopyWithImpl<$Res>
    implements _$WastageRequestModelCopyWith<$Res> {
  __$WastageRequestModelCopyWithImpl(this._self, this._then);

  final _WastageRequestModel _self;
  final $Res Function(_WastageRequestModel) _then;

/// Create a copy of WastageRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemName = null,Object? estimatedLoss = null,Object? reason = null,Object? quantity = freezed,Object? unit = freezed,Object? wastageDate = null,Object? notes = freezed,}) {
  return _then(_WastageRequestModel(
itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,estimatedLoss: null == estimatedLoss ? _self.estimatedLoss : estimatedLoss // ignore: cast_nullable_to_non_nullable
as num,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,wastageDate: null == wastageDate ? _self.wastageDate : wastageDate // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
