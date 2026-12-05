import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_orders_page_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_top_dishes_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_by_channel_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_summary_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_trend_usecase.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/sales_cubit.dart';

import '../../../../support/restaurant_context_fakes.dart';
import '../../../../support/sales_fixtures.dart';

void main() {
  SalesCubit cubitFor(FakeSalesRepository repository) => SalesCubit(
    GetSalesSummaryUsecase(repository),
    GetSalesByChannelUsecase(repository),
    GetSalesTrendUsecase(repository),
    GetOrdersPageUsecase(repository),
    GetTopDishesUsecase(repository),
    today: testRestaurantDate,
  );

  test('today loads one day and asks for no trend', () async {
    final repository = FakeSalesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.load();

    expect(cubit.state.period, AppPeriod.today);
    expect(cubit.state.showsTrend, isFalse);
    expect(repository.trendRequests, isEmpty);
    expect(cubit.state.summary?.totalOrders, 3);
    expect(cubit.state.orders, hasLength(3));
  });

  test('grouping follows the length of the range', () async {
    final cubit = cubitFor(FakeSalesRepository());
    addTearDown(cubit.close);

    expect(
      cubit.state.copyWith(period: AppPeriod.month).grouping,
      SalesTrendGrouping.daily,
    );
    expect(
      cubit.state.copyWith(period: AppPeriod.quarter).grouping,
      SalesTrendGrouping.weekly,
    );
    expect(
      cubit.state.copyWith(period: AppPeriod.year).grouping,
      SalesTrendGrouping.monthly,
    );
  });

  test('a custom range switches the period to custom and reloads', () async {
    final repository = FakeSalesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);
    await cubit.load();

    final range = DateTimeRange(
      start: DateTime(2026, 8, 1),
      end: DateTime(2026, 8, 16),
    );
    await cubit.selectCustomRange(range);

    expect(cubit.state.period, AppPeriod.custom);
    expect(cubit.state.range, range);
    expect(cubit.state.days, 16);
    expect(repository.trendRequests, [SalesTrendGrouping.daily]);

    // Choosing a preset again drops the custom range.
    await cubit.selectPeriod(AppPeriod.week);
    expect(cubit.state.customRange, isNull);
    expect(cubit.state.range.start, DateTime(2026, 8, 10));
  });

  test('a refresh with a new restaurant date rolls today over', () async {
    final cubit = cubitFor(FakeSalesRepository());
    addTearDown(cubit.close);

    await cubit.load(today: DateTime(2026, 8, 17));

    expect(cubit.state.range.start, DateTime(2026, 8, 17));
    expect(cubit.state.hasSales, isFalse);
  });

  test('top dishes load on Today only', () async {
    final repository = FakeSalesRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    await cubit.load();
    expect(cubit.state.topDishes.single.name, 'Chicken Momo');
    expect(repository.topDishRequests, 1);

    await cubit.selectPeriod(AppPeriod.week);
    expect(cubit.state.topDishes, isEmpty);
    expect(repository.topDishRequests, 1);
  });
}
