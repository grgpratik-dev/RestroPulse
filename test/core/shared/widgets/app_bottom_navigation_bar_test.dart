import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_navigation_bar.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';

void main() {
  test('every destination uses one reusable semantic HugeIcon', () {
    expect(items, hasLength(5));
    expect(items.map((item) => item.iconAsset).toSet(), hasLength(5));

    for (final item in items) {
      expect(item.iconAsset, isNotEmpty);
    }
  });

  testWidgets('renders HugeIcon destinations and reports taps', (tester) async {
    var tappedIndex = -1;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          bottomNavigationBar: AppBottomNavigationBar(
            selectedIndex: 0,
            onDestinationSelected: (index) => tappedIndex = index,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AppIcon), findsWidgets);
    for (final item in items) {
      expect(find.text(item.label), findsOneWidget);
    }

    await tester.tap(find.text('Sales'));
    expect(tappedIndex, 1);
    expect(tester.takeException(), isNull);
  });
}
