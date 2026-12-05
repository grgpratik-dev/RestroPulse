// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wastage_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WastageSummaryResponseModel {

@JsonKey(name: 'estimated_loss') num get estimatedLoss;@JsonKey(name: 'total_entries') int get totalEntries;@JsonKey(name: 'previous_loss') num get previousLoss;@JsonKey(name: 'loss_change_percent') num? get lossChangePercent;
/// Create a copy of WastageSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WastageSummaryResponseModelCopyWith<WastageSummaryResponseModel> get copyWith => _$WastageSummaryResponseModelCopyWithImpl<WastageSummaryResponseModel>(this as WastageSummaryResponseModel, _$identity);

  /// Serializes this WastageSummaryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WastageSummaryResponseModel&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.totalEntries, totalEntries) || other.totalEntries == totalEntries)&&(identical(other.previousLoss, previousLoss) || other.previousLoss == previousLoss)&&(identical(other.lossChangePercent, lossChangePercent) || other.lossChangePercent == lossChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,estimatedLoss,totalEntries,previousLoss,lossChangePercent);

@override
String toString() {
  return 'WastageSummaryResponseModel(estimatedLoss: $estimatedLoss, totalEntries: $totalEntries, previousLoss: $previousLoss, lossChangePercent: $lossChangePercent)';
}


}

