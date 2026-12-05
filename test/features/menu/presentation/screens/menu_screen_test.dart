import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_item_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_items_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_summary_usecase.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/screens/menu_screen.dart';

import '../../../../support/menu_fixtures.dart';
import '../../../../support/restaurant_context_fakes.dart';
import '../../../../support/toast_test_helpers.dart';

void main() {
  testWidgets('menu filters by category, changes period and deletes', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 1200)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeMenuRepository();
    final restaurant = await loadedRestaurantContext();
    addTearDown(restaurant.close);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: withRestaurantContext(
          restaurant,
          BlocProvider(
            create: (_) => MenuCubit(
              GetMenuItemsUsecase(repository),
              GetMenuSummaryUsecase(repository),
              DeleteMenuItemUsecase(repository),
              today: testRestaurantDate,
            )..load(),
            child: const Scaffold(body: MenuScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    Finder dish(String id) => find.byKey(ValueKey('menu-item-$id'));

    expect(dish('chicken-burger'), findsOneWidget);
    expect(dish('chicken-momo'), findsOneWidget);
    expect(repository.requestedStarts.last, DateTime(2026, 8));

    await tester.tap(find.byKey(const ValueKey('period-quarter')));
    await tester.pumpAndSettle();
    expect(repository.requestedStarts.last, DateTime(2026, 6));

    await tester.tap(find.byKey(const ValueKey('menu-category-Burgers')));
    await tester.pumpAndSettle();
    expect(dish('chicken-burger'), findsOneWidget);
    expect(dish('chicken-momo'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('menu-category-All')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('menu-search')), 'lemon');
    await tester.pumpAndSettle();
    expect(dish('lemonade'), findsOneWidget);
    expect(dish('chicken-burger'), findsNothing);

    await tester.enterText(find.byKey(const ValueKey('menu-search')), '');
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: dish('chicken-burger'),
        matching: find.byTooltip('Item actions'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete dish'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Chicken Burger?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete dish'));
    await tester.pumpAndSettle();

    expect(dish('chicken-burger'), findsNothing);
    expect(find.text('Dish deleted'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await letToastsExpire(tester);
  });
}
