// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseSummaryResponseModel _$ExpenseSummaryResponseModelFromJson(
  Map<String, dynamic> json,
) => _ExpenseSummaryResponseModel(
  totalExpenses: json['total_expenses'] as num,
  totalTransactions: (json['total_transactions'] as num).toInt(),
  previousExpenses: json['previous_expenses'] as num? ?? 0,
  expenseChangePercent: json['expense_change_percent'] as num?,
);

Map<String, dynamic> _$ExpenseSummaryResponseModelToJson(
  _ExpenseSummaryResponseModel instance,
) => <String, dynamic>{
  'total_expenses': instance.totalExpenses,
  'total_transactions': instance.totalTransactions,
  'previous_expenses': instance.previousExpenses,
  'expense_change_percent': instance.expenseChangePercent,
};

_ExpenseCategoryTotalResponseModel _$ExpenseCategoryTotalResponseModelFromJson(
  Map<String, dynamic> json,
) => _ExpenseCategoryTotalResponseModel(
  categoryId: json['category_id'] as String,
  categoryName: json['category_name'] as String,
  expenseType: json['expense_type'] as String,
  totalAmount: json['total_amount'] as num,
  transactionCount: (json['transaction_count'] as num).toInt(),
  expenseSharePercent: json['expense_share_percent'] as num,
);

Map<String, dynamic> _$ExpenseCategoryTotalResponseModelToJson(
  _ExpenseCategoryTotalResponseModel instance,
) => <String, dynamic>{
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'expense_type': instance.expenseType,
  'total_amount': instance.totalAmount,
  'transaction_count': instance.transactionCount,
  'expense_share_percent': instance.expenseSharePercent,
};

_ExpenseResponseModel _$ExpenseResponseModelFromJson(
  Map<String, dynamic> json,
) => _ExpenseResponseModel(
  id: json['id'] as String,
  amount: json['amount'] as num,
  description: json['description'] as String,
  notes: json['notes'] as String?,
  receiptPath: json['receipt_path'] as String?,
  expenseType: json['expense_type'] as String,
  categoryId: json['category_id'] as String,
  categoryName: json['category_name'] as String,
  localExpenseAt: json['local_expense_at'] as String,
);

Map<String, dynamic> _$ExpenseResponseModelToJson(
  _ExpenseResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'amount': instance.amount,
  'description': instance.description,
  'notes': instance.notes,
  'receipt_path': instance.receiptPath,
  'expense_type': instance.expenseType,
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'local_expense_at': instance.localExpenseAt,
};

_ExpenseCategoryResponseModel _$ExpenseCategoryResponseModelFromJson(
  Map<String, dynamic> json,
) => _ExpenseCategoryResponseModel(
  id: json['id'] as String,
  name: json['name'] as String,
  expenseType: json['expense_type'] as String,
  isSystem: json['is_system'] as bool,
  expenses:
      (json['expenses'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
);

Map<String, dynamic> _$ExpenseCategoryResponseModelToJson(
  _ExpenseCategoryResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'expense_type': instance.expenseType,
  'is_system': instance.isSystem,
  'expenses': instance.expenses,
};
