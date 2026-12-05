// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseRequestModel {

@JsonKey(name: 'p_id') String? get id;@JsonKey(name: 'p_category_id') String get categoryId;@JsonKey(name: 'p_amount') num get amount;@JsonKey(name: 'p_description') String get description;@JsonKey(name: 'p_expense_type') String get expenseType;@JsonKey(name: 'p_expense_date') String get expenseDate;@JsonKey(name: 'p_notes') String? get notes;
/// Create a copy of ExpenseRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseRequestModelCopyWith<ExpenseRequestModel> get copyWith => _$ExpenseRequestModelCopyWithImpl<ExpenseRequestModel>(this as ExpenseRequestModel, _$identity);

  /// Serializes this ExpenseRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.expenseDate, expenseDate) || other.expenseDate == expenseDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,amount,description,expenseType,expenseDate,notes);

@override
String toString() {
  return 'ExpenseRequestModel(id: $id, categoryId: $categoryId, amount: $amount, description: $description, expenseType: $expenseType, expenseDate: $expenseDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $ExpenseRequestModelCopyWith<$Res>  {
  factory $ExpenseRequestModelCopyWith(ExpenseRequestModel value, $Res Function(ExpenseRequestModel) _then) = _$ExpenseRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'p_id') String? id,@JsonKey(name: 'p_category_id') String categoryId,@JsonKey(name: 'p_amount') num amount,@JsonKey(name: 'p_description') String description,@JsonKey(name: 'p_expense_type') String expenseType,@JsonKey(name: 'p_expense_date') String expenseDate,@JsonKey(name: 'p_notes') String? notes
});




}
/// @nodoc
class _$ExpenseRequestModelCopyWithImpl<$Res>
    implements $ExpenseRequestModelCopyWith<$Res> {
  _$ExpenseRequestModelCopyWithImpl(this._self, this._then);

  final ExpenseRequestModel _self;
  final $Res Function(ExpenseRequestModel) _then;

/// Create a copy of ExpenseRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? categoryId = null,Object? amount = null,Object? description = null,Object? expenseType = null,Object? expenseDate = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,expenseDate: null == expenseDate ? _self.expenseDate : expenseDate // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseRequestModel].
extension ExpenseRequestModelPatterns on ExpenseRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'p_id')  String? id, @JsonKey(name: 'p_category_id')  String categoryId, @JsonKey(name: 'p_amount')  num amount, @JsonKey(name: 'p_description')  String description, @JsonKey(name: 'p_expense_type')  String expenseType, @JsonKey(name: 'p_expense_date')  String expenseDate, @JsonKey(name: 'p_notes')  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseRequestModel() when $default != null:
return $default(_that.id,_that.categoryId,_that.amount,_that.description,_that.expenseType,_that.expenseDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'p_id')  String? id, @JsonKey(name: 'p_category_id')  String categoryId, @JsonKey(name: 'p_amount')  num amount, @JsonKey(name: 'p_description')  String description, @JsonKey(name: 'p_expense_type')  String expenseType, @JsonKey(name: 'p_expense_date')  String expenseDate, @JsonKey(name: 'p_notes')  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ExpenseRequestModel():
return $default(_that.id,_that.categoryId,_that.amount,_that.description,_that.expenseType,_that.expenseDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'p_id')  String? id, @JsonKey(name: 'p_category_id')  String categoryId, @JsonKey(name: 'p_amount')  num amount, @JsonKey(name: 'p_description')  String description, @JsonKey(name: 'p_expense_type')  String expenseType, @JsonKey(name: 'p_expense_date')  String expenseDate, @JsonKey(name: 'p_notes')  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseRequestModel() when $default != null:
return $default(_that.id,_that.categoryId,_that.amount,_that.description,_that.expenseType,_that.expenseDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseRequestModel implements ExpenseRequestModel {
  const _ExpenseRequestModel({@JsonKey(name: 'p_id') this.id, @JsonKey(name: 'p_category_id') required this.categoryId, @JsonKey(name: 'p_amount') required this.amount, @JsonKey(name: 'p_description') required this.description, @JsonKey(name: 'p_expense_type') required this.expenseType, @JsonKey(name: 'p_expense_date') required this.expenseDate, @JsonKey(name: 'p_notes') this.notes});
  factory _ExpenseRequestModel.fromJson(Map<String, dynamic> json) => _$ExpenseRequestModelFromJson(json);

@override@JsonKey(name: 'p_id') final  String? id;
@override@JsonKey(name: 'p_category_id') final  String categoryId;
@override@JsonKey(name: 'p_amount') final  num amount;
@override@JsonKey(name: 'p_description') final  String description;
@override@JsonKey(name: 'p_expense_type') final  String expenseType;
@override@JsonKey(name: 'p_expense_date') final  String expenseDate;
@override@JsonKey(name: 'p_notes') final  String? notes;

/// Create a copy of ExpenseRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseRequestModelCopyWith<_ExpenseRequestModel> get copyWith => __$ExpenseRequestModelCopyWithImpl<_ExpenseRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.expenseDate, expenseDate) || other.expenseDate == expenseDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,amount,description,expenseType,expenseDate,notes);

@override
String toString() {
  return 'ExpenseRequestModel(id: $id, categoryId: $categoryId, amount: $amount, description: $description, expenseType: $expenseType, expenseDate: $expenseDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ExpenseRequestModelCopyWith<$Res> implements $ExpenseRequestModelCopyWith<$Res> {
  factory _$ExpenseRequestModelCopyWith(_ExpenseRequestModel value, $Res Function(_ExpenseRequestModel) _then) = __$ExpenseRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'p_id') String? id,@JsonKey(name: 'p_category_id') String categoryId,@JsonKey(name: 'p_amount') num amount,@JsonKey(name: 'p_description') String description,@JsonKey(name: 'p_expense_type') String expenseType,@JsonKey(name: 'p_expense_date') String expenseDate,@JsonKey(name: 'p_notes') String? notes
});




}
/// @nodoc
class __$ExpenseRequestModelCopyWithImpl<$Res>
    implements _$ExpenseRequestModelCopyWith<$Res> {
  __$ExpenseRequestModelCopyWithImpl(this._self, this._then);

  final _ExpenseRequestModel _self;
  final $Res Function(_ExpenseRequestModel) _then;

/// Create a copy of ExpenseRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? categoryId = null,Object? amount = null,Object? description = null,Object? expenseType = null,Object? expenseDate = null,Object? notes = freezed,}) {
  return _then(_ExpenseRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,expenseDate: null == expenseDate ? _self.expenseDate : expenseDate // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
