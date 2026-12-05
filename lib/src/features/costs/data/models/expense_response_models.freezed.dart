// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_response_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseSummaryResponseModel {

@JsonKey(name: 'total_expenses') num get totalExpenses;@JsonKey(name: 'total_transactions') int get totalTransactions;@JsonKey(name: 'previous_expenses') num get previousExpenses;@JsonKey(name: 'expense_change_percent') num? get expenseChangePercent;
/// Create a copy of ExpenseSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseSummaryResponseModelCopyWith<ExpenseSummaryResponseModel> get copyWith => _$ExpenseSummaryResponseModelCopyWithImpl<ExpenseSummaryResponseModel>(this as ExpenseSummaryResponseModel, _$identity);

  /// Serializes this ExpenseSummaryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseSummaryResponseModel&&(identical(other.totalExpenses, totalExpenses) || other.totalExpenses == totalExpenses)&&(identical(other.totalTransactions, totalTransactions) || other.totalTransactions == totalTransactions)&&(identical(other.previousExpenses, previousExpenses) || other.previousExpenses == previousExpenses)&&(identical(other.expenseChangePercent, expenseChangePercent) || other.expenseChangePercent == expenseChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalExpenses,totalTransactions,previousExpenses,expenseChangePercent);

@override
String toString() {
  return 'ExpenseSummaryResponseModel(totalExpenses: $totalExpenses, totalTransactions: $totalTransactions, previousExpenses: $previousExpenses, expenseChangePercent: $expenseChangePercent)';
}


}

