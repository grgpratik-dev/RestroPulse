// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseRequestModel _$ExpenseRequestModelFromJson(Map<String, dynamic> json) =>
    _ExpenseRequestModel(
      id: json['p_id'] as String?,
      categoryId: json['p_category_id'] as String,
      amount: json['p_amount'] as num,
      description: json['p_description'] as String,
      expenseType: json['p_expense_type'] as String,
      expenseDate: json['p_expense_date'] as String,
      notes: json['p_notes'] as String?,
    );

Map<String, dynamic> _$ExpenseRequestModelToJson(
  _ExpenseRequestModel instance,
) => <String, dynamic>{
  'p_id': instance.id,
  'p_category_id': instance.categoryId,
  'p_amount': instance.amount,
  'p_description': instance.description,
  'p_expense_type': instance.expenseType,
  'p_expense_date': instance.expenseDate,
  'p_notes': instance.notes,
};
