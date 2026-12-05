import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';

/// All dates are restaurant-local calendar dates; `end` is exclusive.
abstract interface class ExpensesRepository {
  Future<Either<Failure, ExpenseSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  });

  Future<Either<Failure, List<ExpenseCategoryTotal>>> getByCategory({
    required DateTime start,
    required DateTime end,
  });

  /// Newest first.
  Future<Either<Failure, List<Expense>>> getPage({
    required DateTime start,
    required DateTime end,
    required int limit,
    required int offset,
  });

  /// System categories and this restaurant's own, active ones, by name.
  Future<Either<Failure, List<ExpenseCategory>>> getCategories();

  /// Returns the expense id.
  Future<Either<Failure, String>> save(ExpenseDraft draft);

  Future<Either<Failure, Unit>> uploadReceipt({
    required String expenseId,
    required Uint8List bytes,
    required String contentType,
  });

  Future<Either<Failure, Unit>> removeReceipt({
    required String expenseId,
    required String path,
  });

  /// A short-lived link to view a receipt.
  Future<Either<Failure, String>> receiptUrl(String path);

  Future<Either<Failure, Unit>> delete(String id);

  /// Creates a custom category when [id] is null. Returns its id.
  Future<Either<Failure, String>> saveCategory({
    String? id,
    required String name,
    required ExpenseType type,
  });

  Future<Either<Failure, Unit>> deleteCategory(String id);
}
