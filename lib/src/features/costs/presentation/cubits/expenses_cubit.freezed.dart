// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpensesState {

 ExpensesStatus get status;/// The restaurant's current date (`RestaurantContextCubit`).
 DateTime get today; AppPeriod get period;/// Set when [period] is [AppPeriod.custom].
 DateTimeRange? get customRange; ExpenseSummary? get summary; List<ExpenseCategoryTotal> get categories; List<Expense> get expenses; bool get hasMore; bool get loadingMore; String? get message;
/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpensesStateCopyWith<ExpensesState> get copyWith => _$ExpensesStateCopyWithImpl<ExpensesState>(this as ExpensesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpensesState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.expenses, expenses)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,summary,const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(expenses),hasMore,loadingMore,message);

@override
String toString() {
  return 'ExpensesState(status: $status, today: $today, period: $period, customRange: $customRange, summary: $summary, categories: $categories, expenses: $expenses, hasMore: $hasMore, loadingMore: $loadingMore, message: $message)';
}


}

/// @nodoc
abstract mixin class $ExpensesStateCopyWith<$Res>  {
  factory $ExpensesStateCopyWith(ExpensesState value, $Res Function(ExpensesState) _then) = _$ExpensesStateCopyWithImpl;
@useResult
$Res call({
 ExpensesStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, ExpenseSummary? summary, List<ExpenseCategoryTotal> categories, List<Expense> expenses, bool hasMore, bool loadingMore, String? message
});




}
/// @nodoc
class _$ExpensesStateCopyWithImpl<$Res>
    implements $ExpensesStateCopyWith<$Res> {
  _$ExpensesStateCopyWithImpl(this._self, this._then);

  final ExpensesState _self;
  final $Res Function(ExpensesState) _then;

/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? summary = freezed,Object? categories = null,Object? expenses = null,Object? hasMore = null,Object? loadingMore = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpensesStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ExpenseSummary?,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategoryTotal>,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<Expense>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpensesState].
extension ExpensesStatePatterns on ExpensesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpensesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpensesState value)  $default,){
final _that = this;
switch (_that) {
case _ExpensesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpensesState value)?  $default,){
final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExpensesStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  ExpenseSummary? summary,  List<ExpenseCategoryTotal> categories,  List<Expense> expenses,  bool hasMore,  bool loadingMore,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.summary,_that.categories,_that.expenses,_that.hasMore,_that.loadingMore,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExpensesStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  ExpenseSummary? summary,  List<ExpenseCategoryTotal> categories,  List<Expense> expenses,  bool hasMore,  bool loadingMore,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ExpensesState():
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.summary,_that.categories,_that.expenses,_that.hasMore,_that.loadingMore,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExpensesStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  ExpenseSummary? summary,  List<ExpenseCategoryTotal> categories,  List<Expense> expenses,  bool hasMore,  bool loadingMore,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ExpensesState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.summary,_that.categories,_that.expenses,_that.hasMore,_that.loadingMore,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ExpensesState extends ExpensesState {
  const _ExpensesState({this.status = ExpensesStatus.initial, required this.today, this.period = AppPeriod.month, this.customRange, this.summary, final  List<ExpenseCategoryTotal> categories = const <ExpenseCategoryTotal>[], final  List<Expense> expenses = const <Expense>[], this.hasMore = false, this.loadingMore = false, this.message}): _categories = categories,_expenses = expenses,super._();
  

@override@JsonKey() final  ExpensesStatus status;
/// The restaurant's current date (`RestaurantContextCubit`).
@override final  DateTime today;
@override@JsonKey() final  AppPeriod period;
/// Set when [period] is [AppPeriod.custom].
@override final  DateTimeRange? customRange;
@override final  ExpenseSummary? summary;
 final  List<ExpenseCategoryTotal> _categories;
@override@JsonKey() List<ExpenseCategoryTotal> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<Expense> _expenses;
@override@JsonKey() List<Expense> get expenses {
  if (_expenses is EqualUnmodifiableListView) return _expenses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenses);
}

@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
@override final  String? message;

/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpensesStateCopyWith<_ExpensesState> get copyWith => __$ExpensesStateCopyWithImpl<_ExpensesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpensesState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._expenses, _expenses)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,summary,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_expenses),hasMore,loadingMore,message);

@override
String toString() {
  return 'ExpensesState(status: $status, today: $today, period: $period, customRange: $customRange, summary: $summary, categories: $categories, expenses: $expenses, hasMore: $hasMore, loadingMore: $loadingMore, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ExpensesStateCopyWith<$Res> implements $ExpensesStateCopyWith<$Res> {
  factory _$ExpensesStateCopyWith(_ExpensesState value, $Res Function(_ExpensesState) _then) = __$ExpensesStateCopyWithImpl;
@override @useResult
$Res call({
 ExpensesStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, ExpenseSummary? summary, List<ExpenseCategoryTotal> categories, List<Expense> expenses, bool hasMore, bool loadingMore, String? message
});




}
/// @nodoc
class __$ExpensesStateCopyWithImpl<$Res>
    implements _$ExpensesStateCopyWith<$Res> {
  __$ExpensesStateCopyWithImpl(this._self, this._then);

  final _ExpensesState _self;
  final $Res Function(_ExpensesState) _then;

/// Create a copy of ExpensesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? summary = freezed,Object? categories = null,Object? expenses = null,Object? hasMore = null,Object? loadingMore = null,Object? message = freezed,}) {
  return _then(_ExpensesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpensesStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ExpenseSummary?,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<ExpenseCategoryTotal>,expenses: null == expenses ? _self._expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<Expense>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
