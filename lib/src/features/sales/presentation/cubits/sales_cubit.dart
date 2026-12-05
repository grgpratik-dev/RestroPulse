import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_orders_page_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_top_dishes_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_by_channel_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_summary_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_trend_usecase.dart';

part 'sales_cubit.freezed.dart';

enum SalesStatus { initial, loading, loaded, failure }

@freezed
abstract class SalesState with _$SalesState {
  const SalesState._();

  const factory SalesState({
    @Default(SalesStatus.initial) SalesStatus status,

    /// The restaurant's current date (`RestaurantContextCubit`).
    required DateTime today,
    @Default(AppPeriod.today) AppPeriod period,

    /// Set when [period] is [AppPeriod.custom].
    DateTimeRange? customRange,
    OrderChannel? channel,
    SalesSummary? summary,
    @Default(<ChannelSales>[]) List<ChannelSales> channels,
    @Default(<SalesTrendPoint>[]) List<SalesTrendPoint> trend,
    @Default(<SalesOrder>[]) List<SalesOrder> orders,

    /// Today's best sellers; empty for any other period.
    @Default(<TopDish>[]) List<TopDish> topDishes,
    @Default(false) bool ordersLoading,
    @Default(false) bool hasMoreOrders,
    @Default(false) bool loadingMore,
    String? message,
  }) = _SalesState;

  /// Inclusive, in restaurant-local dates.
  DateTimeRange get range =>
      customRange ??
      period.rangeEndingOn(today) ??
      DateTimeRange(start: today, end: today);

  int get days => range.end.difference(range.start).inDays + 1;

  /// A single day has nothing to chart.
  bool get showsTrend => days > 1;

  SalesTrendGrouping get grouping {
    if (days <= 31) return SalesTrendGrouping.daily;
    if (days <= 120) return SalesTrendGrouping.weekly;
    return SalesTrendGrouping.monthly;
  }

  bool get hasSales => (summary?.totalOrders ?? 0) > 0;

  /// Orders in the range for the selected channel, from the database's
  /// channel totals (the list itself is paged).
  int get filteredOrderCount => channel == null
      ? summary?.totalOrders ?? 0
      : channels
                .where((entry) => entry.channel == channel)
                .firstOrNull
                ?.totalOrders ??
            0;
}

/// The Sales tab (spec §51): one screen for any period. Totals, channels and
/// trend come from the database for the whole range; orders load a page at a
/// time, filtered on the server. Replaces the old Today and History cubits.
final class SalesCubit extends Cubit<SalesState> {
  SalesCubit(
    this._getSummary,
    this._getByChannel,
    this._getTrend,
    this._getOrdersPage,
    this._getTopDishes, {
    required DateTime today,
  }) : super(SalesState(today: today));

  static const pageSize = 30;

  final GetSalesSummaryUsecase _getSummary;
  final GetSalesByChannelUsecase _getByChannel;
  final GetSalesTrendUsecase _getTrend;
  final GetOrdersPageUsecase _getOrdersPage;
  final GetTopDishesUsecase _getTopDishes;

  static const topDishCount = 5;
  int _version = 0;
  int _ordersVersion = 0;

  /// [today] lets a refresh follow the restaurant's midnight.
  Future<void> load({DateTime? today}) async {
    final version = ++_version;
    final ordersVersion = ++_ordersVersion;
    emit(
      state.copyWith(
        today: today ?? state.today,
        status: SalesStatus.loading,
        orders: const [],
        hasMoreOrders: false,
        message: null,
      ),
    );
    final range = state.range;
    final start = range.start;
    final end = exclusiveEndOf(range);

    final isToday = state.period == AppPeriod.today;
    final (summary, channels, trend, orders, dishes) = await (
      _getSummary((
        start: start,
        end: end,
        previousStart: previousPeriodStartFor(range),
      )),
      _getByChannel((start: start, end: end)),
      state.showsTrend
          ? _getTrend((start: start, end: end, grouping: state.grouping))
          : Future.value(
              right<Failure, List<SalesTrendPoint>>(const <SalesTrendPoint>[]),
            ),
      _ordersPage(offset: 0),
      isToday
          ? _getTopDishes((start: start, end: end, limit: topDishCount))
          : Future.value(right<Failure, List<TopDish>>(const <TopDish>[])),
    ).wait;
    if (isClosed || version != _version) return;

    final failure =
        summary.getLeft().toNullable() ??
        channels.getLeft().toNullable() ??
        trend.getLeft().toNullable() ??
        orders.getLeft().toNullable() ??
        dishes.getLeft().toNullable();
    if (failure != null) {
      emit(
        state.copyWith(status: SalesStatus.failure, message: failure.message),
      );
      return;
    }
    final page = orders.getRight().toNullable() ?? const <SalesOrder>[];
    emit(
      state.copyWith(
        status: SalesStatus.loaded,
        summary: summary.getRight().toNullable(),
        channels: channels.getRight().toNullable() ?? const [],
        trend: trend.getRight().toNullable() ?? const [],
        topDishes: dishes.getRight().toNullable() ?? const [],
        orders: ordersVersion == _ordersVersion ? page : state.orders,
        hasMoreOrders: page.length == pageSize,
      ),
    );
  }

  Future<void> selectPeriod(AppPeriod period) async {
    if (period == AppPeriod.custom) return;
    if (period == state.period) return;
    emit(state.copyWith(period: period, customRange: null));
    await load();
  }

  Future<void> selectCustomRange(DateTimeRange range) async {
    emit(state.copyWith(period: AppPeriod.custom, customRange: range));
    await load();
  }

  /// Only the order list depends on the channel; totals stay for the range.
  Future<void> selectChannel(OrderChannel? channel) async {
    if (channel == state.channel) return;
    final version = ++_ordersVersion;
    emit(
      state.copyWith(
        channel: channel,
        ordersLoading: true,
        orders: const [],
        hasMoreOrders: false,
      ),
    );
    final result = await _ordersPage(offset: 0);
    if (isClosed || version != _ordersVersion) return;
    emit(
      result.fold(
        (failure) =>
            state.copyWith(ordersLoading: false, message: failure.message),
        (page) => state.copyWith(
          ordersLoading: false,
          orders: page,
          hasMoreOrders: page.length == pageSize,
        ),
      ),
    );
  }

  Future<void> loadMore() async {
    if (!state.hasMoreOrders || state.loadingMore || state.ordersLoading) {
      return;
    }
    final version = _ordersVersion;
    emit(state.copyWith(loadingMore: true));
    final result = await _ordersPage(offset: state.orders.length);
    if (isClosed || version != _ordersVersion) return;
    emit(
      result.fold(
        (failure) =>
            state.copyWith(loadingMore: false, message: failure.message),
        (page) => state.copyWith(
          loadingMore: false,
          orders: [...state.orders, ...page],
          hasMoreOrders: page.length == pageSize,
        ),
      ),
    );
  }

  Future<Either<Failure, List<SalesOrder>>> _ordersPage({
    required int offset,
  }) => _getOrdersPage((
    start: state.range.start,
    end: exclusiveEndOf(state.range),
    channel: state.channel,
    limit: pageSize,
    offset: offset,
  ));
}
