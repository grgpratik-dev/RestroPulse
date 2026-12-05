// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_context_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RestaurantContextResponseModel {

@JsonKey(name: 'restaurant_id') String get restaurantId;@JsonKey(name: 'restaurant_name') String get restaurantName;@JsonKey(name: 'logo_path') String? get logoPath;@JsonKey(name: 'local_date') String get localDate;@JsonKey(name: 'currency_code') String get currencyCode; String get timezone;
/// Create a copy of RestaurantContextResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestaurantContextResponseModelCopyWith<RestaurantContextResponseModel> get copyWith => _$RestaurantContextResponseModelCopyWithImpl<RestaurantContextResponseModel>(this as RestaurantContextResponseModel, _$identity);

  /// Serializes this RestaurantContextResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantContextResponseModel&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.restaurantName, restaurantName) || other.restaurantName == restaurantName)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.localDate, localDate) || other.localDate == localDate)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restaurantId,restaurantName,logoPath,localDate,currencyCode,timezone);

@override
String toString() {
  return 'RestaurantContextResponseModel(restaurantId: $restaurantId, restaurantName: $restaurantName, logoPath: $logoPath, localDate: $localDate, currencyCode: $currencyCode, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class $RestaurantContextResponseModelCopyWith<$Res>  {
  factory $RestaurantContextResponseModelCopyWith(RestaurantContextResponseModel value, $Res Function(RestaurantContextResponseModel) _then) = _$RestaurantContextResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'restaurant_id') String restaurantId,@JsonKey(name: 'restaurant_name') String restaurantName,@JsonKey(name: 'logo_path') String? logoPath,@JsonKey(name: 'local_date') String localDate,@JsonKey(name: 'currency_code') String currencyCode, String timezone
});




}
/// @nodoc
class _$RestaurantContextResponseModelCopyWithImpl<$Res>
    implements $RestaurantContextResponseModelCopyWith<$Res> {
  _$RestaurantContextResponseModelCopyWithImpl(this._self, this._then);

  final RestaurantContextResponseModel _self;
  final $Res Function(RestaurantContextResponseModel) _then;

/// Create a copy of RestaurantContextResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? restaurantId = null,Object? restaurantName = null,Object? logoPath = freezed,Object? localDate = null,Object? currencyCode = null,Object? timezone = null,}) {
  return _then(_self.copyWith(
restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,restaurantName: null == restaurantName ? _self.restaurantName : restaurantName // ignore: cast_nullable_to_non_nullable
as String,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,localDate: null == localDate ? _self.localDate : localDate // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RestaurantContextResponseModel].
extension RestaurantContextResponseModelPatterns on RestaurantContextResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestaurantContextResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantContextResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestaurantContextResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _RestaurantContextResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestaurantContextResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _RestaurantContextResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'restaurant_id')  String restaurantId, @JsonKey(name: 'restaurant_name')  String restaurantName, @JsonKey(name: 'logo_path')  String? logoPath, @JsonKey(name: 'local_date')  String localDate, @JsonKey(name: 'currency_code')  String currencyCode,  String timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantContextResponseModel() when $default != null:
return $default(_that.restaurantId,_that.restaurantName,_that.logoPath,_that.localDate,_that.currencyCode,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'restaurant_id')  String restaurantId, @JsonKey(name: 'restaurant_name')  String restaurantName, @JsonKey(name: 'logo_path')  String? logoPath, @JsonKey(name: 'local_date')  String localDate, @JsonKey(name: 'currency_code')  String currencyCode,  String timezone)  $default,) {final _that = this;
switch (_that) {
case _RestaurantContextResponseModel():
return $default(_that.restaurantId,_that.restaurantName,_that.logoPath,_that.localDate,_that.currencyCode,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'restaurant_id')  String restaurantId, @JsonKey(name: 'restaurant_name')  String restaurantName, @JsonKey(name: 'logo_path')  String? logoPath, @JsonKey(name: 'local_date')  String localDate, @JsonKey(name: 'currency_code')  String currencyCode,  String timezone)?  $default,) {final _that = this;
switch (_that) {
case _RestaurantContextResponseModel() when $default != null:
return $default(_that.restaurantId,_that.restaurantName,_that.logoPath,_that.localDate,_that.currencyCode,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RestaurantContextResponseModel extends RestaurantContextResponseModel {
  const _RestaurantContextResponseModel({@JsonKey(name: 'restaurant_id') required this.restaurantId, @JsonKey(name: 'restaurant_name') required this.restaurantName, @JsonKey(name: 'logo_path') this.logoPath, @JsonKey(name: 'local_date') required this.localDate, @JsonKey(name: 'currency_code') required this.currencyCode, required this.timezone}): super._();
  factory _RestaurantContextResponseModel.fromJson(Map<String, dynamic> json) => _$RestaurantContextResponseModelFromJson(json);

@override@JsonKey(name: 'restaurant_id') final  String restaurantId;
@override@JsonKey(name: 'restaurant_name') final  String restaurantName;
@override@JsonKey(name: 'logo_path') final  String? logoPath;
@override@JsonKey(name: 'local_date') final  String localDate;
@override@JsonKey(name: 'currency_code') final  String currencyCode;
@override final  String timezone;

/// Create a copy of RestaurantContextResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantContextResponseModelCopyWith<_RestaurantContextResponseModel> get copyWith => __$RestaurantContextResponseModelCopyWithImpl<_RestaurantContextResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RestaurantContextResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantContextResponseModel&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.restaurantName, restaurantName) || other.restaurantName == restaurantName)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.localDate, localDate) || other.localDate == localDate)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restaurantId,restaurantName,logoPath,localDate,currencyCode,timezone);

@override
String toString() {
  return 'RestaurantContextResponseModel(restaurantId: $restaurantId, restaurantName: $restaurantName, logoPath: $logoPath, localDate: $localDate, currencyCode: $currencyCode, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$RestaurantContextResponseModelCopyWith<$Res> implements $RestaurantContextResponseModelCopyWith<$Res> {
  factory _$RestaurantContextResponseModelCopyWith(_RestaurantContextResponseModel value, $Res Function(_RestaurantContextResponseModel) _then) = __$RestaurantContextResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'restaurant_id') String restaurantId,@JsonKey(name: 'restaurant_name') String restaurantName,@JsonKey(name: 'logo_path') String? logoPath,@JsonKey(name: 'local_date') String localDate,@JsonKey(name: 'currency_code') String currencyCode, String timezone
});




}
/// @nodoc
class __$RestaurantContextResponseModelCopyWithImpl<$Res>
    implements _$RestaurantContextResponseModelCopyWith<$Res> {
  __$RestaurantContextResponseModelCopyWithImpl(this._self, this._then);

  final _RestaurantContextResponseModel _self;
  final $Res Function(_RestaurantContextResponseModel) _then;

/// Create a copy of RestaurantContextResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? restaurantId = null,Object? restaurantName = null,Object? logoPath = freezed,Object? localDate = null,Object? currencyCode = null,Object? timezone = null,}) {
  return _then(_RestaurantContextResponseModel(
restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,restaurantName: null == restaurantName ? _self.restaurantName : restaurantName // ignore: cast_nullable_to_non_nullable
as String,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,localDate: null == localDate ? _self.localDate : localDate // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
