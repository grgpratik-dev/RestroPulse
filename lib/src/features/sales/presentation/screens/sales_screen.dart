import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/widgets/app_add_floating_action_button.dart';
import 'package:restropulse/src/core/shared/widgets/app_feature_header.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/recent_orders_section.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_channel_card.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_entry_type_sheet.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_loading_skeleton.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/today_sales_summary_card.dart';

enum SalesViewState { loaded, empty, partial, loading, error }

class SalesScreen extends StatefulWidget {
  const SalesScreen({
    super.key,
    this.viewState = SalesViewState.loaded,
    this.onTryAgain,
    this.repository,
    this.canManage = true,
  });

  final SalesViewState viewState;
  final VoidCallback? onTryAgain;
  final SalesRepository? repository;
  final bool canManage;

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  List<SalesOrder> _orders = const [];
  SalesViewState _liveState = SalesViewState.loading;
  num _previousRevenue = 0;
  int _loadVersion = 0;

  @override
  void initState() {
    super.initState();
    if (widget.repository != null) _refresh();
  }

  static const _todayRevenue = 28450;
  static const _todayRevenueChange = 12.4;
  static const _todayOrders = 42;
  static const _todayAverageOrder = 677;

  @override
  Widget build(BuildContext context) {
    final live = widget.repository != null;
    final viewState = live ? _liveState : widget.viewState;
    final orders = live ? _orders : SalesMockData.todayOrders;
    final revenue = live
        ? orders.fold<num>(0, (total, order) => total + order.total)
        : _todayRevenue;
    final orderCount = live ? orders.length : _todayOrders;
    final change = live
        ? (_previousRevenue == 0
              ? 0.0
              : (revenue - _previousRevenue) / _previousRevenue * 100)
        : _todayRevenueChange;
    return Scaffold(
      floatingActionButton: widget.canManage
          ? AppAddFloatingActionButton(
              onPressed: () => _showEntryOptions(context),
              tooltip: 'Record sales',
              heroTag: 'sales-add-order-fab',
            )
          : null,
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spaceMd,
              AppSpacing.spaceXs,
              AppSpacing.spaceMd,
              AppAddFloatingActionButton.scrollClearance,
            ),
            children: [
              AppFeatureHeader(
                title: 'Sales',
                subtitle: 'Today’s sales and recent orders.',
                contextLabel: live
                    ? 'Today · ${DateFormat('MMM d').format(DateTime.now())}'
                    : 'Today · Aug 16',
                trailing: live
                    ? TextButton(
                        onPressed: () => _openSalesHistory(context),
                        child: const Text('History'),
                      )
                    : null,
              ),
              const SizedBox(height: AppSpacing.spaceLg),
              if (viewState == SalesViewState.loading)
                const SalesLoadingSkeleton()
              else if (viewState == SalesViewState.error)
                SalesErrorCard(
                  onTryAgain: live ? _refresh : widget.onTryAgain ?? () {},
                )
              else if (viewState == SalesViewState.empty)
                SalesOrdersEmptyState(
                  onRecordSales: widget.canManage
                      ? () => _showEntryOptions(context)
                      : null,
                )
              else ...[
                TodaySalesSummaryCard(
                  revenue: revenue,
                  change: change,
                  orders: orderCount,
                  averageOrder: live
                      ? (orderCount == 0 ? 0 : revenue / orderCount)
                      : _todayAverageOrder,
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                if (viewState == SalesViewState.partial)
                  SalesChannelEmptyCard(
                    onUpdateSales: () => _openAddOrder(context),
                  )
                else
                  SalesChannelCard(
                    totalRevenue: revenue,
                    orders: live ? orders : null,
                  ),
                const SizedBox(height: AppSpacing.spaceLg),
                RecentOrdersSection(
                  orders: orders,
                  onOrderTap: (order) => _openOrderDetails(context, order),
                  onViewHistory: () => _openSalesHistory(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _refresh() async {
    final repository = widget.repository;
    if (repository == null) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      return;
    }
    final version = ++_loadVersion;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final result = await repository.getOrders(
      DateTime(now.year, now.month, now.day - 1),
      DateTime(now.year, now.month, now.day + 1),
    );
    if (!mounted || version != _loadVersion) return;
    setState(
      () => result.fold((_) => _liveState = SalesViewState.error, (orders) {
        _orders = orders
            .where((order) => !order.orderedAt.isBefore(today))
            .toList();
        _previousRevenue = orders
            .where((order) => order.orderedAt.isBefore(today))
            .fold<num>(0, (total, order) => total + order.total);
        _liveState = _orders.isEmpty
            ? SalesViewState.empty
            : SalesViewState.loaded;
      }),
    );
  }

  Future<void> _openAddOrder(BuildContext context) async {
    final saved = await context.pushNamed<bool>(AppRoute.addOrder.name);
    if (mounted && saved == true) await _refresh();
  }

  Future<void> _showEntryOptions(BuildContext context) async {
    final type = await showSalesEntryTypeSheet(context);
    if (!context.mounted || type == null) return;
    switch (type) {
      case SalesEntryType.singleOrder:
        _openAddOrder(context);
      case SalesEntryType.batchEntry:
        _openBatchEntry(context);
    }
  }

  Future<void> _openBatchEntry(BuildContext context) async {
    final saved = await context.pushNamed<int>(AppRoute.batchEntry.name);
    if (mounted && saved != null) await _refresh();
  }

  void _openOrderDetails(BuildContext context, SalesOrder order) {
    context.pushNamed(AppRoute.orderDetails.name, extra: order);
  }

  void _openSalesHistory(BuildContext context) {
    context.pushNamed(AppRoute.salesHistory.name);
  }
}
