import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_categories_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_receipt_url_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/remove_expense_receipt_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/upload_expense_receipt_usecase.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_form_cubit.dart';

import '../../../support/costs_fixtures.dart';

void main() {
  ExpenseFormCubit cubitFor(FakeExpensesRepository repository) =>
      ExpenseFormCubit(
        GetExpenseCategoriesUsecase(repository),
        SaveExpenseCategoryUsecase(repository),
        SaveExpenseUsecase(repository),
        UploadExpenseReceiptUsecase(repository),
        RemoveExpenseReceiptUsecase(repository),
        GetReceiptUrlUsecase(repository),
      );

  final draft = (
    id: null,
    categoryId: 'cat-gas',
    amount: 1700,
    description: 'Gas cylinder',
    type: ExpenseType.variable,
    date: DateTime(2026, 8, 16),
    notes: null,
  );
  final receipt = (
    bytes: Uint8List.fromList([1, 2, 3]),
    contentType: 'image/jpeg',
  );

  test('a picked receipt uploads under the new expense id', () async {
    final repository = FakeExpensesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.save(draft, receipt: receipt);

    expect(repository.saved.single.description, 'Gas cylinder');
    expect(repository.uploadedReceipts, ['new-expense']);
    expect(cubit.state.submit, ExpenseFormSubmit.saved);
  });

  test('removing a receipt deletes the stored one', () async {
    final repository = FakeExpensesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.save((
      id: 'veg',
      categoryId: draft.categoryId,
      amount: draft.amount,
      description: draft.description,
      type: draft.type,
      date: draft.date,
      notes: draft.notes,
    ), removeReceiptPath: 'restaurant-1/veg.jpg');

    expect(repository.removedReceipts, ['restaurant-1/veg.jpg']);
    expect(repository.uploadedReceipts, isEmpty);
  });

  test('a failed upload still counts the expense as saved', () async {
    final repository = FakeExpensesRepository()
      ..receiptFailure = const NetworkFailure('No connection');
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.save(draft, receipt: receipt);

    expect(repository.saved, hasLength(1));
    expect(cubit.state.submit, ExpenseFormSubmit.savedWithoutReceipt);
  });
}