/// @nodoc
abstract mixin class $ExpenseSummaryResponseModelCopyWith<$Res>  {
  factory $ExpenseSummaryResponseModelCopyWith(ExpenseSummaryResponseModel value, $Res Function(ExpenseSummaryResponseModel) _then) = _$ExpenseSummaryResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_expenses') num totalExpenses,@JsonKey(name: 'total_transactions') int totalTransactions,@JsonKey(name: 'previous_expenses') num previousExpenses,@JsonKey(name: 'expense_change_percent') num? expenseChangePercent
});




}
/// @nodoc
class _$ExpenseSummaryResponseModelCopyWithImpl<$Res>
    implements $ExpenseSummaryResponseModelCopyWith<$Res> {
  _$ExpenseSummaryResponseModelCopyWithImpl(this._self, this._then);

  final ExpenseSummaryResponseModel _self;
  final $Res Function(ExpenseSummaryResponseModel) _then;

/// Create a copy of ExpenseSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalExpenses = null,Object? totalTransactions = null,Object? previousExpenses = null,Object? expenseChangePercent = freezed,}) {
  return _then(_self.copyWith(
totalExpenses: null == totalExpenses ? _self.totalExpenses : totalExpenses // ignore: cast_nullable_to_non_nullable
as num,totalTransactions: null == totalTransactions ? _self.totalTransactions : totalTransactions // ignore: cast_nullable_to_non_nullable
as int,previousExpenses: null == previousExpenses ? _self.previousExpenses : previousExpenses // ignore: cast_nullable_to_non_nullable
as num,expenseChangePercent: freezed == expenseChangePercent ? _self.expenseChangePercent : expenseChangePercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseSummaryResponseModel].
extension ExpenseSummaryResponseModelPatterns on ExpenseSummaryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseSummaryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseSummaryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseSummaryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseSummaryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseSummaryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_expenses')  num totalExpenses, @JsonKey(name: 'total_transactions')  int totalTransactions, @JsonKey(name: 'previous_expenses')  num previousExpenses, @JsonKey(name: 'expense_change_percent')  num? expenseChangePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseSummaryResponseModel() when $default != null:
return $default(_that.totalExpenses,_that.totalTransactions,_that.previousExpenses,_that.expenseChangePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_expenses')  num totalExpenses, @JsonKey(name: 'total_transactions')  int totalTransactions, @JsonKey(name: 'previous_expenses')  num previousExpenses, @JsonKey(name: 'expense_change_percent')  num? expenseChangePercent)  $default,) {final _that = this;
switch (_that) {
case _ExpenseSummaryResponseModel():
return $default(_that.totalExpenses,_that.totalTransactions,_that.previousExpenses,_that.expenseChangePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_expenses')  num totalExpenses, @JsonKey(name: 'total_transactions')  int totalTransactions, @JsonKey(name: 'previous_expenses')  num previousExpenses, @JsonKey(name: 'expense_change_percent')  num? expenseChangePercent)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseSummaryResponseModel() when $default != null:
return $default(_that.totalExpenses,_that.totalTransactions,_that.previousExpenses,_that.expenseChangePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseSummaryResponseModel extends ExpenseSummaryResponseModel {
  const _ExpenseSummaryResponseModel({@JsonKey(name: 'total_expenses') required this.totalExpenses, @JsonKey(name: 'total_transactions') required this.totalTransactions, @JsonKey(name: 'previous_expenses') this.previousExpenses = 0, @JsonKey(name: 'expense_change_percent') this.expenseChangePercent}): super._();
  factory _ExpenseSummaryResponseModel.fromJson(Map<String, dynamic> json) => _$ExpenseSummaryResponseModelFromJson(json);

@override@JsonKey(name: 'total_expenses') final  num totalExpenses;
@override@JsonKey(name: 'total_transactions') final  int totalTransactions;
@override@JsonKey(name: 'previous_expenses') final  num previousExpenses;
@override@JsonKey(name: 'expense_change_percent') final  num? expenseChangePercent;

/// Create a copy of ExpenseSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseSummaryResponseModelCopyWith<_ExpenseSummaryResponseModel> get copyWith => __$ExpenseSummaryResponseModelCopyWithImpl<_ExpenseSummaryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseSummaryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseSummaryResponseModel&&(identical(other.totalExpenses, totalExpenses) || other.totalExpenses == totalExpenses)&&(identical(other.totalTransactions, totalTransactions) || other.totalTransactions == totalTransactions)&&(identical(other.previousExpenses, previousExpenses) || other.previousExpenses == previousExpenses)&&(identical(other.expenseChangePercent, expenseChangePercent) || other.expenseChangePercent == expenseChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalExpenses,totalTransactions,previousExpenses,expenseChangePercent);

@override
String toString() {
  return 'ExpenseSummaryResponseModel(totalExpenses: $totalExpenses, totalTransactions: $totalTransactions, previousExpenses: $previousExpenses, expenseChangePercent: $expenseChangePercent)';
}


}

/// @nodoc
abstract mixin class _$ExpenseSummaryResponseModelCopyWith<$Res> implements $ExpenseSummaryResponseModelCopyWith<$Res> {
  factory _$ExpenseSummaryResponseModelCopyWith(_ExpenseSummaryResponseModel value, $Res Function(_ExpenseSummaryResponseModel) _then) = __$ExpenseSummaryResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_expenses') num totalExpenses,@JsonKey(name: 'total_transactions') int totalTransactions,@JsonKey(name: 'previous_expenses') num previousExpenses,@JsonKey(name: 'expense_change_percent') num? expenseChangePercent
});




}
/// @nodoc
class __$ExpenseSummaryResponseModelCopyWithImpl<$Res>
    implements _$ExpenseSummaryResponseModelCopyWith<$Res> {
  __$ExpenseSummaryResponseModelCopyWithImpl(this._self, this._then);

  final _ExpenseSummaryResponseModel _self;
  final $Res Function(_ExpenseSummaryResponseModel) _then;

/// Create a copy of ExpenseSummaryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalExpenses = null,Object? totalTransactions = null,Object? previousExpenses = null,Object? expenseChangePercent = freezed,}) {
  return _then(_ExpenseSummaryResponseModel(
totalExpenses: null == totalExpenses ? _self.totalExpenses : totalExpenses // ignore: cast_nullable_to_non_nullable
as num,totalTransactions: null == totalTransactions ? _self.totalTransactions : totalTransactions // ignore: cast_nullable_to_non_nullable
as int,previousExpenses: null == previousExpenses ? _self.previousExpenses : previousExpenses // ignore: cast_nullable_to_non_nullable
as num,expenseChangePercent: freezed == expenseChangePercent ? _self.expenseChangePercent : expenseChangePercent // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$ExpenseCategoryTotalResponseModel {

@JsonKey(name: 'category_id') String get categoryId;@JsonKey(name: 'category_name') String get categoryName;@JsonKey(name: 'expense_type') String get expenseType;@JsonKey(name: 'total_amount') num get totalAmount;@JsonKey(name: 'transaction_count') int get transactionCount;@JsonKey(name: 'expense_share_percent') num get expenseSharePercent;
/// Create a copy of ExpenseCategoryTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoryTotalResponseModelCopyWith<ExpenseCategoryTotalResponseModel> get copyWith => _$ExpenseCategoryTotalResponseModelCopyWithImpl<ExpenseCategoryTotalResponseModel>(this as ExpenseCategoryTotalResponseModel, _$identity);

  /// Serializes this ExpenseCategoryTotalResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryTotalResponseModel&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.expenseSharePercent, expenseSharePercent) || other.expenseSharePercent == expenseSharePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,categoryName,expenseType,totalAmount,transactionCount,expenseSharePercent);

@override
String toString() {
  return 'ExpenseCategoryTotalResponseModel(categoryId: $categoryId, categoryName: $categoryName, expenseType: $expenseType, totalAmount: $totalAmount, transactionCount: $transactionCount, expenseSharePercent: $expenseSharePercent)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoryTotalResponseModelCopyWith<$Res>  {
  factory $ExpenseCategoryTotalResponseModelCopyWith(ExpenseCategoryTotalResponseModel value, $Res Function(ExpenseCategoryTotalResponseModel) _then) = _$ExpenseCategoryTotalResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'category_id') String categoryId,@JsonKey(name: 'category_name') String categoryName,@JsonKey(name: 'expense_type') String expenseType,@JsonKey(name: 'total_amount') num totalAmount,@JsonKey(name: 'transaction_count') int transactionCount,@JsonKey(name: 'expense_share_percent') num expenseSharePercent
});




}
/// @nodoc
class _$ExpenseCategoryTotalResponseModelCopyWithImpl<$Res>
    implements $ExpenseCategoryTotalResponseModelCopyWith<$Res> {
  _$ExpenseCategoryTotalResponseModelCopyWithImpl(this._self, this._then);

  final ExpenseCategoryTotalResponseModel _self;
  final $Res Function(ExpenseCategoryTotalResponseModel) _then;

/// Create a copy of ExpenseCategoryTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? categoryName = null,Object? expenseType = null,Object? totalAmount = null,Object? transactionCount = null,Object? expenseSharePercent = null,}) {
  return _then(_self.copyWith(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,expenseSharePercent: null == expenseSharePercent ? _self.expenseSharePercent : expenseSharePercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseCategoryTotalResponseModel].
extension ExpenseCategoryTotalResponseModelPatterns on ExpenseCategoryTotalResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseCategoryTotalResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseCategoryTotalResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseCategoryTotalResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseCategoryTotalResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseCategoryTotalResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseCategoryTotalResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'total_amount')  num totalAmount, @JsonKey(name: 'transaction_count')  int transactionCount, @JsonKey(name: 'expense_share_percent')  num expenseSharePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseCategoryTotalResponseModel() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.expenseType,_that.totalAmount,_that.transactionCount,_that.expenseSharePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'total_amount')  num totalAmount, @JsonKey(name: 'transaction_count')  int transactionCount, @JsonKey(name: 'expense_share_percent')  num expenseSharePercent)  $default,) {final _that = this;
switch (_that) {
case _ExpenseCategoryTotalResponseModel():
return $default(_that.categoryId,_that.categoryName,_that.expenseType,_that.totalAmount,_that.transactionCount,_that.expenseSharePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'total_amount')  num totalAmount, @JsonKey(name: 'transaction_count')  int transactionCount, @JsonKey(name: 'expense_share_percent')  num expenseSharePercent)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseCategoryTotalResponseModel() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.expenseType,_that.totalAmount,_that.transactionCount,_that.expenseSharePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseCategoryTotalResponseModel extends ExpenseCategoryTotalResponseModel {
  const _ExpenseCategoryTotalResponseModel({@JsonKey(name: 'category_id') required this.categoryId, @JsonKey(name: 'category_name') required this.categoryName, @JsonKey(name: 'expense_type') required this.expenseType, @JsonKey(name: 'total_amount') required this.totalAmount, @JsonKey(name: 'transaction_count') required this.transactionCount, @JsonKey(name: 'expense_share_percent') required this.expenseSharePercent}): super._();
  factory _ExpenseCategoryTotalResponseModel.fromJson(Map<String, dynamic> json) => _$ExpenseCategoryTotalResponseModelFromJson(json);

@override@JsonKey(name: 'category_id') final  String categoryId;
@override@JsonKey(name: 'category_name') final  String categoryName;
@override@JsonKey(name: 'expense_type') final  String expenseType;
@override@JsonKey(name: 'total_amount') final  num totalAmount;
@override@JsonKey(name: 'transaction_count') final  int transactionCount;
@override@JsonKey(name: 'expense_share_percent') final  num expenseSharePercent;

/// Create a copy of ExpenseCategoryTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseCategoryTotalResponseModelCopyWith<_ExpenseCategoryTotalResponseModel> get copyWith => __$ExpenseCategoryTotalResponseModelCopyWithImpl<_ExpenseCategoryTotalResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseCategoryTotalResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseCategoryTotalResponseModel&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.expenseSharePercent, expenseSharePercent) || other.expenseSharePercent == expenseSharePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,categoryName,expenseType,totalAmount,transactionCount,expenseSharePercent);

@override
String toString() {
  return 'ExpenseCategoryTotalResponseModel(categoryId: $categoryId, categoryName: $categoryName, expenseType: $expenseType, totalAmount: $totalAmount, transactionCount: $transactionCount, expenseSharePercent: $expenseSharePercent)';
}


}

/// @nodoc
abstract mixin class _$ExpenseCategoryTotalResponseModelCopyWith<$Res> implements $ExpenseCategoryTotalResponseModelCopyWith<$Res> {
  factory _$ExpenseCategoryTotalResponseModelCopyWith(_ExpenseCategoryTotalResponseModel value, $Res Function(_ExpenseCategoryTotalResponseModel) _then) = __$ExpenseCategoryTotalResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'category_id') String categoryId,@JsonKey(name: 'category_name') String categoryName,@JsonKey(name: 'expense_type') String expenseType,@JsonKey(name: 'total_amount') num totalAmount,@JsonKey(name: 'transaction_count') int transactionCount,@JsonKey(name: 'expense_share_percent') num expenseSharePercent
});




}
/// @nodoc
class __$ExpenseCategoryTotalResponseModelCopyWithImpl<$Res>
    implements _$ExpenseCategoryTotalResponseModelCopyWith<$Res> {
  __$ExpenseCategoryTotalResponseModelCopyWithImpl(this._self, this._then);

  final _ExpenseCategoryTotalResponseModel _self;
  final $Res Function(_ExpenseCategoryTotalResponseModel) _then;

/// Create a copy of ExpenseCategoryTotalResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? categoryName = null,Object? expenseType = null,Object? totalAmount = null,Object? transactionCount = null,Object? expenseSharePercent = null,}) {
  return _then(_ExpenseCategoryTotalResponseModel(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as num,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,expenseSharePercent: null == expenseSharePercent ? _self.expenseSharePercent : expenseSharePercent // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$ExpenseResponseModel {

 String get id; num get amount; String get description; String? get notes;@JsonKey(name: 'receipt_path') String? get receiptPath;@JsonKey(name: 'expense_type') String get expenseType;@JsonKey(name: 'category_id') String get categoryId;@JsonKey(name: 'category_name') String get categoryName;@JsonKey(name: 'local_expense_at') String get localExpenseAt;
/// Create a copy of ExpenseResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseResponseModelCopyWith<ExpenseResponseModel> get copyWith => _$ExpenseResponseModelCopyWithImpl<ExpenseResponseModel>(this as ExpenseResponseModel, _$identity);

  /// Serializes this ExpenseResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.receiptPath, receiptPath) || other.receiptPath == receiptPath)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.localExpenseAt, localExpenseAt) || other.localExpenseAt == localExpenseAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amount,description,notes,receiptPath,expenseType,categoryId,categoryName,localExpenseAt);

@override
String toString() {
  return 'ExpenseResponseModel(id: $id, amount: $amount, description: $description, notes: $notes, receiptPath: $receiptPath, expenseType: $expenseType, categoryId: $categoryId, categoryName: $categoryName, localExpenseAt: $localExpenseAt)';
}


}

/// @nodoc
abstract mixin class $ExpenseResponseModelCopyWith<$Res>  {
  factory $ExpenseResponseModelCopyWith(ExpenseResponseModel value, $Res Function(ExpenseResponseModel) _then) = _$ExpenseResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, num amount, String description, String? notes,@JsonKey(name: 'receipt_path') String? receiptPath,@JsonKey(name: 'expense_type') String expenseType,@JsonKey(name: 'category_id') String categoryId,@JsonKey(name: 'category_name') String categoryName,@JsonKey(name: 'local_expense_at') String localExpenseAt
});




}
/// @nodoc
class _$ExpenseResponseModelCopyWithImpl<$Res>
    implements $ExpenseResponseModelCopyWith<$Res> {
  _$ExpenseResponseModelCopyWithImpl(this._self, this._then);

  final ExpenseResponseModel _self;
  final $Res Function(ExpenseResponseModel) _then;

/// Create a copy of ExpenseResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? description = null,Object? notes = freezed,Object? receiptPath = freezed,Object? expenseType = null,Object? categoryId = null,Object? categoryName = null,Object? localExpenseAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,receiptPath: freezed == receiptPath ? _self.receiptPath : receiptPath // ignore: cast_nullable_to_non_nullable
as String?,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,localExpenseAt: null == localExpenseAt ? _self.localExpenseAt : localExpenseAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseResponseModel].
extension ExpenseResponseModelPatterns on ExpenseResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  num amount,  String description,  String? notes, @JsonKey(name: 'receipt_path')  String? receiptPath, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName, @JsonKey(name: 'local_expense_at')  String localExpenseAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseResponseModel() when $default != null:
return $default(_that.id,_that.amount,_that.description,_that.notes,_that.receiptPath,_that.expenseType,_that.categoryId,_that.categoryName,_that.localExpenseAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  num amount,  String description,  String? notes, @JsonKey(name: 'receipt_path')  String? receiptPath, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName, @JsonKey(name: 'local_expense_at')  String localExpenseAt)  $default,) {final _that = this;
switch (_that) {
case _ExpenseResponseModel():
return $default(_that.id,_that.amount,_that.description,_that.notes,_that.receiptPath,_that.expenseType,_that.categoryId,_that.categoryName,_that.localExpenseAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  num amount,  String description,  String? notes, @JsonKey(name: 'receipt_path')  String? receiptPath, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName, @JsonKey(name: 'local_expense_at')  String localExpenseAt)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseResponseModel() when $default != null:
return $default(_that.id,_that.amount,_that.description,_that.notes,_that.receiptPath,_that.expenseType,_that.categoryId,_that.categoryName,_that.localExpenseAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseResponseModel extends ExpenseResponseModel {
  const _ExpenseResponseModel({required this.id, required this.amount, required this.description, this.notes, @JsonKey(name: 'receipt_path') this.receiptPath, @JsonKey(name: 'expense_type') required this.expenseType, @JsonKey(name: 'category_id') required this.categoryId, @JsonKey(name: 'category_name') required this.categoryName, @JsonKey(name: 'local_expense_at') required this.localExpenseAt}): super._();
  factory _ExpenseResponseModel.fromJson(Map<String, dynamic> json) => _$ExpenseResponseModelFromJson(json);

@override final  String id;
@override final  num amount;
@override final  String description;
@override final  String? notes;
@override@JsonKey(name: 'receipt_path') final  String? receiptPath;
@override@JsonKey(name: 'expense_type') final  String expenseType;
@override@JsonKey(name: 'category_id') final  String categoryId;
@override@JsonKey(name: 'category_name') final  String categoryName;
@override@JsonKey(name: 'local_expense_at') final  String localExpenseAt;

/// Create a copy of ExpenseResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseResponseModelCopyWith<_ExpenseResponseModel> get copyWith => __$ExpenseResponseModelCopyWithImpl<_ExpenseResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.receiptPath, receiptPath) || other.receiptPath == receiptPath)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.localExpenseAt, localExpenseAt) || other.localExpenseAt == localExpenseAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amount,description,notes,receiptPath,expenseType,categoryId,categoryName,localExpenseAt);

@override
String toString() {
  return 'ExpenseResponseModel(id: $id, amount: $amount, description: $description, notes: $notes, receiptPath: $receiptPath, expenseType: $expenseType, categoryId: $categoryId, categoryName: $categoryName, localExpenseAt: $localExpenseAt)';
}


}

/// @nodoc
abstract mixin class _$ExpenseResponseModelCopyWith<$Res> implements $ExpenseResponseModelCopyWith<$Res> {
  factory _$ExpenseResponseModelCopyWith(_ExpenseResponseModel value, $Res Function(_ExpenseResponseModel) _then) = __$ExpenseResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, num amount, String description, String? notes,@JsonKey(name: 'receipt_path') String? receiptPath,@JsonKey(name: 'expense_type') String expenseType,@JsonKey(name: 'category_id') String categoryId,@JsonKey(name: 'category_name') String categoryName,@JsonKey(name: 'local_expense_at') String localExpenseAt
});




}
/// @nodoc
class __$ExpenseResponseModelCopyWithImpl<$Res>
    implements _$ExpenseResponseModelCopyWith<$Res> {
  __$ExpenseResponseModelCopyWithImpl(this._self, this._then);

  final _ExpenseResponseModel _self;
  final $Res Function(_ExpenseResponseModel) _then;

/// Create a copy of ExpenseResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? description = null,Object? notes = freezed,Object? receiptPath = freezed,Object? expenseType = null,Object? categoryId = null,Object? categoryName = null,Object? localExpenseAt = null,}) {
  return _then(_ExpenseResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,receiptPath: freezed == receiptPath ? _self.receiptPath : receiptPath // ignore: cast_nullable_to_non_nullable
as String?,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,localExpenseAt: null == localExpenseAt ? _self.localExpenseAt : localExpenseAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExpenseCategoryResponseModel {

 String get id; String get name;@JsonKey(name: 'expense_type') String get expenseType;@JsonKey(name: 'is_system') bool get isSystem;/// PostgREST embedded count: `[{"count": 3}]`.
 List<Map<String, dynamic>> get expenses;
/// Create a copy of ExpenseCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoryResponseModelCopyWith<ExpenseCategoryResponseModel> get copyWith => _$ExpenseCategoryResponseModelCopyWithImpl<ExpenseCategoryResponseModel>(this as ExpenseCategoryResponseModel, _$identity);

  /// Serializes this ExpenseCategoryResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&const DeepCollectionEquality().equals(other.expenses, expenses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,expenseType,isSystem,const DeepCollectionEquality().hash(expenses));

@override
String toString() {
  return 'ExpenseCategoryResponseModel(id: $id, name: $name, expenseType: $expenseType, isSystem: $isSystem, expenses: $expenses)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoryResponseModelCopyWith<$Res>  {
  factory $ExpenseCategoryResponseModelCopyWith(ExpenseCategoryResponseModel value, $Res Function(ExpenseCategoryResponseModel) _then) = _$ExpenseCategoryResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'expense_type') String expenseType,@JsonKey(name: 'is_system') bool isSystem, List<Map<String, dynamic>> expenses
});




}
/// @nodoc
class _$ExpenseCategoryResponseModelCopyWithImpl<$Res>
    implements $ExpenseCategoryResponseModelCopyWith<$Res> {
  _$ExpenseCategoryResponseModelCopyWithImpl(this._self, this._then);

  final ExpenseCategoryResponseModel _self;
  final $Res Function(ExpenseCategoryResponseModel) _then;

/// Create a copy of ExpenseCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? expenseType = null,Object? isSystem = null,Object? expenses = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseCategoryResponseModel].
extension ExpenseCategoryResponseModelPatterns on ExpenseCategoryResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseCategoryResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseCategoryResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseCategoryResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseCategoryResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseCategoryResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseCategoryResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'is_system')  bool isSystem,  List<Map<String, dynamic>> expenses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseCategoryResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.expenseType,_that.isSystem,_that.expenses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'is_system')  bool isSystem,  List<Map<String, dynamic>> expenses)  $default,) {final _that = this;
switch (_that) {
case _ExpenseCategoryResponseModel():
return $default(_that.id,_that.name,_that.expenseType,_that.isSystem,_that.expenses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'expense_type')  String expenseType, @JsonKey(name: 'is_system')  bool isSystem,  List<Map<String, dynamic>> expenses)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseCategoryResponseModel() when $default != null:
return $default(_that.id,_that.name,_that.expenseType,_that.isSystem,_that.expenses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseCategoryResponseModel extends ExpenseCategoryResponseModel {
  const _ExpenseCategoryResponseModel({required this.id, required this.name, @JsonKey(name: 'expense_type') required this.expenseType, @JsonKey(name: 'is_system') required this.isSystem, final  List<Map<String, dynamic>> expenses = const <Map<String, dynamic>>[]}): _expenses = expenses,super._();
  factory _ExpenseCategoryResponseModel.fromJson(Map<String, dynamic> json) => _$ExpenseCategoryResponseModelFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'expense_type') final  String expenseType;
@override@JsonKey(name: 'is_system') final  bool isSystem;
/// PostgREST embedded count: `[{"count": 3}]`.
 final  List<Map<String, dynamic>> _expenses;
/// PostgREST embedded count: `[{"count": 3}]`.
@override@JsonKey() List<Map<String, dynamic>> get expenses {
  if (_expenses is EqualUnmodifiableListView) return _expenses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenses);
}


/// Create a copy of ExpenseCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseCategoryResponseModelCopyWith<_ExpenseCategoryResponseModel> get copyWith => __$ExpenseCategoryResponseModelCopyWithImpl<_ExpenseCategoryResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseCategoryResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseCategoryResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.expenseType, expenseType) || other.expenseType == expenseType)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&const DeepCollectionEquality().equals(other._expenses, _expenses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,expenseType,isSystem,const DeepCollectionEquality().hash(_expenses));

@override
String toString() {
  return 'ExpenseCategoryResponseModel(id: $id, name: $name, expenseType: $expenseType, isSystem: $isSystem, expenses: $expenses)';
}


}

/// @nodoc
abstract mixin class _$ExpenseCategoryResponseModelCopyWith<$Res> implements $ExpenseCategoryResponseModelCopyWith<$Res> {
  factory _$ExpenseCategoryResponseModelCopyWith(_ExpenseCategoryResponseModel value, $Res Function(_ExpenseCategoryResponseModel) _then) = __$ExpenseCategoryResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'expense_type') String expenseType,@JsonKey(name: 'is_system') bool isSystem, List<Map<String, dynamic>> expenses
});




}
/// @nodoc
class __$ExpenseCategoryResponseModelCopyWithImpl<$Res>
    implements _$ExpenseCategoryResponseModelCopyWith<$Res> {
  __$ExpenseCategoryResponseModelCopyWithImpl(this._self, this._then);

  final _ExpenseCategoryResponseModel _self;
  final $Res Function(_ExpenseCategoryResponseModel) _then;

/// Create a copy of ExpenseCategoryResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? expenseType = null,Object? isSystem = null,Object? expenses = null,}) {
  return _then(_ExpenseCategoryResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expenseType: null == expenseType ? _self.expenseType : expenseType // ignore: cast_nullable_to_non_nullable
as String,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,expenses: null == expenses ? _self._expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}


}

// dart format on
