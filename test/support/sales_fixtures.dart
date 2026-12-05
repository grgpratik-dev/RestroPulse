import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

/// Sample orders for widget and cubit tests (all on Aug 16, 2026).
abstract final class SalesFixtures {
  static const menuItems = [
    MenuItemSnapshot(
      id: 'momo-chicken',
      name: 'Chicken Momo',
      category: 'Momo',
      sellingPrice: 180,
      estimatedCost: 82,
    ),
    MenuItemSnapshot(
      id: 'momo-buff',
      name: 'Buff Momo',
      category: 'Momo',
      sellingPrice: 160,
      estimatedCost: 70,
    ),
    MenuItemSnapshot(
      id: 'burger-chicken',
      name: 'Chicken Burger',
      category: 'Burgers',
      sellingPrice: 350,
      estimatedCost: 155,
    ),
    MenuItemSnapshot(
      id: 'pizza-margherita',
      name: 'Margherita Pizza',
      category: 'Pizza',
      sellingPrice: 520,
      estimatedCost: 220,
    ),
    MenuItemSnapshot(
      id: 'drink-coke',
      name: 'Coke',
      category: 'Drinks',
      sellingPrice: 120,
      estimatedCost: 55,
    ),
  ];

  static final todayOrders = [
    SalesOrder(
      id: 'order-42',
      orderNumber: '#0042',
      orderedAt: DateTime(2026, 8, 16, 21, 17),
      channel: OrderChannel.dineIn,
      discount: 140,
      notes: 'Extra spicy momo.',
      items: const [
        SalesOrderItem(
          id: 'oi-42-1',
          menuItemId: 'burger-chicken',
          name: 'Chicken Burger',
          quantity: 2,
          unitPrice: 350,
          unitCost: 155,
        ),
        SalesOrderItem(
          id: 'oi-42-2',
          menuItemId: 'drink-coke',
          name: 'Coke',
          quantity: 1,
          unitPrice: 120,
          unitCost: 55,
        ),
      ],
    ),
    SalesOrder(
      id: 'order-41',
      orderNumber: '#0041',
      orderedAt: DateTime(2026, 8, 16, 21, 3),
      channel: OrderChannel.takeaway,
      discount: 30,
      items: const [
        SalesOrderItem(
          id: 'oi-41-1',
          menuItemId: 'pizza-margherita',
          name: 'Margherita Pizza',
          quantity: 2,
          unitPrice: 520,
          unitCost: 220,
        ),
        SalesOrderItem(
          id: 'oi-41-2',
          menuItemId: 'drink-coke',
          name: 'Coke',
          quantity: 2,
          unitPrice: 120,
          unitCost: 55,
        ),
      ],
    ),
    SalesOrder(
      id: 'order-40',
      orderNumber: '#0040',
      orderedAt: DateTime(2026, 8, 16, 20, 54),
      channel: OrderChannel.delivery,
      items: const [
        SalesOrderItem(
          id: 'oi-40-1',
          menuItemId: 'momo-chicken',
          name: 'Chicken Momo',
          quantity: 2,
          unitPrice: 180,
          unitCost: 82,
        ),
        SalesOrderItem(
          id: 'oi-40-2',
          menuItemId: 'momo-buff',
          name: 'Buff Momo',
          quantity: 1,
          unitPrice: 160,
          unitCost: 70,
        ),
      ],
    ),
  ];
}

/// In-memory [SalesRepository] over [SalesFixtures]. Records saved drafts.
final class FakeSalesRepository implements SalesRepository {
  /// Today's best sellers; asked for only on Today.
  List<TopDish> topDishes = const [
    TopDish(id: 'momo', name: 'Chicken Momo', unitsSold: 4, revenue: 720),
  ];
  int topDishRequests = 0;

  @override
  Future<Either<Failure, List<TopDish>>> getTopDishes({
    required DateTime start,
    required DateTime end,
  }) async {
    topDishRequests++;
    return right(topDishes);
  }

