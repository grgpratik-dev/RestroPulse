import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';

/// In-memory [ExpensesRepository]; totals are worked out from [expenses]
/// for whatever range is asked.
final class FakeExpensesRepository implements ExpensesRepository {
  final expenses = <Expense>[
    Expense(
      id: 'veg',
      amount: 3200,
      description: 'Vegetables, Kalimati',
      categoryId: 'cat-stock',
      categoryName: 'Ingredients / Stock',
      type: ExpenseType.variable,
      expenseAt: DateTime(2026, 8, 16, 9, 30),
    ),
    Expense(
      id: 'rent',
      amount: 25000,
      description: 'August rent',
      categoryId: 'cat-rent',
      categoryName: 'Rent',
      type: ExpenseType.fixed,
      expenseAt: DateTime(2026, 8, 1, 12),
    ),
  ];
  final summaryRequests = <({DateTime start, DateTime end})>[];
  final deleted = <String>[];

  List<Expense> _in(DateTime start, DateTime end) => [
    for (final expense in expenses)
      if (!expense.expenseAt.isBefore(start) && expense.expenseAt.isBefore(end))
        expense,
  ];

  @override
  Future<Either<Failure, ExpenseSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) async {
    summaryRequests.add((start: start, end: end));
    final rows = _in(start, end);
    return right(
      ExpenseSummary(
        total: rows.fold<num>(0, (sum, row) => sum + row.amount),
        count: rows.length,
        previousTotal: 0,
        changePercent: null,
      ),
    );
  }

  @override
  Future<Either<Failure, List<ExpenseCategoryTotal>>> getByCategory({
    required DateTime start,
    required DateTime end,
  }) async {
    final rows = _in(start, end);
    final total = rows.fold<num>(0, (sum, row) => sum + row.amount);
    return right([
      for (final row in rows)
        ExpenseCategoryTotal(
          categoryId: row.categoryId,
          categoryName: row.categoryName,
          type: row.type,
          total: row.amount,
          count: 1,
          sharePercent: row.amount / total * 100,
        ),
    ]);
  }

  @override
  Future<Either<Failure, List<Expense>>> getPage({
    required DateTime start,
    required DateTime end,
    required int limit,
    required int offset,
  }) async => right(_in(start, end).skip(offset).take(limit).toList());

  @override
  Future<Either<Failure, Unit>> delete(String id) async {
    deleted.add(id);
    expenses.removeWhere((expense) => expense.id == id);
    return right(unit);
  }

  @override
  Future<Either<Failure, List<ExpenseCategory>>> getCategories() async =>
      right(const []);

  final saved = <ExpenseDraft>[];
  final uploadedReceipts = <String>[];
  final removedReceipts = <String>[];

  /// Set to make receipt uploads fail.
  Failure? receiptFailure;

  @override
  Future<Either<Failure, String>> save(ExpenseDraft draft) async {
    saved.add(draft);
    return right(draft.id ?? 'new-expense');
  }

  @override
  Future<Either<Failure, Unit>> uploadReceipt({
    required String expenseId,
    required Uint8List bytes,
    required String contentType,
  }) async {
    final failure = receiptFailure;
    if (failure != null) return left(failure);
    uploadedReceipts.add(expenseId);
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> removeReceipt({
    required String expenseId,
    required String path,
  }) async {
    removedReceipts.add(path);
    return right(unit);
  }

  @override
  Future<Either<Failure, String>> receiptUrl(String path) async =>
      right('https://example.test/$path');

  @override
  Future<Either<Failure, String>> saveCategory({
    String? id,
    required String name,
    required ExpenseType type,
  }) async => right(id ?? 'new');

  @override
  Future<Either<Failure, Unit>> deleteCategory(String id) async => right(unit);
}

/// In-memory [WastageRepository] with one entry on the test date.
final class FakeWastageRepository implements WastageRepository {
  final entries = <WastageEntry>[
    WastageEntry(
      id: 'tomatoes',
      itemName: 'Tomatoes',
      loss: 450,
      reason: WastageReason.expired,
      date: DateTime(2026, 8, 15),
      quantity: 3,
      unit: WastageUnit.kg,
    ),
  ];

  List<WastageEntry> _in(DateTime start, DateTime end) => [
    for (final entry in entries)
      if (!entry.date.isBefore(start) && entry.date.isBefore(end)) entry,
  ];

  @override
  Future<Either<Failure, WastageSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) async {
    final rows = _in(start, end);
    return right(
      WastageSummary(
        loss: rows.fold<num>(0, (sum, row) => sum + row.loss),
        count: rows.length,
        previousLoss: 0,
        changePercent: null,
      ),
    );
  }

  @override
  Future<Either<Failure, List<WastageReasonTotal>>> getByReason({
    required DateTime start,
    required DateTime end,
  }) async => right([
    for (final row in _in(start, end))
      WastageReasonTotal(
        reason: row.reason,
        loss: row.loss,
        count: 1,
        sharePercent: 100,
      ),
  ]);

  @override
  Future<Either<Failure, List<WastageEntry>>> getPage({
    required DateTime start,
    required DateTime end,
    required int limit,
    required int offset,
  }) async => right(_in(start, end).skip(offset).take(limit).toList());

  @override
  Future<Either<Failure, Unit>> save(WastageDraft draft) async => right(unit);

  @override
  Future<Either<Failure, Unit>> delete(String id) async => right(unit);
}
