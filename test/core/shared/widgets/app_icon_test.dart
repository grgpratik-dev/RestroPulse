import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/features/expenses/domain/models/expense.dart';
import 'package:restropulse/src/features/expenses/presentation/widgets/expense_category_icon.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_icon.dart';

void main() {
  test('every default expense category has a specific HugeIcon', () {
    final icons = ExpenseCategories.defaults
        .map(expenseCategoryIconAsset)
        .toList();

    expect(icons, hasLength(ExpenseCategories.defaults.length));
    expect(icons.toSet(), hasLength(ExpenseCategories.defaults.length));
    expect(icons.every((icon) => icon.isNotEmpty), isTrue);
  });

  test('every order channel has a specific HugeIcon', () {
    final icons = OrderChannel.values.map(orderChannelIconAsset).toList();

    expect(icons.toSet(), hasLength(OrderChannel.values.length));
    expect(icons.every((icon) => icon.isNotEmpty), isTrue);
  });

  testWidgets('category and order icons render as HugeIcons', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              ExpenseCategoryIcon(category: 'Ingredients'),
              OrderChannelIcon(channel: OrderChannel.delivery),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(AppIcon), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('keeps artwork compact inside a tightly constrained icon slot', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox.square(
          dimension: 48,
          child: Center(child: AppIcon(AppIcons.email_outlined, size: 24)),
        ),
      ),
    );

    expect(tester.getSize(find.byType(AppIcon)), const Size.square(24));
  });
}