  FakeSalesRepository({List<SalesOrder>? orders, this.failure})
    : orders = orders ?? SalesFixtures.todayOrders;

  final List<SalesOrder> orders;

  /// When set, every call answers with it.
  final Failure? failure;
  final savedDrafts = <OrderDraft>[];
  final updatedOrders = <({String id, OrderDraft draft})>[];
  final deletedOrderIds = <String>[];

  Future<Either<Failure, T>> _answer<T>(T value) async =>
      failure == null ? right(value) : left(failure!);

  List<SalesOrder> _inRange(DateTime start, DateTime end) => [
    for (final order in orders)
      if (!order.orderedAt.isBefore(start) && order.orderedAt.isBefore(end))
        order,
  ];

  @override
  Future<Either<Failure, List<MenuItemSnapshot>>> getSellableItems() =>
      _answer(SalesFixtures.menuItems);

  @override
  Future<Either<Failure, SalesSummary>> getSummary({
    required DateTime start,
    required DateTime end,
    required DateTime previousStart,
  }) {
    final current = _inRange(start, end);
    final total = current.fold<num>(0, (sum, order) => sum + order.total);
    return _answer(
      SalesSummary(
        totalSales: total,
        totalOrders: current.length,
        averageOrder: current.isEmpty ? 0 : total / current.length,
        previousSales: 0,
        changePercent: null,
      ),
    );
  }

  @override
  Future<Either<Failure, List<ChannelSales>>> getSalesByChannel({
    required DateTime start,
    required DateTime end,
  }) {
    final current = _inRange(start, end);
    final total = current.fold<num>(0, (sum, order) => sum + order.total);
    return _answer([
      for (final channel in OrderChannel.values)
        if (current.any((order) => order.channel == channel))
          () {
            final sales = current
                .where((order) => order.channel == channel)
                .fold<num>(0, (sum, order) => sum + order.total);
            return ChannelSales(
              channel: channel,
              totalSales: sales,
              totalOrders: current
                  .where((order) => order.channel == channel)
                  .length,
              sharePercent: total == 0 ? 0 : sales / total * 100,
            );
          }(),
    ]);
  }

  final trendRequests = <SalesTrendGrouping>[];

  /// One point per day in the range (daily grouping is all the tests use).
  @override
  Future<Either<Failure, List<SalesTrendPoint>>> getTrend({
    required DateTime start,
    required DateTime end,
    required SalesTrendGrouping grouping,
  }) {
    trendRequests.add(grouping);
    final points = <SalesTrendPoint>[];
    for (
      var day = start;
      day.isBefore(end);
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      final next = DateTime(day.year, day.month, day.day + 1);
      final dayOrders = _inRange(day, next);
      points.add(
        SalesTrendPoint(
          periodStart: day,
          totalSales: dayOrders.fold<num>(0, (sum, order) => sum + order.total),
          totalOrders: dayOrders.length,
        ),
      );
    }
    return _answer(points);
  }

  @override
  Future<Either<Failure, List<SalesOrder>>> getOrdersPage({
    required DateTime start,
    required DateTime end,
    OrderChannel? channel,
    required int limit,
    required int offset,
  }) => _answer(
    _inRange(start, end)
        .where((order) => channel == null || order.channel == channel)
        .skip(offset)
        .take(limit)
        .toList(),
  );

  @override
  Future<Either<Failure, Unit>> saveOrder(OrderDraft draft) {
    savedDrafts.add(draft);
    return _answer(unit);
  }

  @override
  Future<Either<Failure, Unit>> saveBatch(List<OrderDraft> drafts) {
    savedDrafts.addAll(drafts);
    return _answer(unit);
  }

  @override
  Future<Either<Failure, Unit>> updateOrder(String id, OrderDraft draft) {
    updatedOrders.add((id: id, draft: draft));
    return _answer(unit);
  }

  @override
  Future<Either<Failure, Unit>> deleteOrder(String id) {
    deletedOrderIds.add(id);
    return _answer(unit);
  }
}
