import 'dart:async';

import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_item_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_items_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_summary_usecase.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';

void main() {
  final today = DateTime(2026, 8, 16);

  MenuCubit cubitFor(_MenuRepository repository) => MenuCubit(
    GetMenuItemsUsecase(repository),
    GetMenuSummaryUsecase(repository),
    DeleteMenuItemUsecase(repository),
    today: today,
  );

  test('a custom range asks for that range, end day included', () async {
    final repository = _MenuRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    final custom = cubit.selectCustomRange(
      DateTimeRange(start: DateTime(2026, 7, 3), end: DateTime(2026, 7, 9)),
    );
    repository.summaries[DateTime(2026, 7, 3)]!.complete(
      right(const MenuPerformanceSummary()),
    );
    await custom;

    expect(cubit.state.period, AppPeriod.custom);
    expect(repository.summaryEnds[DateTime(2026, 7, 3)], DateTime(2026, 7, 10));
  });

  test('a late summary cannot replace the selected period', () async {
    final repository = _MenuRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    final month = cubit.load();
    final quarter = cubit.setPeriod(AppPeriod.quarter);
    repository.summaries[DateTime(2026, 6)]!.complete(
      right(
        const MenuPerformanceSummary(bestSeller: (name: 'Quarter', units: 8)),
      ),
    );
    await quarter;

    repository.summaries[DateTime(2026, 8)]!.complete(
      right(
        const MenuPerformanceSummary(bestSeller: (name: 'Month', units: 2)),
      ),
    );
    await month;

    expect(cubit.state.period, AppPeriod.quarter);
    expect(cubit.state.summary?.bestSeller?.name, 'Quarter');
  });

  test('a refresh with a new restaurant date rolls the month over', () async {
    final repository = _MenuRepository();
    final cubit = cubitFor(repository);
    addTearDown(cubit.close);

    final load = cubit.load(today: DateTime(2026, 9, 1));
    repository.summaries[DateTime(2026, 9)]!.complete(
      right(const MenuPerformanceSummary()),
    );
    await load;

    expect(cubit.state.today, DateTime(2026, 9, 1));
    expect(cubit.state.status, MenuLoadStatus.loaded);
  });
}

class _MenuRepository implements MenuRepository {
  final summaries =
      <DateTime, Completer<Either<Failure, MenuPerformanceSummary>>>{};
  final summaryEnds = <DateTime, DateTime>{};

  @override
  Future<Either<Failure, MenuPerformanceSummary>> getSummary({
    required DateTime start,
    required DateTime end,
  }) {
    summaryEnds[start] = end;
    return summaries.putIfAbsent(start, Completer.new).future;
  }

  @override
  Future<Either<Failure, List<MenuItem>>> getItems({
    required DateTime start,
    required DateTime end,
  }) async => right(const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
