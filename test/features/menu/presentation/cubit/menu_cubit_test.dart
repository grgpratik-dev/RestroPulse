import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';

void main() {
  test('a late summary cannot replace the selected period', () async {
    final repository = _MenuRepository();
    final cubit = MenuCubit(repository);
    addTearDown(cubit.close);

    final month = cubit.load();
    final quarter = cubit.setPeriod(MenuAnalysisPeriod.quarter);
    repository.summaries[MenuAnalysisPeriod.quarter]!.complete(
      right(
        const MenuPerformanceSummary(bestSeller: (name: 'Quarter', units: 8)),
      ),
    );
    await quarter;

    repository.summaries[MenuAnalysisPeriod.month]!.complete(
      right(
        const MenuPerformanceSummary(bestSeller: (name: 'Month', units: 2)),
      ),
    );
    await month;

    expect(cubit.state.period, MenuAnalysisPeriod.quarter);
    expect(cubit.state.summary?.bestSeller?.name, 'Quarter');
  });
}

class _MenuRepository implements MenuRepository {
  final summaries =
      <
        MenuAnalysisPeriod,
        Completer<Either<Failure, MenuPerformanceSummary>>
      >{};

  @override
  Future<Either<Failure, MenuPerformanceSummary>> getSummary(
    MenuAnalysisPeriod period,
  ) => summaries.putIfAbsent(period, Completer.new).future;

  @override
  Future<Either<Failure, List<MenuCategory>>> getCategories() async =>
      right(const []);

  @override
  Future<Either<Failure, List<MenuItem>>> getItems(
    MenuAnalysisPeriod period,
  ) async => right(const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
