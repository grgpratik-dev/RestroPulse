import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_wastage_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_summary_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_by_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_page_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_by_reason_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_page_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_summary_usecase.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expenses_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/screens/costs_screen.dart';

import '../../../support/costs_fixtures.dart';
import '../../../support/restaurant_context_fakes.dart';

void main() {
  testWidgets('shows expenses, switches to wastage, shares the period', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 1400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final expenses = FakeExpensesRepository();
    final wastage = FakeWastageRepository();
    final restaurant = await loadedRestaurantContext();
    addTearDown(restaurant.close);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: withRestaurantContext(
          restaurant,
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => ExpensesCubit(
                  GetExpenseSummaryUsecase(expenses),
                  GetExpensesByCategoryUsecase(expenses),
                  GetExpensesPageUsecase(expenses),
                  DeleteExpenseUsecase(expenses),
                  today: testRestaurantDate,
                )..load(),
              ),
              BlocProvider(
                create: (_) => WastageCubit(
                  GetWastageSummaryUsecase(wastage),
                  GetWastageByReasonUsecase(wastage),
                  GetWastagePageUsecase(wastage),
                  DeleteWastageUsecase(wastage),
                  today: testRestaurantDate,
                )..load(),
              ),
            ],
            child: const Scaffold(body: CostsScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Rs 28,200'), findsOneWidget);
    expect(find.byKey(const ValueKey('expense-tile-veg')), findsOneWidget);
    expect(find.byKey(const ValueKey('expense-tile-rent')), findsOneWidget);
    expect(find.text('Fixed'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('costs-segment-wastage')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('wastage-tile-tomatoes')), findsOneWidget);
    expect(find.text('Rs 450'), findsWidgets);

    // Today has no wastage; the period applies to both sides.
    await tester.tap(find.byKey(const ValueKey('period-today')));
    await tester.pumpAndSettle();
    expect(find.text('No wastage in this period'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('costs-segment-expenses')));
    await tester.pumpAndSettle();
    expect(find.text('Rs 3,200'), findsWidgets);
    expect(find.byKey(const ValueKey('expense-tile-rent')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
