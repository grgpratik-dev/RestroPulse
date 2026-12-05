import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_categories_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_categories_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/screens/menu_categories_screen.dart';

import '../../../../support/menu_fixtures.dart';
import '../../../../support/toast_test_helpers.dart';

void main() {
  testWidgets('shows real item counts, adds and deletes a category', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 1000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeMenuRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider(
          create: (_) => MenuCategoriesCubit(
            GetMenuCategoriesUsecase(repository),
            SaveMenuCategoryUsecase(repository),
            DeleteMenuCategoryUsecase(repository),
          )..load(),
          child: const MenuCategoriesScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('3 categories · 3 dishes'), findsOneWidget);
    expect(find.text('Momo'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('menu-category-add-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('menu-category-name-field')),
      'Desserts',
    );
    await tester.tap(find.byKey(const ValueKey('menu-category-submit-button')));
    await tester.pumpAndSettle();

    expect(find.text('4 categories · 3 dishes'), findsOneWidget);
    expect(find.text('Desserts'), findsOneWidget);

    final actions = find.byTooltip('Desserts category actions');
    await tester.ensureVisible(actions);
    await tester.tap(actions);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Desserts?'), findsOneWidget);
    await tester.tap(
      find.byKey(const ValueKey('confirm-delete-category-button')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Desserts'), findsNothing);
    expect(find.text('3 categories · 3 dishes'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await letToastsExpire(tester);
  });
}
