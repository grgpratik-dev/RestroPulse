// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RestaurantDetailsResponseModel {

 String get id; String get name; String? get phone; String? get address;@JsonKey(name: 'logo_path') String? get logoPath;
/// Create a copy of RestaurantDetailsResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestaurantDetailsResponseModelCopyWith<RestaurantDetailsResponseModel> get copyWith => _$RestaurantDetailsResponseModelCopyWithImpl<RestaurantDetailsResponseModel>(this as RestaurantDetailsResponseModel, _$identity);

  /// Serializes this RestaurantDetailsResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantDetailsResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,phone,address,logoPath);

@override
String toString() {
  return 'RestaurantDetailsResponseModel(id: $id, name: $name, phone: $phone, address: $address, logoPath: $logoPath)';
}


}

/// @nodoc
abstract mixin class $RestaurantDetailsResponseModelCopyWith<$Res>  {
  factory $RestaurantDetailsResponseModelCopyWith(RestaurantDetailsResponseModel value, $Res Function(RestaurantDetailsResponseModel) _then) = _$RestaurantDetailsResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? phone, String? address,@JsonKey(name: 'logo_path') String? logoPath
});




}
/// @nodoc
class _$RestaurantDetailsResponseModelCopyWithImpl<$Res>
    implements $RestaurantDetailsResponseModelCopyWith<$Res> {
  _$RestaurantDetailsResponseModelCopyWithImpl(this._self, this._then);

  final RestaurantDetailsResponseModel _self;
  final $Res Function(RestaurantDetailsResponseModel) _then;

/// Create a copy of RestaurantDetailsResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? address = freezed,Object? logoPath = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RestaurantDetailsResponseModel].
extension RestaurantDetailsResponseModelPatterns on RestaurantDetailsResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestaurantDetailsResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantDetailsResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestaurantDetailsResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _RestaurantDetailsResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestaurantDetailsResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _RestaurantDetailsResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? phone,  String? address, @JsonKey(name: 'logo_path')  String? logoPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantDetailsResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.address,_that.logoPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? phone,  String? address, @JsonKey(name: 'logo_path')  String? logoPath)  $default,) {final _that = this;
switch (_that) {
case _RestaurantDetailsResponseModel():
return $default(_that.id,_that.name,_that.phone,_that.address,_that.logoPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? phone,  String? address, @JsonKey(name: 'logo_path')  String? logoPath)?  $default,) {final _that = this;
switch (_that) {
case _RestaurantDetailsResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.address,_that.logoPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RestaurantDetailsResponseModel extends RestaurantDetailsResponseModel {
  const _RestaurantDetailsResponseModel({required this.id, required this.name, this.phone, this.address, @JsonKey(name: 'logo_path') this.logoPath}): super._();
  factory _RestaurantDetailsResponseModel.fromJson(Map<String, dynamic> json) => _$RestaurantDetailsResponseModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? phone;
@override final  String? address;
@override@JsonKey(name: 'logo_path') final  String? logoPath;

/// Create a copy of RestaurantDetailsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantDetailsResponseModelCopyWith<_RestaurantDetailsResponseModel> get copyWith => __$RestaurantDetailsResponseModelCopyWithImpl<_RestaurantDetailsResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RestaurantDetailsResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantDetailsResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,phone,address,logoPath);

@override
String toString() {
  return 'RestaurantDetailsResponseModel(id: $id, name: $name, phone: $phone, address: $address, logoPath: $logoPath)';
}


}

/// @nodoc
abstract mixin class _$RestaurantDetailsResponseModelCopyWith<$Res> implements $RestaurantDetailsResponseModelCopyWith<$Res> {
  factory _$RestaurantDetailsResponseModelCopyWith(_RestaurantDetailsResponseModel value, $Res Function(_RestaurantDetailsResponseModel) _then) = __$RestaurantDetailsResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? phone, String? address,@JsonKey(name: 'logo_path') String? logoPath
});




}
/// @nodoc
class __$RestaurantDetailsResponseModelCopyWithImpl<$Res>
    implements _$RestaurantDetailsResponseModelCopyWith<$Res> {
  __$RestaurantDetailsResponseModelCopyWithImpl(this._self, this._then);

  final _RestaurantDetailsResponseModel _self;
  final $Res Function(_RestaurantDetailsResponseModel) _then;

/// Create a copy of RestaurantDetailsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? address = freezed,Object? logoPath = freezed,}) {
  return _then(_RestaurantDetailsResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AccountProfileResponseModel {

 String? get email;@JsonKey(name: 'full_name') String? get fullName; String? get phone;@JsonKey(name: 'avatar_path') String? get avatarPath;
/// Create a copy of AccountProfileResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountProfileResponseModelCopyWith<AccountProfileResponseModel> get copyWith => _$AccountProfileResponseModelCopyWithImpl<AccountProfileResponseModel>(this as AccountProfileResponseModel, _$identity);

  /// Serializes this AccountProfileResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountProfileResponseModel&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,fullName,phone,avatarPath);

@override
String toString() {
  return 'AccountProfileResponseModel(email: $email, fullName: $fullName, phone: $phone, avatarPath: $avatarPath)';
}


}

/// @nodoc
abstract mixin class $AccountProfileResponseModelCopyWith<$Res>  {
  factory $AccountProfileResponseModelCopyWith(AccountProfileResponseModel value, $Res Function(AccountProfileResponseModel) _then) = _$AccountProfileResponseModelCopyWithImpl;
@useResult
$Res call({
 String? email,@JsonKey(name: 'full_name') String? fullName, String? phone,@JsonKey(name: 'avatar_path') String? avatarPath
});




}
/// @nodoc
class _$AccountProfileResponseModelCopyWithImpl<$Res>
    implements $AccountProfileResponseModelCopyWith<$Res> {
  _$AccountProfileResponseModelCopyWithImpl(this._self, this._then);

  final AccountProfileResponseModel _self;
  final $Res Function(AccountProfileResponseModel) _then;

/// Create a copy of AccountProfileResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = freezed,Object? fullName = freezed,Object? phone = freezed,Object? avatarPath = freezed,}) {
  return _then(_self.copyWith(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountProfileResponseModel].
extension AccountProfileResponseModelPatterns on AccountProfileResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountProfileResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountProfileResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountProfileResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AccountProfileResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountProfileResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AccountProfileResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? email, @JsonKey(name: 'full_name')  String? fullName,  String? phone, @JsonKey(name: 'avatar_path')  String? avatarPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountProfileResponseModel() when $default != null:
return $default(_that.email,_that.fullName,_that.phone,_that.avatarPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? email, @JsonKey(name: 'full_name')  String? fullName,  String? phone, @JsonKey(name: 'avatar_path')  String? avatarPath)  $default,) {final _that = this;
switch (_that) {
case _AccountProfileResponseModel():
return $default(_that.email,_that.fullName,_that.phone,_that.avatarPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? email, @JsonKey(name: 'full_name')  String? fullName,  String? phone, @JsonKey(name: 'avatar_path')  String? avatarPath)?  $default,) {final _that = this;
switch (_that) {
case _AccountProfileResponseModel() when $default != null:
return $default(_that.email,_that.fullName,_that.phone,_that.avatarPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountProfileResponseModel extends AccountProfileResponseModel {
  const _AccountProfileResponseModel({this.email, @JsonKey(name: 'full_name') this.fullName, this.phone, @JsonKey(name: 'avatar_path') this.avatarPath}): super._();
  factory _AccountProfileResponseModel.fromJson(Map<String, dynamic> json) => _$AccountProfileResponseModelFromJson(json);

@override final  String? email;
@override@JsonKey(name: 'full_name') final  String? fullName;
@override final  String? phone;
@override@JsonKey(name: 'avatar_path') final  String? avatarPath;

/// Create a copy of AccountProfileResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountProfileResponseModelCopyWith<_AccountProfileResponseModel> get copyWith => __$AccountProfileResponseModelCopyWithImpl<_AccountProfileResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountProfileResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountProfileResponseModel&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,fullName,phone,avatarPath);

@override
String toString() {
  return 'AccountProfileResponseModel(email: $email, fullName: $fullName, phone: $phone, avatarPath: $avatarPath)';
}


}

/// @nodoc
abstract mixin class _$AccountProfileResponseModelCopyWith<$Res> implements $AccountProfileResponseModelCopyWith<$Res> {
  factory _$AccountProfileResponseModelCopyWith(_AccountProfileResponseModel value, $Res Function(_AccountProfileResponseModel) _then) = __$AccountProfileResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String? email,@JsonKey(name: 'full_name') String? fullName, String? phone,@JsonKey(name: 'avatar_path') String? avatarPath
});




}
/// @nodoc
class __$AccountProfileResponseModelCopyWithImpl<$Res>
    implements _$AccountProfileResponseModelCopyWith<$Res> {
  __$AccountProfileResponseModelCopyWithImpl(this._self, this._then);

  final _AccountProfileResponseModel _self;
  final $Res Function(_AccountProfileResponseModel) _then;

/// Create a copy of AccountProfileResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? fullName = freezed,Object? phone = freezed,Object? avatarPath = freezed,}) {
  return _then(_AccountProfileResponseModel(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
