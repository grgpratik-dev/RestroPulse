// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'access_management_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinInvitationResponseModel {

@JsonKey(name: 'restaurant_id') String get restaurantId;@JsonKey(name: 'restaurant_name') String get name; String? get address;
/// Create a copy of JoinInvitationResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinInvitationResponseModelCopyWith<JoinInvitationResponseModel> get copyWith => _$JoinInvitationResponseModelCopyWithImpl<JoinInvitationResponseModel>(this as JoinInvitationResponseModel, _$identity);

  /// Serializes this JoinInvitationResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinInvitationResponseModel&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restaurantId,name,address);

@override
String toString() {
  return 'JoinInvitationResponseModel(restaurantId: $restaurantId, name: $name, address: $address)';
}


}

/// @nodoc
abstract mixin class $JoinInvitationResponseModelCopyWith<$Res>  {
  factory $JoinInvitationResponseModelCopyWith(JoinInvitationResponseModel value, $Res Function(JoinInvitationResponseModel) _then) = _$JoinInvitationResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'restaurant_id') String restaurantId,@JsonKey(name: 'restaurant_name') String name, String? address
});




}
/// @nodoc
class _$JoinInvitationResponseModelCopyWithImpl<$Res>
    implements $JoinInvitationResponseModelCopyWith<$Res> {
  _$JoinInvitationResponseModelCopyWithImpl(this._self, this._then);

  final JoinInvitationResponseModel _self;
  final $Res Function(JoinInvitationResponseModel) _then;

/// Create a copy of JoinInvitationResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? restaurantId = null,Object? name = null,Object? address = freezed,}) {
  return _then(_self.copyWith(
restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinInvitationResponseModel].
extension JoinInvitationResponseModelPatterns on JoinInvitationResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinInvitationResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinInvitationResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinInvitationResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _JoinInvitationResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinInvitationResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _JoinInvitationResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'restaurant_id')  String restaurantId, @JsonKey(name: 'restaurant_name')  String name,  String? address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinInvitationResponseModel() when $default != null:
return $default(_that.restaurantId,_that.name,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'restaurant_id')  String restaurantId, @JsonKey(name: 'restaurant_name')  String name,  String? address)  $default,) {final _that = this;
switch (_that) {
case _JoinInvitationResponseModel():
return $default(_that.restaurantId,_that.name,_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'restaurant_id')  String restaurantId, @JsonKey(name: 'restaurant_name')  String name,  String? address)?  $default,) {final _that = this;
switch (_that) {
case _JoinInvitationResponseModel() when $default != null:
return $default(_that.restaurantId,_that.name,_that.address);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinInvitationResponseModel extends JoinInvitationResponseModel {
  const _JoinInvitationResponseModel({@JsonKey(name: 'restaurant_id') required this.restaurantId, @JsonKey(name: 'restaurant_name') required this.name, this.address}): super._();
  factory _JoinInvitationResponseModel.fromJson(Map<String, dynamic> json) => _$JoinInvitationResponseModelFromJson(json);

@override@JsonKey(name: 'restaurant_id') final  String restaurantId;
@override@JsonKey(name: 'restaurant_name') final  String name;
@override final  String? address;

/// Create a copy of JoinInvitationResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinInvitationResponseModelCopyWith<_JoinInvitationResponseModel> get copyWith => __$JoinInvitationResponseModelCopyWithImpl<_JoinInvitationResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinInvitationResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinInvitationResponseModel&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restaurantId,name,address);

@override
String toString() {
  return 'JoinInvitationResponseModel(restaurantId: $restaurantId, name: $name, address: $address)';
}


}

/// @nodoc
abstract mixin class _$JoinInvitationResponseModelCopyWith<$Res> implements $JoinInvitationResponseModelCopyWith<$Res> {
  factory _$JoinInvitationResponseModelCopyWith(_JoinInvitationResponseModel value, $Res Function(_JoinInvitationResponseModel) _then) = __$JoinInvitationResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'restaurant_id') String restaurantId,@JsonKey(name: 'restaurant_name') String name, String? address
});




}
/// @nodoc
class __$JoinInvitationResponseModelCopyWithImpl<$Res>
    implements _$JoinInvitationResponseModelCopyWith<$Res> {
  __$JoinInvitationResponseModelCopyWithImpl(this._self, this._then);

  final _JoinInvitationResponseModel _self;
  final $Res Function(_JoinInvitationResponseModel) _then;

/// Create a copy of JoinInvitationResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? restaurantId = null,Object? name = null,Object? address = freezed,}) {
  return _then(_JoinInvitationResponseModel(
restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AccessPersonResponseModel {

 String get id; String get name; String get role; String? get email;
/// Create a copy of AccessPersonResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccessPersonResponseModelCopyWith<AccessPersonResponseModel> get copyWith => _$AccessPersonResponseModelCopyWithImpl<AccessPersonResponseModel>(this as AccessPersonResponseModel, _$identity);

  /// Serializes this AccessPersonResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessPersonResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,role,email);

@override
String toString() {
  return 'AccessPersonResponseModel(id: $id, name: $name, role: $role, email: $email)';
}


}

/// @nodoc
abstract mixin class $AccessPersonResponseModelCopyWith<$Res>  {
  factory $AccessPersonResponseModelCopyWith(AccessPersonResponseModel value, $Res Function(AccessPersonResponseModel) _then) = _$AccessPersonResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String role, String? email
});




}
/// @nodoc
class _$AccessPersonResponseModelCopyWithImpl<$Res>
    implements $AccessPersonResponseModelCopyWith<$Res> {
  _$AccessPersonResponseModelCopyWithImpl(this._self, this._then);

  final AccessPersonResponseModel _self;
  final $Res Function(AccessPersonResponseModel) _then;

/// Create a copy of AccessPersonResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? role = null,Object? email = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccessPersonResponseModel].
extension AccessPersonResponseModelPatterns on AccessPersonResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccessPersonResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccessPersonResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccessPersonResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AccessPersonResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccessPersonResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AccessPersonResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String role,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccessPersonResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.role,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String role,  String? email)  $default,) {final _that = this;
switch (_that) {
case _AccessPersonResponseModel():
return $default(_that.id,_that.name,_that.role,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String role,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _AccessPersonResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.role,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccessPersonResponseModel extends AccessPersonResponseModel {
  const _AccessPersonResponseModel({required this.id, required this.name, required this.role, this.email}): super._();
  factory _AccessPersonResponseModel.fromJson(Map<String, dynamic> json) => _$AccessPersonResponseModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String role;
@override final  String? email;

/// Create a copy of AccessPersonResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccessPersonResponseModelCopyWith<_AccessPersonResponseModel> get copyWith => __$AccessPersonResponseModelCopyWithImpl<_AccessPersonResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccessPersonResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccessPersonResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,role,email);

@override
String toString() {
  return 'AccessPersonResponseModel(id: $id, name: $name, role: $role, email: $email)';
}


}

/// @nodoc
abstract mixin class _$AccessPersonResponseModelCopyWith<$Res> implements $AccessPersonResponseModelCopyWith<$Res> {
  factory _$AccessPersonResponseModelCopyWith(_AccessPersonResponseModel value, $Res Function(_AccessPersonResponseModel) _then) = __$AccessPersonResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String role, String? email
});




}
/// @nodoc
class __$AccessPersonResponseModelCopyWithImpl<$Res>
    implements _$AccessPersonResponseModelCopyWith<$Res> {
  __$AccessPersonResponseModelCopyWithImpl(this._self, this._then);

  final _AccessPersonResponseModel _self;
  final $Res Function(_AccessPersonResponseModel) _then;

/// Create a copy of AccessPersonResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? role = null,Object? email = freezed,}) {
  return _then(_AccessPersonResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MembersAccessResponseModel {

@JsonKey(name: 'restaurant_name') String get restaurantName;@JsonKey(name: 'is_owner') bool get isOwner;@JsonKey(name: 'join_code') String? get joinCode;@JsonKey(name: 'currency_code') String? get currencyCode; List<AccessPersonResponseModel> get members; List<AccessPersonResponseModel> get requests;
/// Create a copy of MembersAccessResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MembersAccessResponseModelCopyWith<MembersAccessResponseModel> get copyWith => _$MembersAccessResponseModelCopyWithImpl<MembersAccessResponseModel>(this as MembersAccessResponseModel, _$identity);

  /// Serializes this MembersAccessResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MembersAccessResponseModel&&(identical(other.restaurantName, restaurantName) || other.restaurantName == restaurantName)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&const DeepCollectionEquality().equals(other.members, members)&&const DeepCollectionEquality().equals(other.requests, requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restaurantName,isOwner,joinCode,currencyCode,const DeepCollectionEquality().hash(members),const DeepCollectionEquality().hash(requests));

@override
String toString() {
  return 'MembersAccessResponseModel(restaurantName: $restaurantName, isOwner: $isOwner, joinCode: $joinCode, currencyCode: $currencyCode, members: $members, requests: $requests)';
}


}

/// @nodoc
abstract mixin class $MembersAccessResponseModelCopyWith<$Res>  {
  factory $MembersAccessResponseModelCopyWith(MembersAccessResponseModel value, $Res Function(MembersAccessResponseModel) _then) = _$MembersAccessResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'restaurant_name') String restaurantName,@JsonKey(name: 'is_owner') bool isOwner,@JsonKey(name: 'join_code') String? joinCode,@JsonKey(name: 'currency_code') String? currencyCode, List<AccessPersonResponseModel> members, List<AccessPersonResponseModel> requests
});




}
/// @nodoc
class _$MembersAccessResponseModelCopyWithImpl<$Res>
    implements $MembersAccessResponseModelCopyWith<$Res> {
  _$MembersAccessResponseModelCopyWithImpl(this._self, this._then);

  final MembersAccessResponseModel _self;
  final $Res Function(MembersAccessResponseModel) _then;

/// Create a copy of MembersAccessResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? restaurantName = null,Object? isOwner = null,Object? joinCode = freezed,Object? currencyCode = freezed,Object? members = null,Object? requests = null,}) {
  return _then(_self.copyWith(
restaurantName: null == restaurantName ? _self.restaurantName : restaurantName // ignore: cast_nullable_to_non_nullable
as String,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,joinCode: freezed == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<AccessPersonResponseModel>,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<AccessPersonResponseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [MembersAccessResponseModel].
extension MembersAccessResponseModelPatterns on MembersAccessResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MembersAccessResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MembersAccessResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MembersAccessResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MembersAccessResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MembersAccessResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MembersAccessResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'restaurant_name')  String restaurantName, @JsonKey(name: 'is_owner')  bool isOwner, @JsonKey(name: 'join_code')  String? joinCode, @JsonKey(name: 'currency_code')  String? currencyCode,  List<AccessPersonResponseModel> members,  List<AccessPersonResponseModel> requests)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MembersAccessResponseModel() when $default != null:
return $default(_that.restaurantName,_that.isOwner,_that.joinCode,_that.currencyCode,_that.members,_that.requests);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'restaurant_name')  String restaurantName, @JsonKey(name: 'is_owner')  bool isOwner, @JsonKey(name: 'join_code')  String? joinCode, @JsonKey(name: 'currency_code')  String? currencyCode,  List<AccessPersonResponseModel> members,  List<AccessPersonResponseModel> requests)  $default,) {final _that = this;
switch (_that) {
case _MembersAccessResponseModel():
return $default(_that.restaurantName,_that.isOwner,_that.joinCode,_that.currencyCode,_that.members,_that.requests);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'restaurant_name')  String restaurantName, @JsonKey(name: 'is_owner')  bool isOwner, @JsonKey(name: 'join_code')  String? joinCode, @JsonKey(name: 'currency_code')  String? currencyCode,  List<AccessPersonResponseModel> members,  List<AccessPersonResponseModel> requests)?  $default,) {final _that = this;
switch (_that) {
case _MembersAccessResponseModel() when $default != null:
return $default(_that.restaurantName,_that.isOwner,_that.joinCode,_that.currencyCode,_that.members,_that.requests);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MembersAccessResponseModel extends MembersAccessResponseModel {
  const _MembersAccessResponseModel({@JsonKey(name: 'restaurant_name') required this.restaurantName, @JsonKey(name: 'is_owner') required this.isOwner, @JsonKey(name: 'join_code') this.joinCode, @JsonKey(name: 'currency_code') this.currencyCode, required final  List<AccessPersonResponseModel> members, required final  List<AccessPersonResponseModel> requests}): _members = members,_requests = requests,super._();
  factory _MembersAccessResponseModel.fromJson(Map<String, dynamic> json) => _$MembersAccessResponseModelFromJson(json);

@override@JsonKey(name: 'restaurant_name') final  String restaurantName;
@override@JsonKey(name: 'is_owner') final  bool isOwner;
@override@JsonKey(name: 'join_code') final  String? joinCode;
@override@JsonKey(name: 'currency_code') final  String? currencyCode;
 final  List<AccessPersonResponseModel> _members;
@override List<AccessPersonResponseModel> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

 final  List<AccessPersonResponseModel> _requests;
@override List<AccessPersonResponseModel> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}


/// Create a copy of MembersAccessResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MembersAccessResponseModelCopyWith<_MembersAccessResponseModel> get copyWith => __$MembersAccessResponseModelCopyWithImpl<_MembersAccessResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MembersAccessResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MembersAccessResponseModel&&(identical(other.restaurantName, restaurantName) || other.restaurantName == restaurantName)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.joinCode, joinCode) || other.joinCode == joinCode)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&const DeepCollectionEquality().equals(other._members, _members)&&const DeepCollectionEquality().equals(other._requests, _requests));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,restaurantName,isOwner,joinCode,currencyCode,const DeepCollectionEquality().hash(_members),const DeepCollectionEquality().hash(_requests));

@override
String toString() {
  return 'MembersAccessResponseModel(restaurantName: $restaurantName, isOwner: $isOwner, joinCode: $joinCode, currencyCode: $currencyCode, members: $members, requests: $requests)';
}


}

/// @nodoc
abstract mixin class _$MembersAccessResponseModelCopyWith<$Res> implements $MembersAccessResponseModelCopyWith<$Res> {
  factory _$MembersAccessResponseModelCopyWith(_MembersAccessResponseModel value, $Res Function(_MembersAccessResponseModel) _then) = __$MembersAccessResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'restaurant_name') String restaurantName,@JsonKey(name: 'is_owner') bool isOwner,@JsonKey(name: 'join_code') String? joinCode,@JsonKey(name: 'currency_code') String? currencyCode, List<AccessPersonResponseModel> members, List<AccessPersonResponseModel> requests
});




}
/// @nodoc
class __$MembersAccessResponseModelCopyWithImpl<$Res>
    implements _$MembersAccessResponseModelCopyWith<$Res> {
  __$MembersAccessResponseModelCopyWithImpl(this._self, this._then);

  final _MembersAccessResponseModel _self;
  final $Res Function(_MembersAccessResponseModel) _then;

/// Create a copy of MembersAccessResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? restaurantName = null,Object? isOwner = null,Object? joinCode = freezed,Object? currencyCode = freezed,Object? members = null,Object? requests = null,}) {
  return _then(_MembersAccessResponseModel(
restaurantName: null == restaurantName ? _self.restaurantName : restaurantName // ignore: cast_nullable_to_non_nullable
as String,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,joinCode: freezed == joinCode ? _self.joinCode : joinCode // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<AccessPersonResponseModel>,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<AccessPersonResponseModel>,
  ));
}


}

// dart format on
