import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/app/cubits/members_access/members_access_cubit.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/profile/presentation/screen/profile_screen.dart';

import '../../../../support/fake_access_management_repository.dart';
import '../../../../support/profile_fixtures.dart';
import '../../../../support/restaurant_context_fakes.dart';

void main() {
  setUp(
    () => sl.registerFactory<MembersAccessCubit>(
      () => MembersAccessCubit(FakeAccessManagementRepository()),
    ),
  );
  tearDown(() => sl.reset());

  Future<void> pump(
    WidgetTester tester, {
    bool canManage = true,
    VoidCallback? onLogout,
  }) async {
    tester.view
      ..physicalSize = const Size(390, 1600)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final restaurant = await loadedRestaurantContext();
    addTearDown(restaurant.close);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: withProfile(
          restaurant,
          FakeProfileRepository(),
          ProfileScreen(canManage: canManage, onLogout: onLogout ?? () {}),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the restaurant, your role, and the currency', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Sim Caf'), findsOneWidget);
    expect(find.text('Owner'), findsOneWidget);
    expect(find.text('NPR'), findsWidgets);
    expect(find.byKey(const ValueKey('profile-edit-button')), findsOneWidget);

    await tester.tap(find.text('Currency'));
    await tester.pumpAndSettle();
    expect(find.text('Restaurant currency'), findsOneWidget);
  });

  testWidgets('viewers cannot edit the restaurant', (tester) async {
    await pump(tester, canManage: false);

    expect(find.text('Viewer'), findsOneWidget);
    expect(find.byKey(const ValueKey('profile-edit-button')), findsNothing);
  });

  testWidgets('confirms logout before invoking the callback', (tester) async {
    var didLogOut = false;
    await pump(tester, onLogout: () => didLogOut = true);

    await tester.tap(find.byKey(const ValueKey('profile-logout-button')));
    await tester.pumpAndSettle();
    expect(find.text('Log out of RestroPulse?'), findsOneWidget);
    expect(didLogOut, isFalse);

    await tester.tap(find.widgetWithText(FilledButton, 'Log Out'));
    await tester.pumpAndSettle();
    expect(didLogOut, isTrue);
  });
}
