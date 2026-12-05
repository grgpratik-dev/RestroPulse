// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/costs/data/models/costs_dates.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';

part 'expense_response_models.freezed.dart';
part 'expense_response_models.g.dart';

/// `expense_type` enum values in the database match [ExpenseType.name].
ExpenseType expenseTypeFromDb(String value) => ExpenseType.values.byName(value);

/// One row of `get_expense_summary`.
@freezed
abstract class ExpenseSummaryResponseModel with _$ExpenseSummaryResponseModel {
  const ExpenseSummaryResponseModel._();

  const factory ExpenseSummaryResponseModel({
    @JsonKey(name: 'total_expenses') required num totalExpenses,
    @JsonKey(name: 'total_transactions') required int totalTransactions,
    @JsonKey(name: 'previous_expenses') @Default(0) num previousExpenses,
    @JsonKey(name: 'expense_change_percent') num? expenseChangePercent,
  }) = _ExpenseSummaryResponseModel;

  factory ExpenseSummaryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseSummaryResponseModelFromJson(json);

  ExpenseSummary toEntity() => ExpenseSummary(
    total: totalExpenses,
    count: totalTransactions,
    previousTotal: previousExpenses,
    changePercent: expenseChangePercent?.toDouble(),
  );
}

/// One row of `get_expenses_by_category`.
@freezed
abstract class ExpenseCategoryTotalResponseModel
    with _$ExpenseCategoryTotalResponseModel {
  const ExpenseCategoryTotalResponseModel._();

  const factory ExpenseCategoryTotalResponseModel({
    @JsonKey(name: 'category_id') required String categoryId,
    @JsonKey(name: 'category_name') required String categoryName,
    @JsonKey(name: 'expense_type') required String expenseType,
    @JsonKey(name: 'total_amount') required num totalAmount,
    @JsonKey(name: 'transaction_count') required int transactionCount,
    @JsonKey(name: 'expense_share_percent') required num expenseSharePercent,
  }) = _ExpenseCategoryTotalResponseModel;

  factory ExpenseCategoryTotalResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ExpenseCategoryTotalResponseModelFromJson(json);

  ExpenseCategoryTotal toEntity() => ExpenseCategoryTotal(
    categoryId: categoryId,
    categoryName: categoryName,
    type: expenseTypeFromDb(expenseType),
    total: totalAmount,
    count: transactionCount,
    sharePercent: expenseSharePercent.toDouble(),
  );
}

/// One row of `get_expenses_page`.
@freezed
abstract class ExpenseResponseModel with _$ExpenseResponseModel {
  const ExpenseResponseModel._();

  const factory ExpenseResponseModel({
    required String id,
    required num amount,
    required String description,
    String? notes,
    @JsonKey(name: 'receipt_path') String? receiptPath,
    @JsonKey(name: 'expense_type') required String expenseType,
    @JsonKey(name: 'category_id') required String categoryId,
    @JsonKey(name: 'category_name') required String categoryName,
    @JsonKey(name: 'local_expense_at') required String localExpenseAt,
  }) = _ExpenseResponseModel;

  factory ExpenseResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseResponseModelFromJson(json);

  Expense toEntity() => Expense(
    id: id,
    amount: amount,
    description: description,
    categoryId: categoryId,
    categoryName: categoryName,
    type: expenseTypeFromDb(expenseType),
    expenseAt: localDateTime(localExpenseAt),
    notes: notes,
    receiptPath: receiptPath,
  );
}

/// One row of `expense_categories`.
@freezed
abstract class ExpenseCategoryResponseModel
    with _$ExpenseCategoryResponseModel {
  const ExpenseCategoryResponseModel._();

  const factory ExpenseCategoryResponseModel({
    required String id,
    required String name,
    @JsonKey(name: 'expense_type') required String expenseType,
    @JsonKey(name: 'is_system') required bool isSystem,

    /// PostgREST embedded count: `[{"count": 3}]`.
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> expenses,
  }) = _ExpenseCategoryResponseModel;

  factory ExpenseCategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseCategoryResponseModelFromJson(json);

  ExpenseCategory toEntity() => ExpenseCategory(
    id: id,
    name: name,
    type: expenseTypeFromDb(expenseType),
    isSystem: isSystem,
    expenseCount: (expenses.firstOrNull?['count'] as num?)?.toInt() ?? 0,
  );
}
