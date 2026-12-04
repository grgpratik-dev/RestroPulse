import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_navigation_bar.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/restaurant_access_screen.dart';

void main() {
  testWidgets('offers owner and viewer paths', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const RestaurantAccessScreen()),
    );

    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byType(AppBottomNavigationBar), findsNothing);
    expect(find.text('Create your restaurant'), findsOneWidget);
    expect(find.text('Owner access'), findsOneWidget);
    expect(find.text('Join a restaurant'), findsOneWidget);
    expect(find.text('Viewer access'), findsOneWidget);
    expect(
      find.text('View only — you cannot add, edit, or delete data'),
      findsOneWidget,
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'shows only the pending request state while approval is pending',
    (tester) async {
      var refreshRequested = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: RestaurantAccessScreen(
            appStatus: AppStatus.restaurantAccessPending,
            onRetry: () => refreshRequested = true,
          ),
        ),
      );

      expect(find.text('Request sent'), findsOneWidget);
      expect(find.text('Waiting for owner approval'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('create-restaurant-option')),
        findsNothing,
      );
      expect(
        find.byKey(const ValueKey('join-restaurant-option')),
        findsNothing,
      );

      await tester.tap(find.text('Check Again'));

      expect(refreshRequested, isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('offers sign out when the router provides it', (tester) async {
    var signedOut = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: RestaurantAccessScreen(onSignOut: () => signedOut = true),
      ),
    );

    await tester.tap(find.byKey(const ValueKey('restaurant-access-sign-out')));

    expect(signedOut, isTrue);
  });
}
