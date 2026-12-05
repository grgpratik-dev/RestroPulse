import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_nav_bar.dart';
import 'package:restropulse/src/core/shared/widgets/app_entrance.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_period_control.dart';
import 'package:restropulse/src/core/shared/widgets/app_pill_button.dart';
import 'package:restropulse/src/core/shared/widgets/app_screen_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_section_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/sales_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_channel_filter.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_channel_split.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_entry_type_sheet.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_order_tile.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_summary_card.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_top_dishes_card.dart';

/// The Sales tab (spec §51, DESIGN.md): one screen for any period, Today by
/// default. Expects a [SalesCubit] above it, created with the restaurant's
/// local date.
class SalesScreen extends StatelessWidget {
  const SalesScreen({this.canManage = true, super.key});

  /// Owners record sales; Viewers only read.
  final bool canManage;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalesCubit, SalesState>(
      builder: (context, state) => Column(
        children: [
          AppScreenHeader(
            title: 'Sales',
            actionLabel: canManage ? 'Record' : null,
            onAction: canManage ? () => _record(context) : null,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => _refresh(context),
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.metrics.extentAfter < 400) {
                    context.read<SalesCubit>().loadMore();
                  }
                  return false;
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(
                    top: AppSpacing.spaceXs,
                    bottom: AppBottomNavBar.totalHeight + AppSpacing.spaceMd,
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.spaceMd,
                      ),
                      child: AppPeriodControl(
                        selected: state.period,
                        onSelected: context.read<SalesCubit>().selectPeriod,
                        onCustom: () => _pickRange(context, state),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.spaceMd),
                    ..._content(context, state),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _content(BuildContext context, SalesState state) {
    final cubit = context.read<SalesCubit>();
    if (state.status == SalesStatus.failure) {
      return [
        AppStateMessage(
          icon: AppIcons.cloud_off_rounded,
          title: 'Could not load sales',
          message: state.message ?? 'Check your connection and try again.',
          actions: [
            FilledButton(
              onPressed: () => _refresh(context),
              child: const Text('Try again'),
            ),
          ],
        ),
      ];
    }
    final summary = state.summary;
    if (summary == null) return const [_SalesSkeleton()];
    if (!state.hasSales) {
      return [
        AppEntrance(
          child: _NoSales(
            isToday: state.period == AppPeriod.today,
            onRecord: canManage ? () => _record(context) : null,
          ),
        ),
      ];
    }

    return [
      AppEntrance(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
          child: SalesSummaryCard(
            rangeLabel: _rangeLabel(state),
            summary: summary,
            trend: state.trend,
            grouping: state.grouping,
            showsTrend: state.showsTrend,
            comparisonLabel: _comparisonLabel(state),
          ),
        ),
      ),
      if (state.topDishes.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.spaceLg),
        AppEntrance(
          order: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSectionHeader(
                title: 'Top dishes today',
                actionLabel: 'Menu',
                onAction: () => context.goNamed(AppRoute.menu.name),
              ),
              const SizedBox(height: AppSpacing.spaceXs),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spaceMd,
                ),
                child: SalesTopDishesCard(
                  dishes: state.topDishes,
                  onTap: () => context.goNamed(AppRoute.menu.name),
                ),
              ),
            ],
          ),
        ),
      ],
      const SizedBox(height: AppSpacing.spaceMd),
      AppEntrance(
        order: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
          child: SalesChannelSplit(channels: state.channels),
        ),
      ),
      const SizedBox(height: AppSpacing.spaceLg),
      AppEntrance(
        order: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSectionHeader(
              title: state.period == AppPeriod.today
                  ? 'Today’s orders'
                  : 'Orders',
              trailingText: '${state.filteredOrderCount}',
            ),
            const SizedBox(height: AppSpacing.spaceXs),
            SalesChannelFilter(
              selected: state.channel,
              onSelected: cubit.selectChannel,
            ),
            const SizedBox(height: AppSpacing.spaceSm),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceMd,
              ),
              child: _OrdersCard(
                state: state,
                onOpen: (order) async {
                  // Edited or deleted: the totals changed, so reload.
                  final changed = await context.pushNamed<bool>(
                    AppRoute.orderDetails.name,
                    extra: order,
                  );
                  if (changed == true && context.mounted) {
                    await _refresh(context);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    ];
  }

  /// Reloads the restaurant's date first so "Today" follows its midnight.
  Future<void> _refresh(BuildContext context) async {
    final restaurant = context.read<RestaurantContextCubit>();
    final sales = context.read<SalesCubit>();
    await restaurant.load();
    await sales.load(today: restaurant.state.context?.localDate);
  }

  Future<void> _record(BuildContext context) async {
    final type = await showSalesEntryTypeSheet(context);
    if (!context.mounted || type == null) return;
    final route = switch (type) {
      SalesEntryType.singleOrder => AppRoute.addOrder,
      SalesEntryType.batchEntry => AppRoute.batchEntry,
    };
    final saved = await context.pushNamed<Object>(route.name);
    if (context.mounted && saved != null) await _refresh(context);
  }

  Future<void> _pickRange(BuildContext context, SalesState state) async {
    final cubit = context.read<SalesCubit>();
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: state.range,
      firstDate: DateTime(2025),
      lastDate: state.today,
    );
    if (picked != null) await cubit.selectCustomRange(picked);
  }

  String _rangeLabel(SalesState state) {
    final range = state.range;
    final day = DateFormat('EEE d MMM');
    if (state.days == 1) {
      return state.period == AppPeriod.today
          ? 'Today · ${day.format(range.start)}'
          : day.format(range.start);
    }
    final sameYear = range.start.year == range.end.year;
    final start = DateFormat(
      sameYear ? 'd MMM' : 'd MMM y',
    ).format(range.start);
    return '$start – ${DateFormat('d MMM y').format(range.end)}';
  }

  String _comparisonLabel(SalesState state) => switch (state.days) {
    1 when state.period == AppPeriod.today => 'yesterday',
    1 => 'the day before',
    final days => 'in the previous $days days',
  };
}