/// @nodoc
abstract mixin class $WastageSummaryResponseModelCopyWith<$Res>  {
  factory $WastageSummaryResponseModelCopyWith(WastageSummaryResponseModel value, $Res Function(WastageSummaryResponseModel) _then) = _$WastageSummaryResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'estimated_loss') num estimatedLoss,@JsonKey(name: 'total_entries') int totalEntries,@JsonKey(name: 'previous_loss') num previousLoss,@JsonKey(name: 'loss_change_percent') num? lossChangePercent
});




}
/// @nodoc
class _$WastageSummaryResponseModelCopyWithImpl<$Res>
    implements $WastageSummaryResponseModelCopyWith<$Res> {
  _$WastageSummaryResponseModelCopyWithImpl(this._self, this._then);

  final WastageSummaryResponseModel _self;
  final $Res Function(WastageSummaryResponseModel) _then;

/// Create a copy of WastageSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? estimatedLoss = null,Object? totalEntries = null,Object? previousLoss = null,Object? lossChangePercent = freezed,}) {
  return _then(_self.copyWith(
estimatedLoss: null == estimatedLoss ? _self.estimatedLoss : estimatedLoss // ignore: cast_nullable_to_non_nullable
as num,totalEntries: null == totalEntries ? _self.totalEntries : totalEntries // ignore: cast_nullable_to_non_nullable
as int,previousLoss: null == previousLoss ? _self.previousLoss : previousLoss // ignore: cast_nullable_to_non_nullable
as num,lossChangePercent: freezed == lossChangePercent ? _self.lossChangePercent : lossChangePercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [WastageSummaryResponseModel].
extension WastageSummaryResponseModelPatterns on WastageSummaryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WastageSummaryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WastageSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WastageSummaryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _WastageSummaryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WastageSummaryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _WastageSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'estimated_loss')  num estimatedLoss, @JsonKey(name: 'total_entries')  int totalEntries, @JsonKey(name: 'previous_loss')  num previousLoss, @JsonKey(name: 'loss_change_percent')  num? lossChangePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WastageSummaryResponseModel() when $default != null:
return $default(_that.estimatedLoss,_that.totalEntries,_that.previousLoss,_that.lossChangePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'estimated_loss')  num estimatedLoss, @JsonKey(name: 'total_entries')  int totalEntries, @JsonKey(name: 'previous_loss')  num previousLoss, @JsonKey(name: 'loss_change_percent')  num? lossChangePercent)  $default,) {final _that = this;
switch (_that) {
case _WastageSummaryResponseModel():
return $default(_that.estimatedLoss,_that.totalEntries,_that.previousLoss,_that.lossChangePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'estimated_loss')  num estimatedLoss, @JsonKey(name: 'total_entries')  int totalEntries, @JsonKey(name: 'previous_loss')  num previousLoss, @JsonKey(name: 'loss_change_percent')  num? lossChangePercent)?  $default,) {final _that = this;
switch (_that) {
case _WastageSummaryResponseModel() when $default != null:
return $default(_that.estimatedLoss,_that.totalEntries,_that.previousLoss,_that.lossChangePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WastageSummaryResponseModel extends WastageSummaryResponseModel {
  const _WastageSummaryResponseModel({@JsonKey(name: 'estimated_loss') required this.estimatedLoss, @JsonKey(name: 'total_entries') required this.totalEntries, @JsonKey(name: 'previous_loss') this.previousLoss = 0, @JsonKey(name: 'loss_change_percent') this.lossChangePercent}): super._();
  factory _WastageSummaryResponseModel.fromJson(Map<String, dynamic> json) => _$WastageSummaryResponseModelFromJson(json);

@override@JsonKey(name: 'estimated_loss') final  num estimatedLoss;
@override@JsonKey(name: 'total_entries') final  int totalEntries;
@override@JsonKey(name: 'previous_loss') final  num previousLoss;
@override@JsonKey(name: 'loss_change_percent') final  num? lossChangePercent;

/// Create a copy of WastageSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WastageSummaryResponseModelCopyWith<_WastageSummaryResponseModel> get copyWith => __$WastageSummaryResponseModelCopyWithImpl<_WastageSummaryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WastageSummaryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WastageSummaryResponseModel&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.totalEntries, totalEntries) || other.totalEntries == totalEntries)&&(identical(other.previousLoss, previousLoss) || other.previousLoss == previousLoss)&&(identical(other.lossChangePercent, lossChangePercent) || other.lossChangePercent == lossChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,estimatedLoss,totalEntries,previousLoss,lossChangePercent);

@override
String toString() {
  return 'WastageSummaryResponseModel(estimatedLoss: $estimatedLoss, totalEntries: $totalEntries, previousLoss: $previousLoss, lossChangePercent: $lossChangePercent)';
}


}

/// @nodoc
abstract mixin class _$WastageSummaryResponseModelCopyWith<$Res> implements $WastageSummaryResponseModelCopyWith<$Res> {
  factory _$WastageSummaryResponseModelCopyWith(_WastageSummaryResponseModel value, $Res Function(_WastageSummaryResponseModel) _then) = __$WastageSummaryResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'estimated_loss') num estimatedLoss,@JsonKey(name: 'total_entries') int totalEntries,@JsonKey(name: 'previous_loss') num previousLoss,@JsonKey(name: 'loss_change_percent') num? lossChangePercent
});




}
/// @nodoc
class __$WastageSummaryResponseModelCopyWithImpl<$Res>
    implements _$WastageSummaryResponseModelCopyWith<$Res> {
  __$WastageSummaryResponseModelCopyWithImpl(this._self, this._then);

  final _WastageSummaryResponseModel _self;
  final $Res Function(_WastageSummaryResponseModel) _then;

/// Create a copy of WastageSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? estimatedLoss = null,Object? totalEntries = null,Object? previousLoss = null,Object? lossChangePercent = freezed,}) {
  return _then(_WastageSummaryResponseModel(
estimatedLoss: null == estimatedLoss ? _self.estimatedLoss : estimatedLoss // ignore: cast_nullable_to_non_nullable
as num,totalEntries: null == totalEntries ? _self.totalEntries : totalEntries // ignore: cast_nullable_to_non_nullable
as int,previousLoss: null == previousLoss ? _self.previousLoss : previousLoss // ignore: cast_nullable_to_non_nullable
as num,lossChangePercent: freezed == lossChangePercent ? _self.lossChangePercent : lossChangePercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$WastageReasonTotalResponseModel {

 String get reason;@JsonKey(name: 'estimated_loss') num get estimatedLoss;@JsonKey(name: 'total_entries') int get totalEntries;@JsonKey(name: 'loss_share_percent') num get lossSharePercent;
/// Create a copy of WastageReasonTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WastageReasonTotalResponseModelCopyWith<WastageReasonTotalResponseModel> get copyWith => _$WastageReasonTotalResponseModelCopyWithImpl<WastageReasonTotalResponseModel>(this as WastageReasonTotalResponseModel, _$identity);

  /// Serializes this WastageReasonTotalResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WastageReasonTotalResponseModel&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.totalEntries, totalEntries) || other.totalEntries == totalEntries)&&(identical(other.lossSharePercent, lossSharePercent) || other.lossSharePercent == lossSharePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason,estimatedLoss,totalEntries,lossSharePercent);

@override
String toString() {
  return 'WastageReasonTotalResponseModel(reason: $reason, estimatedLoss: $estimatedLoss, totalEntries: $totalEntries, lossSharePercent: $lossSharePercent)';
}


}

/// @nodoc
abstract mixin class $WastageReasonTotalResponseModelCopyWith<$Res>  {
  factory $WastageReasonTotalResponseModelCopyWith(WastageReasonTotalResponseModel value, $Res Function(WastageReasonTotalResponseModel) _then) = _$WastageReasonTotalResponseModelCopyWithImpl;
@useResult
$Res call({
 String reason,@JsonKey(name: 'estimated_loss') num estimatedLoss,@JsonKey(name: 'total_entries') int totalEntries,@JsonKey(name: 'loss_share_percent') num lossSharePercent
});




}
/// @nodoc
class _$WastageReasonTotalResponseModelCopyWithImpl<$Res>
    implements $WastageReasonTotalResponseModelCopyWith<$Res> {
  _$WastageReasonTotalResponseModelCopyWithImpl(this._self, this._then);

  final WastageReasonTotalResponseModel _self;
  final $Res Function(WastageReasonTotalResponseModel) _then;

/// Create a copy of WastageReasonTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,Object? estimatedLoss = null,Object? totalEntries = null,Object? lossSharePercent = null,}) {
  return _then(_self.copyWith(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,estimatedLoss: null == estimatedLoss ? _self.estimatedLoss : estimatedLoss // ignore: cast_nullable_to_non_nullable
as num,totalEntries: null == totalEntries ? _self.totalEntries : totalEntries // ignore: cast_nullable_to_non_nullable
as int,lossSharePercent: null == lossSharePercent ? _self.lossSharePercent : lossSharePercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [WastageReasonTotalResponseModel].
extension WastageReasonTotalResponseModelPatterns on WastageReasonTotalResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WastageReasonTotalResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WastageReasonTotalResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WastageReasonTotalResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _WastageReasonTotalResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WastageReasonTotalResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _WastageReasonTotalResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reason, @JsonKey(name: 'estimated_loss')  num estimatedLoss, @JsonKey(name: 'total_entries')  int totalEntries, @JsonKey(name: 'loss_share_percent')  num lossSharePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WastageReasonTotalResponseModel() when $default != null:
return $default(_that.reason,_that.estimatedLoss,_that.totalEntries,_that.lossSharePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reason, @JsonKey(name: 'estimated_loss')  num estimatedLoss, @JsonKey(name: 'total_entries')  int totalEntries, @JsonKey(name: 'loss_share_percent')  num lossSharePercent)  $default,) {final _that = this;
switch (_that) {
case _WastageReasonTotalResponseModel():
return $default(_that.reason,_that.estimatedLoss,_that.totalEntries,_that.lossSharePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reason, @JsonKey(name: 'estimated_loss')  num estimatedLoss, @JsonKey(name: 'total_entries')  int totalEntries, @JsonKey(name: 'loss_share_percent')  num lossSharePercent)?  $default,) {final _that = this;
switch (_that) {
case _WastageReasonTotalResponseModel() when $default != null:
return $default(_that.reason,_that.estimatedLoss,_that.totalEntries,_that.lossSharePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WastageReasonTotalResponseModel extends WastageReasonTotalResponseModel {
  const _WastageReasonTotalResponseModel({required this.reason, @JsonKey(name: 'estimated_loss') required this.estimatedLoss, @JsonKey(name: 'total_entries') required this.totalEntries, @JsonKey(name: 'loss_share_percent') required this.lossSharePercent}): super._();
  factory _WastageReasonTotalResponseModel.fromJson(Map<String, dynamic> json) => _$WastageReasonTotalResponseModelFromJson(json);

@override final  String reason;
@override@JsonKey(name: 'estimated_loss') final  num estimatedLoss;
@override@JsonKey(name: 'total_entries') final  int totalEntries;
@override@JsonKey(name: 'loss_share_percent') final  num lossSharePercent;

/// Create a copy of WastageReasonTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WastageReasonTotalResponseModelCopyWith<_WastageReasonTotalResponseModel> get copyWith => __$WastageReasonTotalResponseModelCopyWithImpl<_WastageReasonTotalResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WastageReasonTotalResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WastageReasonTotalResponseModel&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.totalEntries, totalEntries) || other.totalEntries == totalEntries)&&(identical(other.lossSharePercent, lossSharePercent) || other.lossSharePercent == lossSharePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason,estimatedLoss,totalEntries,lossSharePercent);

@override
String toString() {
  return 'WastageReasonTotalResponseModel(reason: $reason, estimatedLoss: $estimatedLoss, totalEntries: $totalEntries, lossSharePercent: $lossSharePercent)';
}


}

/// @nodoc
abstract mixin class _$WastageReasonTotalResponseModelCopyWith<$Res> implements $WastageReasonTotalResponseModelCopyWith<$Res> {
  factory _$WastageReasonTotalResponseModelCopyWith(_WastageReasonTotalResponseModel value, $Res Function(_WastageReasonTotalResponseModel) _then) = __$WastageReasonTotalResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String reason,@JsonKey(name: 'estimated_loss') num estimatedLoss,@JsonKey(name: 'total_entries') int totalEntries,@JsonKey(name: 'loss_share_percent') num lossSharePercent
});




}
/// @nodoc
class __$WastageReasonTotalResponseModelCopyWithImpl<$Res>
    implements _$WastageReasonTotalResponseModelCopyWith<$Res> {
  __$WastageReasonTotalResponseModelCopyWithImpl(this._self, this._then);

  final _WastageReasonTotalResponseModel _self;
  final $Res Function(_WastageReasonTotalResponseModel) _then;

/// Create a copy of WastageReasonTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? estimatedLoss = null,Object? totalEntries = null,Object? lossSharePercent = null,}) {
  return _then(_WastageReasonTotalResponseModel(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,estimatedLoss: null == estimatedLoss ? _self.estimatedLoss : estimatedLoss // ignore: cast_nullable_to_non_nullable
as num,totalEntries: null == totalEntries ? _self.totalEntries : totalEntries // ignore: cast_nullable_to_non_nullable
as int,lossSharePercent: null == lossSharePercent ? _self.lossSharePercent : lossSharePercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$WastageEntryResponseModel {

 String get id;@JsonKey(name: 'item_name') String get itemName;@JsonKey(name: 'estimated_loss') num get estimatedLoss; String get reason; num? get quantity; String? get unit;@JsonKey(name: 'wastage_date') String get wastageDate; String? get notes;
/// Create a copy of WastageEntryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WastageEntryResponseModelCopyWith<WastageEntryResponseModel> get copyWith => _$WastageEntryResponseModelCopyWithImpl<WastageEntryResponseModel>(this as WastageEntryResponseModel, _$identity);

  /// Serializes this WastageEntryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WastageEntryResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.wastageDate, wastageDate) || other.wastageDate == wastageDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemName,estimatedLoss,reason,quantity,unit,wastageDate,notes);

@override
String toString() {
  return 'WastageEntryResponseModel(id: $id, itemName: $itemName, estimatedLoss: $estimatedLoss, reason: $reason, quantity: $quantity, unit: $unit, wastageDate: $wastageDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $WastageEntryResponseModelCopyWith<$Res>  {
  factory $WastageEntryResponseModelCopyWith(WastageEntryResponseModel value, $Res Function(WastageEntryResponseModel) _then) = _$WastageEntryResponseModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'estimated_loss') num estimatedLoss, String reason, num? quantity, String? unit,@JsonKey(name: 'wastage_date') String wastageDate, String? notes
});




}
/// @nodoc
class _$WastageEntryResponseModelCopyWithImpl<$Res>
    implements $WastageEntryResponseModelCopyWith<$Res> {
  _$WastageEntryResponseModelCopyWithImpl(this._self, this._then);

  final WastageEntryResponseModel _self;
  final $Res Function(WastageEntryResponseModel) _then;

/// Create a copy of WastageEntryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemName = null,Object? estimatedLoss = null,Object? reason = null,Object? quantity = freezed,Object? unit = freezed,Object? wastageDate = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [WastageEntryResponseModel].
extension WastageEntryResponseModelPatterns on WastageEntryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WastageEntryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WastageEntryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WastageEntryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _WastageEntryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WastageEntryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _WastageEntryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'estimated_loss')  num estimatedLoss,  String reason,  num? quantity,  String? unit, @JsonKey(name: 'wastage_date')  String wastageDate,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WastageEntryResponseModel() when $default != null:
return $default(_that.id,_that.itemName,_that.estimatedLoss,_that.reason,_that.quantity,_that.unit,_that.wastageDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'estimated_loss')  num estimatedLoss,  String reason,  num? quantity,  String? unit, @JsonKey(name: 'wastage_date')  String wastageDate,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WastageEntryResponseModel():
return $default(_that.id,_that.itemName,_that.estimatedLoss,_that.reason,_that.quantity,_that.unit,_that.wastageDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'item_name')  String itemName, @JsonKey(name: 'estimated_loss')  num estimatedLoss,  String reason,  num? quantity,  String? unit, @JsonKey(name: 'wastage_date')  String wastageDate,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WastageEntryResponseModel() when $default != null:
return $default(_that.id,_that.itemName,_that.estimatedLoss,_that.reason,_that.quantity,_that.unit,_that.wastageDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WastageEntryResponseModel extends WastageEntryResponseModel {
  const _WastageEntryResponseModel({required this.id, @JsonKey(name: 'item_name') required this.itemName, @JsonKey(name: 'estimated_loss') required this.estimatedLoss, required this.reason, this.quantity, this.unit, @JsonKey(name: 'wastage_date') required this.wastageDate, this.notes}): super._();
  factory _WastageEntryResponseModel.fromJson(Map<String, dynamic> json) => _$WastageEntryResponseModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'item_name') final  String itemName;
@override@JsonKey(name: 'estimated_loss') final  num estimatedLoss;
@override final  String reason;
@override final  num? quantity;
@override final  String? unit;
@override@JsonKey(name: 'wastage_date') final  String wastageDate;
@override final  String? notes;

/// Create a copy of WastageEntryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WastageEntryResponseModelCopyWith<_WastageEntryResponseModel> get copyWith => __$WastageEntryResponseModelCopyWithImpl<_WastageEntryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WastageEntryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WastageEntryResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.estimatedLoss, estimatedLoss) || other.estimatedLoss == estimatedLoss)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.wastageDate, wastageDate) || other.wastageDate == wastageDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemName,estimatedLoss,reason,quantity,unit,wastageDate,notes);

@override
String toString() {
  return 'WastageEntryResponseModel(id: $id, itemName: $itemName, estimatedLoss: $estimatedLoss, reason: $reason, quantity: $quantity, unit: $unit, wastageDate: $wastageDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WastageEntryResponseModelCopyWith<$Res> implements $WastageEntryResponseModelCopyWith<$Res> {
  factory _$WastageEntryResponseModelCopyWith(_WastageEntryResponseModel value, $Res Function(_WastageEntryResponseModel) _then) = __$WastageEntryResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'item_name') String itemName,@JsonKey(name: 'estimated_loss') num estimatedLoss, String reason, num? quantity, String? unit,@JsonKey(name: 'wastage_date') String wastageDate, String? notes
});




}
/// @nodoc
class __$WastageEntryResponseModelCopyWithImpl<$Res>
    implements _$WastageEntryResponseModelCopyWith<$Res> {
  __$WastageEntryResponseModelCopyWithImpl(this._self, this._then);

  final _WastageEntryResponseModel _self;
  final $Res Function(_WastageEntryResponseModel) _then;

/// Create a copy of WastageEntryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemName = null,Object? estimatedLoss = null,Object? reason = null,Object? quantity = freezed,Object? unit = freezed,Object? wastageDate = null,Object? notes = freezed,}) {
  return _then(_WastageEntryResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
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
