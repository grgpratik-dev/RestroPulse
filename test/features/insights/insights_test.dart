import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/core/theme/app_theme.dart';
import 'package:restropulse/src/features/insights/data/models/insights_response_models.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_insights_drivers_usecase.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_insights_overview_usecase.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_pulse_snapshot_usecase.dart';
import 'package:restropulse/src/features/insights/presentation/cubits/insights_cubit.dart';
import 'package:restropulse/src/features/insights/presentation/screens/insights_screen.dart';

import '../../support/insights_fixtures.dart';
import '../../support/restaurant_context_fakes.dart';

void main() {
  InsightsCubit cubitFor(FakeInsightsRepository repository) => InsightsCubit(
    GetInsightsOverviewUsecase(repository),
    GetInsightsDriversUsecase(repository),
    GetPulseSnapshotUsecase(repository),
    today: testRestaurantDate,
  );

  test('1M by default; 7D compares with the 7 days before', () async {
    final repository = FakeInsightsRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.load();
    expect(cubit.state.period, AppPeriod.month);
    expect(repository.requests.last.start, DateTime(2026, 8));
    expect(repository.requests.last.end, DateTime(2026, 8, 17));

    await cubit.selectPeriod(AppPeriod.week);
    expect(repository.requests.last.start, DateTime(2026, 8, 10));
    expect(repository.requests.last.previousStart, DateTime(2026, 8, 3));
  });

  test('driver rows map the channel and keep unknown values empty', () {
    final drivers = InsightsDriversResponseModel.fromJson({
      'leading_channel': 'takeaway',
      'leading_channel_share_percent': 61.5,
      'top_menu_item_name': null,
      'top_menu_item_revenue': null,
    }).toEntity();

    expect(drivers.leadingChannel, InsightsChannel.takeaway);
    expect(drivers.topDishName, isNull);
  });

  Future<void> pump(WidgetTester tester, FakeInsightsRepository repo) async {
    tester.view
      ..physicalSize = const Size(390, 1500)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final restaurant = await loadedRestaurantContext();
    addTearDown(restaurant.close);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: withRestaurantContext(
          restaurant,
          BlocProvider(
            create: (_) => cubitFor(repo)..load(),
            child: const Scaffold(body: InsightsScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows profit, its breakdown, health and what stood out', (
    tester,
  ) async {
    await pump(tester, FakeInsightsRepository());

    expect(find.text('Rs 20,040'), findsOneWidget);
    expect(find.text('33% of sales'), findsOneWidget);
    expect(find.text('−18,620'), findsOneWidget);
    expect(find.text('How the period looks'), findsOneWidget);
    expect(find.text('31%'), findsOneWidget);
    expect(find.byKey(const ValueKey('insight-top-dish')), findsOneWidget);
    expect(find.byKey(const ValueKey('insight-channel')), findsOneWidget);
    expect(find.text('Pulse · Steady'), findsOneWidget);
    expect(find.text('Food cost is 35% today'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('says profit is unknown when a sold dish has no cost', (
    tester,
  ) async {
    await pump(
      tester,
      FakeInsightsRepository(
        overview: const InsightsOverview(
          revenue: 740,
          revenueChangePercent: null,
          expenses: 0,
          foodCost: 0,
          foodCostPercent: null,
          costDataComplete: false,
          wastage: 0,
          netProfit: null,
          profitChangePercent: null,
          profitMarginPercent: null,
          orders: 2,
          averageOrder: 370,
        ),
      ),
    );

    expect(find.textContaining('profit is unknown'), findsOneWidget);
    expect(find.text('Costs missing'), findsOneWidget);
    expect(find.text('Food cost'), findsOneWidget);
  });

  testWidgets('a period without sales says so', (tester) async {
    await pump(
      tester,
      FakeInsightsRepository(
        overview: const InsightsOverview(
          revenue: 0,
          revenueChangePercent: null,
          expenses: 0,
          foodCost: 0,
          foodCostPercent: null,
          costDataComplete: true,
          wastage: 0,
          netProfit: 0,
          profitChangePercent: null,
          profitMarginPercent: null,
          orders: 0,
          averageOrder: 0,
        ),
        drivers: const InsightsDrivers(),
      ),
    );

    expect(find.text('No sales in this period'), findsOneWidget);
  });
}
