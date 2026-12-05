import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';
import 'package:restropulse/src/features/insights/domain/repositories/insights_repository.dart';

/// A healthy month: Rs 60,060 in sales, Rs 20,040 estimated profit.
const testInsightsOverview = InsightsOverview(
  revenue: 60060,
  revenueChangePercent: 8,
  expenses: 18900,
  foodCost: 18620,
  foodCostPercent: 31,
  costDataComplete: true,
  wastage: 2500,
  netProfit: 20040,
  profitChangePercent: 12,
  profitMarginPercent: 33.4,
  orders: 168,
  averageOrder: 358,
);

/// Pulse 69, a food-cost warning at 35% today.
const testPulseSnapshot = PulseSnapshot(
  pulseScore: 69,
  pulseHealth: PulseHealth.average,
  pulseChange: 4,
  pulseDataStatus: PulseDataStatus.complete,
  salesStatus: SalesTrendStatus.strong,
  profitabilityStatus: ProfitabilityStatus.healthy,
  todayRevenue: 18640,
  revenueChangePercent: 17.6,
  todayOrders: 52,
  averageOrder: 358,
  estimatedProfit: 5200,
  foodCostPercent: 35,
  costDataComplete: true,
  alert: PulseAlert(code: PulseAlertCode.foodCostWarning, value: 35),
);

const testInsightsDrivers = InsightsDrivers(
  leadingChannel: InsightsChannel.dineIn,
  leadingChannelSharePercent: 58,
  topDishName: 'Chicken Momo',
  topDishRevenue: 22680,
);

/// Records the dates asked for and answers with [overview] / [drivers].
final class FakeInsightsRepository implements InsightsRepository {
  FakeInsightsRepository({
    this.overview = testInsightsOverview,
    this.drivers = testInsightsDrivers,
  });

  InsightsOverview overview;
  InsightsDrivers drivers;
  final requests = <({DateTime start, DateTime end, DateTime previousStart})>[];

  @override
  Future<Either<Failure, InsightsOverview>> getOverview({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) async {
    requests.add((start: start, end: end, previousStart: previousStart));
    return right(overview);
  }

  PulseSnapshot pulse = testPulseSnapshot;

  @override
  Future<Either<Failure, PulseSnapshot>> getPulse({
    required DateTime todayStart,
    required DateTime todayEnd,
    required DateTime yesterdayStart,
    required DateTime pulseStart,
    required DateTime previousPulseStart,
    required DateTime previousPreviousPulseStart,
  }) async => right(pulse);

  @override
  Future<Either<Failure, InsightsDrivers>> getDrivers({
    required DateTime start,
    required DateTime end,
  }) async => right(drivers);
}
