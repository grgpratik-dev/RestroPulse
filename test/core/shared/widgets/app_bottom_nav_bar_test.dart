import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_nav_bar.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';

void main() {
  const items = [
    AppBottomNavItem(label: 'Sales', icon: AppIcons.navSales),
    AppBottomNavItem(label: 'Costs', icon: AppIcons.navCosts),
    AppBottomNavItem(label: 'Profile', icon: AppIcons.navProfile),
  ];

  testWidgets('tapping a label reports its index; selection is announced', (
    tester,
  ) async {
    var tapped = -1;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          extendBody: true,
          body: const SizedBox.expand(),
          bottomNavigationBar: AppBottomNavBar(
            items: items,
            currentIndex: 1,
            onTap: (index) => tapped = index,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Profile'));
    expect(tapped, 2);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Costs')),
      isSemantics(isButton: true, isSelected: true, label: 'Costs'),
    );
    expect(tester.takeException(), isNull);
  });
}
