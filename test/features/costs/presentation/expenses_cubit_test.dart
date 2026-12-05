import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_summary_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_by_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_page_usecase.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expenses_cubit.dart';

import '../../../support/costs_fixtures.dart';

void main() {
  final today = DateTime(2026, 8, 16);

  ExpensesCubit cubitFor(FakeExpensesRepository repository) => ExpensesCubit(
    GetExpenseSummaryUsecase(repository),
    GetExpensesByCategoryUsecase(repository),
    GetExpensesPageUsecase(repository),
    DeleteExpenseUsecase(repository),
    today: today,
  );

  test(
    '1M by default, asking for the month with the end day included',
    () async {
      final repository = FakeExpensesRepository();
      final cubit = cubitFor(repository);
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.period, AppPeriod.month);
      expect(repository.summaryRequests.last, (
        start: DateTime(2026, 8),
        end: DateTime(2026, 8, 17),
      ));
      expect(cubit.state.expenses, hasLength(2));
      expect(cubit.state.totalFor(ExpenseType.fixed), 25000);
      expect(cubit.state.totalFor(ExpenseType.variable), 3200);
    },
  );

  test('a custom range narrows totals and the list', () async {
    final repository = FakeExpensesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.selectCustomRange(
      DateTimeRange(start: DateTime(2026, 8, 10), end: today),
    );

    expect(cubit.state.period, AppPeriod.custom);
    expect(cubit.state.summary?.total, 3200);
    expect(cubit.state.expenses.single.id, 'veg');
  });

  test('delete removes the expense and reloads', () async {
    final repository = FakeExpensesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);
    await cubit.load();

    final failure = await cubit.delete('rent');
    await Future<void>.delayed(Duration.zero);

    expect(failure, isNull);
    expect(repository.deleted, ['rent']);
    expect(cubit.state.expenses.map((expense) => expense.id), ['veg']);
  });
}
