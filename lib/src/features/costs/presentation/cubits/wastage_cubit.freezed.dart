// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wastage_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WastageState {

 WastageStatus get status;/// The restaurant's current date (`RestaurantContextCubit`).
 DateTime get today; AppPeriod get period;/// Set when [period] is [AppPeriod.custom].
 DateTimeRange? get customRange; WastageSummary? get summary; List<WastageReasonTotal> get reasons; List<WastageEntry> get entries; bool get hasMore; bool get loadingMore; String? get message;
/// Create a copy of WastageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WastageStateCopyWith<WastageState> get copyWith => _$WastageStateCopyWithImpl<WastageState>(this as WastageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WastageState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.reasons, reasons)&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,summary,const DeepCollectionEquality().hash(reasons),const DeepCollectionEquality().hash(entries),hasMore,loadingMore,message);

@override
String toString() {
  return 'WastageState(status: $status, today: $today, period: $period, customRange: $customRange, summary: $summary, reasons: $reasons, entries: $entries, hasMore: $hasMore, loadingMore: $loadingMore, message: $message)';
}


}

/// @nodoc
abstract mixin class $WastageStateCopyWith<$Res>  {
  factory $WastageStateCopyWith(WastageState value, $Res Function(WastageState) _then) = _$WastageStateCopyWithImpl;
@useResult
$Res call({
 WastageStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, WastageSummary? summary, List<WastageReasonTotal> reasons, List<WastageEntry> entries, bool hasMore, bool loadingMore, String? message
});




}
/// @nodoc
class _$WastageStateCopyWithImpl<$Res>
    implements $WastageStateCopyWith<$Res> {
  _$WastageStateCopyWithImpl(this._self, this._then);

  final WastageState _self;
  final $Res Function(WastageState) _then;

/// Create a copy of WastageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? summary = freezed,Object? reasons = null,Object? entries = null,Object? hasMore = null,Object? loadingMore = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WastageStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as WastageSummary?,reasons: null == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<WastageReasonTotal>,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<WastageEntry>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WastageState].
extension WastageStatePatterns on WastageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WastageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WastageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WastageState value)  $default,){
final _that = this;
switch (_that) {
case _WastageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WastageState value)?  $default,){
final _that = this;
switch (_that) {
case _WastageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WastageStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  WastageSummary? summary,  List<WastageReasonTotal> reasons,  List<WastageEntry> entries,  bool hasMore,  bool loadingMore,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WastageState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.summary,_that.reasons,_that.entries,_that.hasMore,_that.loadingMore,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WastageStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  WastageSummary? summary,  List<WastageReasonTotal> reasons,  List<WastageEntry> entries,  bool hasMore,  bool loadingMore,  String? message)  $default,) {final _that = this;
switch (_that) {
case _WastageState():
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.summary,_that.reasons,_that.entries,_that.hasMore,_that.loadingMore,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WastageStatus status,  DateTime today,  AppPeriod period,  DateTimeRange? customRange,  WastageSummary? summary,  List<WastageReasonTotal> reasons,  List<WastageEntry> entries,  bool hasMore,  bool loadingMore,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _WastageState() when $default != null:
return $default(_that.status,_that.today,_that.period,_that.customRange,_that.summary,_that.reasons,_that.entries,_that.hasMore,_that.loadingMore,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _WastageState extends WastageState {
  const _WastageState({this.status = WastageStatus.initial, required this.today, this.period = AppPeriod.month, this.customRange, this.summary, final  List<WastageReasonTotal> reasons = const <WastageReasonTotal>[], final  List<WastageEntry> entries = const <WastageEntry>[], this.hasMore = false, this.loadingMore = false, this.message}): _reasons = reasons,_entries = entries,super._();
  

@override@JsonKey() final  WastageStatus status;
/// The restaurant's current date (`RestaurantContextCubit`).
@override final  DateTime today;
@override@JsonKey() final  AppPeriod period;
/// Set when [period] is [AppPeriod.custom].
@override final  DateTimeRange? customRange;
@override final  WastageSummary? summary;
 final  List<WastageReasonTotal> _reasons;
@override@JsonKey() List<WastageReasonTotal> get reasons {
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reasons);
}

 final  List<WastageEntry> _entries;
@override@JsonKey() List<WastageEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
@override final  String? message;

/// Create a copy of WastageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WastageStateCopyWith<_WastageState> get copyWith => __$WastageStateCopyWithImpl<_WastageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WastageState&&(identical(other.status, status) || other.status == status)&&(identical(other.today, today) || other.today == today)&&(identical(other.period, period) || other.period == period)&&(identical(other.customRange, customRange) || other.customRange == customRange)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._reasons, _reasons)&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,today,period,customRange,summary,const DeepCollectionEquality().hash(_reasons),const DeepCollectionEquality().hash(_entries),hasMore,loadingMore,message);

@override
String toString() {
  return 'WastageState(status: $status, today: $today, period: $period, customRange: $customRange, summary: $summary, reasons: $reasons, entries: $entries, hasMore: $hasMore, loadingMore: $loadingMore, message: $message)';
}


}

/// @nodoc
abstract mixin class _$WastageStateCopyWith<$Res> implements $WastageStateCopyWith<$Res> {
  factory _$WastageStateCopyWith(_WastageState value, $Res Function(_WastageState) _then) = __$WastageStateCopyWithImpl;
@override @useResult
$Res call({
 WastageStatus status, DateTime today, AppPeriod period, DateTimeRange? customRange, WastageSummary? summary, List<WastageReasonTotal> reasons, List<WastageEntry> entries, bool hasMore, bool loadingMore, String? message
});




}
/// @nodoc
class __$WastageStateCopyWithImpl<$Res>
    implements _$WastageStateCopyWith<$Res> {
  __$WastageStateCopyWithImpl(this._self, this._then);

  final _WastageState _self;
  final $Res Function(_WastageState) _then;

/// Create a copy of WastageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? today = null,Object? period = null,Object? customRange = freezed,Object? summary = freezed,Object? reasons = null,Object? entries = null,Object? hasMore = null,Object? loadingMore = null,Object? message = freezed,}) {
  return _then(_WastageState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WastageStatus,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as AppPeriod,customRange: freezed == customRange ? _self.customRange : customRange // ignore: cast_nullable_to_non_nullable
as DateTimeRange?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as WastageSummary?,reasons: null == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<WastageReasonTotal>,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<WastageEntry>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
