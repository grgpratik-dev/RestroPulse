import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/features/sales/domain/usecases/delete_order_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_orders_page_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_top_dishes_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_by_channel_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_summary_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_trend_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sellable_items_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/save_order_batch_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/save_order_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/update_order_usecase.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_details_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_entry_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/sales_cubit.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_details_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_entry_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/sales_screen.dart';

import '../../../../support/restaurant_context_fakes.dart';
import '../../../../support/sales_fixtures.dart';
import '../../../../support/toast_test_helpers.dart';

void main() {
  Future<void> pumpAtMobileSize(WidgetTester tester, Widget child) async {
    tester.view
      ..physicalSize = const Size(390, 1400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final restaurant = await loadedRestaurantContext();
    addTearDown(restaurant.close);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: withRestaurantContext(restaurant, child),
      ),
    );
    await tester.pumpAndSettle();
  }

  Widget salesScreen(FakeSalesRepository repository, {bool canManage = true}) =>
      BlocProvider(
        create: (_) => SalesCubit(
          GetSalesSummaryUsecase(repository),
          GetSalesByChannelUsecase(repository),
          GetSalesTrendUsecase(repository),
          GetOrdersPageUsecase(repository),
          GetTopDishesUsecase(repository),
          today: testRestaurantDate,
        )..load(),
        // The shell's Scaffold provides Material in the app.
        child: Scaffold(body: SalesScreen(canManage: canManage)),
      );

  Widget orderEntry(FakeSalesRepository repository, {bool batch = false}) =>
      BlocProvider(
        create: (_) => OrderEntryCubit(
          GetSellableItemsUsecase(repository),
          SaveOrderUsecase(repository),
          SaveOrderBatchUsecase(repository),
          UpdateOrderUsecase(repository),
        )..loadItems(),
        child: OrderEntryScreen(isBatchMode: batch),
      );

  testWidgets('opens on today, on the restaurant clock, in its currency', (
    tester,
  ) async {
    await pumpAtMobileSize(tester, salesScreen(FakeSalesRepository()));

    expect(find.text('Today · Sun 16 Aug'), findsOneWidget);
    // 680 + 1,250 + 520 across the three fixture orders.
    expect(find.text('Rs 2,450'), findsOneWidget);
    expect(find.text('3 orders · Rs 817 average'), findsOneWidget);
    expect(find.text('No sales yesterday to compare'), findsOneWidget);
    expect(find.text('How people ordered'), findsOneWidget);
    expect(find.text('Today’s orders'), findsOneWidget);
    for (final id in ['order-42', 'order-41', 'order-40']) {
      expect(find.byKey(ValueKey('order-tile-$id')), findsOneWidget);
    }
    // A single day has no trend chart.
    expect(find.textContaining('Sales trend'), findsNothing);
    expect(find.text('Record'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('viewers do not get the Record action', (tester) async {
    await pumpAtMobileSize(
      tester,
      salesScreen(FakeSalesRepository(), canManage: false),
    );

    expect(find.text('Record'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('7D shows the range and a daily trend with the best day', (
    tester,
  ) async {
    final repository = FakeSalesRepository();
    await pumpAtMobileSize(tester, salesScreen(repository));

    await tester.tap(find.byKey(const ValueKey('period-week')));
    await tester.pumpAndSettle();

    expect(find.text('10 Aug – 16 Aug 2026'), findsOneWidget);
    expect(repository.trendRequests, [SalesTrendGrouping.daily]);
    expect(find.text('Sun 16 Aug · Rs 2,450'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the channel filter narrows the orders, not the totals', (
    tester,
  ) async {
    await pumpAtMobileSize(tester, salesScreen(FakeSalesRepository()));

    final delivery = find.byKey(const ValueKey('channel-filter-Delivery'));
    await tester.ensureVisible(delivery);
    await tester.pumpAndSettle();
    await tester.tap(delivery);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('order-tile-order-40')), findsOneWidget);
    expect(find.byKey(const ValueKey('order-tile-order-42')), findsNothing);
    expect(find.text('Rs 2,450'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the empty state when nothing sold today', (tester) async {
    await pumpAtMobileSize(
      tester,
      salesScreen(FakeSalesRepository(orders: const [])),
    );

    expect(find.text('No sales yet today'), findsOneWidget);
    expect(find.text('Record a sale'), findsOneWidget);
    expect(find.text('How people ordered'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows a retry when sales cannot load', (tester) async {
    await pumpAtMobileSize(
      tester,
      salesScreen(
        FakeSalesRepository(failure: const NetworkFailure('offline')),
      ),
    );

    expect(find.text('Could not load sales'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('asks before discarding an order that is not saved', (
    tester,
  ) async {
    final repository = FakeSalesRepository();
    await pumpAtMobileSize(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => orderEntry(repository)),
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('menu-tile-momo-chicken')));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('discard-order-dialog')), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('discard-order-dialog')), findsNothing);
    expect(find.text('open'), findsNothing);
    expect(repository.savedDrafts, isEmpty);
  });

  testWidgets('does not save an order without dishes', (tester) async {
    final repository = FakeSalesRepository();
    await pumpAtMobileSize(tester, orderEntry(repository));

    final save = tester.widget<FilledButton>(
      find.byKey(const ValueKey('save-order-button')),
    );
    expect(save.onPressed, isNull);
    expect(repository.savedDrafts, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a single order shows its total on the button and saves', (
    tester,
  ) async {
    final repository = FakeSalesRepository();
    await pumpAtMobileSize(tester, orderEntry(repository));

    await tester.tap(find.byKey(const ValueKey('channel-takeaway')));
    await tester.tap(find.byKey(const ValueKey('menu-tile-momo-chicken')));
    await tester.tap(find.byKey(const ValueKey('menu-tile-momo-chicken')));
    await tester.pump();

    expect(find.text('Your order'), findsOneWidget);
    expect(find.text('2 items · Rs 360'), findsOneWidget);
    expect(find.text('Save order · Rs 360'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('save-order-button')));
    await tester.pump();

    expect(repository.savedDrafts, hasLength(1));
    expect(repository.savedDrafts.single.channel, OrderChannel.takeaway);
    expect(repository.savedDrafts.single.quantities, {'momo-chicken': 2});

    await letToastsExpire(tester);
  });

  testWidgets('batch entry keeps orders until Finish saves them together', (
    tester,
  ) async {
    final repository = FakeSalesRepository();
    await pumpAtMobileSize(tester, orderEntry(repository, batch: true));

    expect(find.text('Sun 16 Aug · 0 orders · Rs 0'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('menu-tile-momo-chicken')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('save-order-button')));
    await tester.pump();

    expect(find.text('Sun 16 Aug · 1 order · Rs 180'), findsOneWidget);
    expect(find.text('In this batch'), findsOneWidget);
    expect(repository.savedDrafts, isEmpty);

    await tester.tap(find.byKey(const ValueKey('finish-batch-button')));
    await tester.pump();
    expect(repository.savedDrafts, hasLength(1));

    await letToastsExpire(tester);
  });

  testWidgets('order details show items, money and the margin', (tester) async {
    // #0042: 2 × Chicken Burger + 1 Coke = 820, Rs 140 off = 680;
    // food cost 2 × 155 + 55 = 365, margin (680 − 365) / 680 = 46%.
    await pumpAtMobileSize(
      tester,
      BlocProvider(
        create: (_) =>
            OrderDetailsCubit(DeleteOrderUsecase(FakeSalesRepository())),
        child: OrderDetailsScreen(order: SalesFixtures.todayOrders.first),
      ),
    );

    expect(find.text('Order #0042'), findsOneWidget);
    expect(find.text('Rs 680'), findsNWidgets(2));
    expect(find.text('Chicken Burger'), findsOneWidget);
    expect(find.text('Rs 350 each'), findsOneWidget);
    expect(find.text('−Rs 140'), findsOneWidget);
    expect(find.text('Rs 365'), findsOneWidget);
    expect(find.text('46%'), findsOneWidget);
    expect(find.text('Extra spicy momo.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('editing keeps sold prices and saves only real changes', (
    tester,
  ) async {
    // Sold when the burger cost 300; the menu now says 350.
    final order = SalesOrder(
      id: 'order-99',
      orderNumber: '#0099',
      orderedAt: DateTime(2026, 8, 16, 12),
      channel: OrderChannel.dineIn,
      items: const [
        SalesOrderItem(
          id: 'oi-99-1',
          menuItemId: 'burger-chicken',
          name: 'Chicken Burger',
          quantity: 2,
          unitPrice: 300,
          unitCost: 150,
        ),
      ],
    );
    final repository = FakeSalesRepository();
    await pumpAtMobileSize(
      tester,
      BlocProvider(
        create: (_) => OrderEntryCubit(
          GetSellableItemsUsecase(repository),
          SaveOrderUsecase(repository),
          SaveOrderBatchUsecase(repository),
          UpdateOrderUsecase(repository),
        )..loadItems(editing: order),
        child: OrderEntryScreen(editing: order),
      ),
    );

    expect(find.text('Edit order #0099'), findsOneWidget);
    // Nothing changed yet, so nothing to save.
    expect(
      tester
          .widget<FilledButton>(find.byKey(const ValueKey('save-order-button')))
          .onPressed,
      isNull,
    );

    await tester.tap(find.byKey(const ValueKey('menu-tile-drink-coke')));
    await tester.pump();
    // 2 × 300 (as sold) + 1 × 120.
    expect(find.text('Save changes · Rs 720'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('save-order-button')));
    await tester.pump();

    expect(repository.updatedOrders.single.id, 'order-99');
    expect(repository.updatedOrders.single.draft.quantities, {
      'burger-chicken': 2,
      'drink-coke': 1,
    });
    expect(repository.savedDrafts, isEmpty);

    await letToastsExpire(tester);
  });

  group('order details', () {
    Future<void> pumpDetails(
      WidgetTester tester,
      FakeSalesRepository repository, {
      required bool canManage,
    }) async {
      tester.view
        ..physicalSize = const Size(390, 1400)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final restaurant = await loadedRestaurantContext();
      addTearDown(restaurant.close);
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, _) => TextButton(
              onPressed: () => context.push('/details'),
              child: const Text('open'),
            ),
          ),
          GoRoute(
            path: '/details',
            builder: (_, _) => BlocProvider(
              create: (_) => OrderDetailsCubit(DeleteOrderUsecase(repository)),
              child: OrderDetailsScreen(
                order: SalesFixtures.todayOrders.first,
                canManage: canManage,
              ),
            ),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(
          theme: AppTheme.light,
          routerConfig: router,
          builder: (_, child) => withRestaurantContext(restaurant, child!),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    testWidgets('viewers cannot edit or delete', (tester) async {
      await pumpDetails(tester, FakeSalesRepository(), canManage: false);

      expect(find.byKey(const ValueKey('edit-order-button')), findsNothing);
      expect(find.byKey(const ValueKey('delete-order-button')), findsNothing);
    });

    testWidgets('owners delete after confirming, then go back', (tester) async {
      final repository = FakeSalesRepository();
      await pumpDetails(tester, repository, canManage: true);

      expect(find.byKey(const ValueKey('edit-order-button')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('delete-order-button')));
      await tester.pumpAndSettle();
      expect(find.text('Delete order #0042?'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('delete-order-dialog')),
          matching: find.text('Delete order'),
        ),
      );
      await tester.pumpAndSettle();

      expect(repository.deletedOrderIds, ['order-42']);
      expect(find.text('open'), findsOneWidget);

      await letToastsExpire(tester);
    });
  });

  test('a saved order lists its dishes at the price they were sold at', () {
    final order = SalesOrder(
      id: 'order-1',
      orderNumber: '#0001',
      orderedAt: DateTime(2026, 8, 16),
      channel: OrderChannel.dineIn,
      items: const [
        SalesOrderItem(
          id: 'a',
          menuItemId: 'burger-chicken',
          name: 'Chicken Burger',
          quantity: 1,
          unitPrice: 300,
          unitCost: 150,
        ),
        SalesOrderItem(
          id: 'b',
          menuItemId: 'retired-dish',
          name: 'Old Special',
          quantity: 1,
          unitPrice: 90,
          unitCost: 40,
        ),
      ],
    );

    final items = OrderEntryCubit.withSoldPrices(
      SalesFixtures.menuItems,
      order,
    );

    final burger = items.firstWhere((item) => item.id == 'burger-chicken');
    expect(burger.sellingPrice, 300);
    expect(burger.category, 'Burgers');
    final retired = items.firstWhere((item) => item.id == 'retired-dish');
    expect((retired.name, retired.sellingPrice), ('Old Special', 90));
    expect(retired.category, 'On this order');
    // Dishes not on the order keep the menu price.
    expect(
      items.firstWhere((item) => item.id == 'drink-coke').sellingPrice,
      120,
    );
  });
}