/// Orders grouped by day (when the range covers several), with a spinner
/// while the next page loads.
class _OrdersCard extends StatelessWidget {
  const _OrdersCard({required this.state, required this.onOpen});

  final SalesState state;
  final ValueChanged<SalesOrder> onOpen;

  @override
  Widget build(BuildContext context) {
    if (state.ordersLoading) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.spaceLg),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.orders.isEmpty) {
      final channel = state.channel;
      return AppSurfaceCard(
        child: Text(
          channel == null
              ? 'No orders in this period.'
              : 'No ${channel.label.toLowerCase()} orders in this period.',
          textAlign: TextAlign.center,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.inkMuted),
        ),
      );
    }
    final groups = <DateTime, List<SalesOrder>>{};
    for (final order in state.orders) {
      final day = DateTime(
        order.orderedAt.year,
        order.orderedAt.month,
        order.orderedAt.day,
      );
      groups.putIfAbsent(day, () => []).add(order);
    }
    final showDays = state.days > 1;
    return AppSurfaceCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceMd - 2,
        AppSpacing.space2xs,
        AppSpacing.spaceMd - 2,
        AppSpacing.space2xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final entry in groups.entries) ...[
            if (showDays)
              Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.spaceSm,
                  bottom: AppSpacing.space2xs,
                ),
                child: Text(
                  DateFormat('EEEE d MMM').format(entry.key),
                  style: AppTypography.labelMedium.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            for (var i = 0; i < entry.value.length; i++) ...[
              if (i > 0) const Divider(height: 1, color: AppColors.border),
              SalesOrderTile(
                order: entry.value[i],
                onTap: () => onOpen(entry.value[i]),
              ),
            ],
          ],
          if (state.loadingMore)
            const Padding(
              padding: EdgeInsets.all(AppSpacing.spaceMd),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}

class _NoSales extends StatelessWidget {
  const _NoSales({required this.isToday, required this.onRecord});

  final bool isToday;
  final VoidCallback? onRecord;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: AppSurfaceCard(
        padding: const EdgeInsets.all(AppSpacing.spaceLg),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.brandSoft,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              alignment: Alignment.center,
              child: const AppIcon(
                AppIcons.navSales,
                size: 30,
                color: AppColors.brand,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            Text(
              isToday ? 'No sales yet today' : 'No sales in this period',
              textAlign: TextAlign.center,
              style: AppTypography.titleLarge.copyWith(color: AppColors.ink),
            ),
            const SizedBox(height: AppSpacing.space2xs + 2),
            Text(
              onRecord == null
                  ? 'Sales will appear here once the owner records them.'
                  : 'Record orders as they happen, or enter the day’s bills '
                        'together with a batch.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            ),
            if (onRecord != null) ...[
              const SizedBox(height: AppSpacing.spaceMd),
              AppPillButton(
                label: 'Record a sale',
                icon: AppIcons.navAdd,
                onPressed: onRecord!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SalesSkeleton extends StatelessWidget {
  const _SalesSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: Column(
        children: [
          AppSkeleton(height: 180, borderRadius: AppRadius.xl),
          SizedBox(height: AppSpacing.spaceMd),
          AppSkeleton(height: 120, borderRadius: AppRadius.xl),
          SizedBox(height: AppSpacing.spaceMd),
          AppSkeleton(height: 200, borderRadius: AppRadius.xl),
        ],
      ),
    );
  }
}
