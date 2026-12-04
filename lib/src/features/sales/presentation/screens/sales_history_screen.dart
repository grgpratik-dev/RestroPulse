import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/widgets/app_period_selector.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_filter.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_channel_card.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_history_data.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_history_trend_card.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_history_widgets.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_order_card.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_details_screen.dart';

class SalesHistoryScreen extends StatefulWidget {
  const SalesHistoryScreen({this.initialDate, this.repository, super.key});

  final DateTime? initialDate;
  final SalesRepository? repository;

  @override
  State<SalesHistoryScreen> createState() => _SalesHistoryScreenState();
}

class _SalesHistoryScreenState extends State<SalesHistoryScreen> {
  late final DateTime _anchorDate;
  SalesHistoryPeriod _selectedPeriod = SalesHistoryPeriod.month;
  DateTimeRange? _customRange;
  OrderChannel? _selectedChannel;
  List<SalesOrder> _orders = const [];
  bool _isLoading = false;
  String? _error;
  int _loadVersion = 0;

  DateTimeRange get _selectedRange {
    return _customRange ?? _selectedPeriod.rangeEndingOn(_anchorDate);
  }

  @override
  void initState() {
    super.initState();
    _anchorDate =
        widget.initialDate ??
        (widget.repository == null
            ? SalesHistoryMockData.latestRecordedDate
            : DateTime.now());
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final repository = widget.repository;
    if (repository == null) return;
    final version = ++_loadVersion;
    final range = _selectedRange;
    setState(() {
      _isLoading = true;
      _error = null;
    });
    final result = await repository.getOrders(
      SalesHistoryMockData.historyStart(range),
      DateTime(range.end.year, range.end.month, range.end.day + 1),
    );
    if (!mounted || version != _loadVersion) return;
    setState(() {
      _isLoading = false;
      result.fold(
        (failure) => _error = failure.message,
        (orders) => _orders = orders,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final range = _selectedRange;
    final snapshot = SalesHistoryMockData.snapshot(
      range,
      grouping: _customRange == null ? _selectedPeriod.trendGrouping : null,
      recordedOrders: widget.repository == null ? null : _orders,
    );
    final visibleOrders =
        snapshot.orders
            .where(
              (order) =>
                  _selectedChannel == null || order.channel == _selectedChannel,
            )
            .toList()
          ..sort((a, b) => b.orderedAt.compareTo(a.orderedAt));
    final groupedOrders = _groupOrdersByDate(visibleOrders);
    final orderCountLabel = _selectedChannel == null
        ? '${snapshot.totalOrders} orders'
        : '${widget.repository == null ? _filteredOrderCount(snapshot.totalOrders, _selectedChannel!) : visibleOrders.length} results';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales History'),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceMd,
            AppSpacing.spaceXs,
            AppSpacing.spaceMd,
            AppSpacing.spaceXl,
          ),
          children: [
            AppPeriodSelector<SalesHistoryPeriod>(
              selected: _selectedPeriod,
              options: SalesHistoryPeriod.values,
              labelOf: (period) => period.label,
              descriptionOf: (_) => _formatRange(range),
              onChanged: (period) {
                setState(() {
                  _selectedPeriod = period;
                  _customRange = null;
                });
                _loadOrders();
              },
              title: 'Sales history period',
              showDescription: false,
            ),
            const SizedBox(height: AppSpacing.space2xs),
            Row(
              children: [
                AppIcon(
                  AppIcons.calendar_today_outlined,
                  width: 18,
                  height: 18,
                ),
                const SizedBox(width: AppSpacing.spaceXs),
                Expanded(
                  child: Text(
                    _formatRange(range),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  key: const ValueKey('sales-history-custom-range'),
                  onPressed: _pickCustomRange,
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Custom'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.spaceXs),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_error != null)
              TextButton(onPressed: _loadOrders, child: Text('$_error Retry'))
            else ...[
              PeriodSalesSummaryCard(
                revenue: snapshot.totalSales,
                orders: snapshot.totalOrders,
                averageOrder: snapshot.averageOrder,
                change: snapshot.change,
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              SalesHistoryTrendCard(
                points: snapshot.trend,
                grouping: snapshot.trendGrouping,
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              SalesChannelCard(
                totalRevenue: snapshot.totalSales,
                orders: widget.repository == null ? null : snapshot.orders,
              ),
              const SizedBox(height: AppSpacing.spaceLg),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Orders',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    orderCountLabel,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.spaceSm),
              OrderChannelFilter(
                selectedChannel: _selectedChannel,
                onSelected: (channel) {
                  setState(() => _selectedChannel = channel);
                },
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              if (groupedOrders.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.spaceLg,
                  ),
                  child: Text(
                    'No orders found for this period and channel.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                )
              else
                for (final group in groupedOrders.entries) ...[
                  Text(
                    DateFormat('MMM d').format(group.key),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceSm),
                  for (var index = 0; index < group.value.length; index++) ...[
                    SalesOrderCard(
                      order: group.value[index],
                      onTap: () => _openOrder(context, group.value[index]),
                    ),
                    if (index != group.value.length - 1)
                      const SizedBox(height: AppSpacing.spaceXs),
                  ],
                  const SizedBox(height: AppSpacing.spaceMd),
                ],
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _pickCustomRange() async {
    final selected = await showDateRangePicker(
      context: context,
      initialDateRange: _selectedRange,
      firstDate: DateTime(2025, 1),
      lastDate: _anchorDate,
    );
    if (!mounted || selected == null) return;
    setState(() => _customRange = selected);
    await _loadOrders();
  }

  Map<DateTime, List<SalesOrder>> _groupOrdersByDate(List<SalesOrder> orders) {
    final grouped = <DateTime, List<SalesOrder>>{};
    for (final order in orders) {
      final date = DateTime(
        order.orderedAt.year,
        order.orderedAt.month,
        order.orderedAt.day,
      );
      grouped.putIfAbsent(date, () => []).add(order);
    }
    return grouped;
  }

  int _filteredOrderCount(int totalOrders, OrderChannel channel) {
    final share = switch (channel) {
      OrderChannel.dineIn => .55,
      OrderChannel.takeaway => .25,
      OrderChannel.delivery => .20,
    };
    return (totalOrders * share).round();
  }

  String _formatRange(DateTimeRange range) {
    final start = range.start;
    final end = range.end;
    if (start.year == end.year) {
      return '${DateFormat('MMM d').format(start)} – '
          '${DateFormat('MMM d, y').format(end)}';
    }
    return '${DateFormat('MMM d, y').format(start)} – '
        '${DateFormat('MMM d, y').format(end)}';
  }

  void _openOrder(BuildContext context, SalesOrder order) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => OrderDetailsScreen(
          order: order,
          canManage: widget.repository == null,
        ),
      ),
    );
  }
}
