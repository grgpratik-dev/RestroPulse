import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_badge.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_icon.dart';

void main() {
  test('every system expense category has its own icon', () {
    // The 14 names seeded by 20261204000000_expense_type_per_expense_...
    const systemCategories = [
      'Ingredients / Stock',
      'Salaries / Wages',
      'Rent',
      'Electricity',
      'Water',
      'Gas',
      'Packaging',
      'Delivery Fees',
      'Marketing',
      'Repairs & Maintenance',
      'Equipment',
      'Cleaning Supplies',
      'Internet / Phone',
      'Miscellaneous',
    ];
    for (final name in systemCategories) {
      expect(
        expenseCategoryIcon(name),
        isNot(AppIcons.expenseOther),
        reason: name,
      );
    }
    expect(expenseCategoryIcon('Laundry'), AppIcons.expenseOther);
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
              ExpenseCategoryBadge(categoryName: 'Gas'),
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
