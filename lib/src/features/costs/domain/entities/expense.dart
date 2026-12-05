/// Whether a cost stays the same each month (rent, salaries) or moves with
/// how busy the restaurant is (ingredients, gas).
enum ExpenseType {
  fixed('Fixed'),
  variable('Variable');

  const ExpenseType(this.label);

  final String label;
}

/// A category expenses are filed under. System categories are shared by
/// every restaurant and cannot be changed; the rest belong to this one.
final class ExpenseCategory {
  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.type,
    required this.isSystem,
    this.expenseCount = 0,
  });

  final String id;
  final String name;

  /// Expenses filed under it, ever. A category in use cannot be deleted.
  final int expenseCount;

  /// The type new expenses in this category start with.
  final ExpenseType type;
  final bool isSystem;
}

/// One recorded expense. [expenseAt] is on the restaurant's clock.
final class Expense {
  const Expense({
    required this.id,
    required this.amount,
    required this.description,
    required this.categoryId,
    required this.categoryName,
    required this.type,
    required this.expenseAt,
    this.notes,
    this.receiptPath,
  });

  final String id;
  final num amount;
  final String description;
  final String categoryId;
  final String categoryName;
  final ExpenseType type;
  final DateTime expenseAt;
  final String? notes;
  final String? receiptPath;
}

/// What the owner fills in to add or change an expense. [date] is a
/// restaurant-local day; the database picks the time.
typedef ExpenseDraft = ({
  String? id,
  String categoryId,
  num amount,
  String description,
  ExpenseType type,
  DateTime date,
  String? notes,
});

/// Expense totals for a period (`get_expense_summary`).
final class ExpenseSummary {
  const ExpenseSummary({
    required this.total,
    required this.count,
    required this.previousTotal,
    required this.changePercent,
  });

  final num total;
  final int count;
  final num previousTotal;

  /// Null when the previous period had no expenses.
  final double? changePercent;
}

/// One category's share of a period (`get_expenses_by_category`). An
/// expense whose type differs from its category's shows as its own row.
final class ExpenseCategoryTotal {
  const ExpenseCategoryTotal({
    required this.categoryId,
    required this.categoryName,
    required this.type,
    required this.total,
    required this.count,
    required this.sharePercent,
  });

  final String categoryId;
  final String categoryName;
  final ExpenseType type;
  final num total;
  final int count;
  final double sharePercent;
}
