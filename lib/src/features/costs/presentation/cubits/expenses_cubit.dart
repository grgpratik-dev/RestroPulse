import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_summary_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_by_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_page_usecase.dart';

part 'expenses_cubit.freezed.dart';

enum ExpensesStatus { initial, loading, loaded, failure }

@freezed
abstract class ExpensesState with _$ExpensesState {
  const ExpensesState._();

  const factory ExpensesState({
    @Default(ExpensesStatus.initial) ExpensesStatus status,

    /// The restaurant's current date (`RestaurantContextCubit`).
    required DateTime today,
    @Default(AppPeriod.month) AppPeriod period,

    /// Set when [period] is [AppPeriod.custom].
    DateTimeRange? customRange,
    ExpenseSummary? summary,
    @Default(<ExpenseCategoryTotal>[]) List<ExpenseCategoryTotal> categories,
    @Default(<Expense>[]) List<Expense> expenses,
    @Default(false) bool hasMore,
    @Default(false) bool loadingMore,
    String? message,
  }) = _ExpensesState;

  /// Inclusive, in restaurant-local dates.
  DateTimeRange get range =>
      customRange ??
      period.rangeEndingOn(today) ??
      DateTimeRange(start: today, end: today);

  int get days => range.end.difference(range.start).inDays + 1;

  bool get hasExpenses => (summary?.count ?? 0) > 0;

  /// Totals per type for the period, from the category rows.
  num totalFor(ExpenseType type) => categories
      .where((row) => row.type == type)
      .fold<num>(0, (total, row) => total + row.total);
}

/// The Expenses side of the Costs tab (spec §51): totals and categories for
/// the whole period from the database, expenses a page at a time.
final class ExpensesCubit extends Cubit<ExpensesState> {
  ExpensesCubit(
    this._getSummary,
    this._getByCategory,
    this._getPage,
    this._delete, {
    required DateTime today,
  }) : super(ExpensesState(today: today));

  static const pageSize = 30;

  final GetExpenseSummaryUsecase _getSummary;
  final GetExpensesByCategoryUsecase _getByCategory;
  final GetExpensesPageUsecase _getPage;
  final DeleteExpenseUsecase _delete;
  int _version = 0;

  /// [today] lets a refresh follow the restaurant's midnight.
  Future<void> load({DateTime? today}) async {
    final version = ++_version;
    emit(
      state.copyWith(
        today: today ?? state.today,
        status: ExpensesStatus.loading,
        message: null,
      ),
    );
    final range = state.range;
    final end = exclusiveEndOf(range);
    final (summary, categories, page) = await (
      _getSummary((
        start: range.start,
        end: end,
        previousStart: previousPeriodStartFor(range),
      )),
      _getByCategory((start: range.start, end: end)),
      _page(offset: 0),
    ).wait;
    if (isClosed || version != _version) return;

    final failure =
        summary.getLeft().toNullable() ??
        categories.getLeft().toNullable() ??
        page.getLeft().toNullable();
    if (failure != null) {
      emit(
        state.copyWith(
          status: ExpensesStatus.failure,
          message: failure.message,
        ),
      );
      return;
    }
    final expenses = page.getRight().toNullable() ?? const <Expense>[];
    emit(
      state.copyWith(
        status: ExpensesStatus.loaded,
        summary: summary.getRight().toNullable(),
        categories: categories.getRight().toNullable() ?? const [],
        expenses: expenses,
        hasMore: expenses.length == pageSize,
      ),
    );
  }

  Future<void> selectPeriod(AppPeriod period) async {
    if (period == AppPeriod.custom || period == state.period) return;
    emit(state.copyWith(period: period, customRange: null));
    await load();
  }

  Future<void> selectCustomRange(DateTimeRange range) async {
    emit(state.copyWith(period: AppPeriod.custom, customRange: range));
    await load();
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore) return;
    if (state.status != ExpensesStatus.loaded) return;
    final version = _version;
    emit(state.copyWith(loadingMore: true));
    final result = await _page(offset: state.expenses.length);
    if (isClosed || version != _version) return;
    emit(
      result.fold(
        (failure) =>
            state.copyWith(loadingMore: false, message: failure.message),
        (page) => state.copyWith(
          loadingMore: false,
          expenses: [...state.expenses, ...page],
          hasMore: page.length == pageSize,
        ),
      ),
    );
  }

  /// Deletes and reloads. Returns the failure, or null when it worked.
  Future<Failure?> delete(String id) async {
    final result = await _delete(id);
    if (isClosed) return null;
    return result.fold((failure) => failure, (_) {
      load();
      return null;
    });
  }

  Future<Either<Failure, List<Expense>>> _page({required int offset}) =>
      _getPage((
        start: state.range.start,
        end: exclusiveEndOf(state.range),
        limit: pageSize,
        offset: offset,
      ));
}
