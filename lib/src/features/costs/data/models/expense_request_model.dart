// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/costs/data/models/costs_dates.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';

part 'expense_request_model.freezed.dart';
part 'expense_request_model.g.dart';

/// Parameters of `save_expense`.
@freezed
abstract class ExpenseRequestModel with _$ExpenseRequestModel {
  const factory ExpenseRequestModel({
    @JsonKey(name: 'p_id') String? id,
    @JsonKey(name: 'p_category_id') required String categoryId,
    @JsonKey(name: 'p_amount') required num amount,
    @JsonKey(name: 'p_description') required String description,
    @JsonKey(name: 'p_expense_type') required String expenseType,
    @JsonKey(name: 'p_expense_date') required String expenseDate,
    @JsonKey(name: 'p_notes') String? notes,
  }) = _ExpenseRequestModel;

  factory ExpenseRequestModel.fromDraft(ExpenseDraft draft) =>
      ExpenseRequestModel(
        id: draft.id,
        categoryId: draft.categoryId,
        amount: draft.amount,
        description: draft.description.trim(),
        expenseType: draft.type.name,
        expenseDate: dbDate(draft.date),
        notes: draft.notes,
      );

  factory ExpenseRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseRequestModelFromJson(json);
}
