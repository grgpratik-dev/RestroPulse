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
import 'package:restropulse/src/core/shared/widgets/app_period_control.dart';
import 'package:restropulse/src/core/shared/widgets/app_screen_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_section_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/insights/presentation/cubits/insights_cubit.dart';
import 'package:restropulse/src/features/insights/presentation/widgets/insights_alert_card.dart';
import 'package:restropulse/src/features/insights/presentation/widgets/insights_health_card.dart';
import 'package:restropulse/src/features/insights/presentation/widgets/insights_profit_card.dart';
import 'package:restropulse/src/features/insights/presentation/widgets/insights_pulse_card.dart';
import 'package:restropulse/src/features/insights/presentation/widgets/insights_stood_out_list.dart';

/// The Insights tab (spec §51): what the period earned and why, 1M by
/// default. Expects an [InsightsCubit] above it, created with the
/// restaurant's local date.
class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InsightsCubit, InsightsState>(
      builder: (context, state) => Column(
        children: [
          const AppScreenHeader(title: 'Insights'),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => _refresh(context),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                  top: AppSpacing.spaceXs,
                  bottom: AppBottomNavBar.totalHeight + AppSpacing.spaceMd,
                ),
                children: [
                  ..._pulse(context, state),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceMd,
                    ),
                    child: AppPeriodControl(
                      selected: state.period,
                      onSelected: context.read<InsightsCubit>().selectPeriod,
                      onCustom: () => _pickRange(context, state),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  ..._content(context, state),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _content(BuildContext context, InsightsState state) {
    if (state.status == InsightsStatus.failure) {
      return [
        AppStateMessage(
          icon: AppIcons.cloud_off_rounded,
          title: 'Could not load insights',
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
    final overview = state.overview;
    final drivers = state.drivers;
    if (overview == null || drivers == null) return const [_Skeleton()];
    if (!overview.hasSales) {
      return [
        _padded(
          AppSurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.spaceLg),
            child: Column(
              children: [
                Text(
                  'No sales in this period',
                  textAlign: TextAlign.center,
                  style: AppTypography.titleLarge.copyWith(
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: AppSpacing.space2xs + 2),
                Text(
                  'Insights compare what you sold with what it cost. Pick a '
                  'longer period, or record some sales first.',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    final comparison = switch (state.days) {
      1 when state.period == AppPeriod.today => 'yesterday',
      1 => 'the day before',
      final days => 'the previous $days days',
    };
    return [
      AppEntrance(
        child: _padded(
          InsightsProfitCard(
            overview: overview,
            rangeLabel: _rangeLabel(state),
            comparisonLabel: comparison,
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.spaceMd),
      AppEntrance(
        order: 1,
        child: _padded(InsightsHealthCard(overview: overview)),
      ),
      const SizedBox(height: AppSpacing.spaceLg),
      AppEntrance(
        order: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSectionHeader(title: 'What stood out'),
            const SizedBox(height: AppSpacing.spaceXs),
            _padded(
              InsightsStoodOutList(
                overview: overview,
                drivers: drivers,
                onOpenMenu: () => context.goNamed(AppRoute.menu.name),
                onOpenSales: () => context.goNamed(AppRoute.sales.name),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  /// The Pulse (last 7 days) and the alert worth a look today, above the
  /// period control because the period does not change them.
  List<Widget> _pulse(BuildContext context, InsightsState state) {
    final pulse = state.pulse;
    if (pulse == null) return const [];
    return [
      AppEntrance(child: _padded(InsightsPulseCard(snapshot: pulse))),
      const SizedBox(height: AppSpacing.spaceSm),
      AppEntrance(
        order: 1,
        child: _padded(
          InsightsAlertCard(
            alert: pulse.alert,
            onOpen: (target) => switch (target) {
              InsightsAlertTarget.menu => context.goNamed(AppRoute.menu.name),
              InsightsAlertTarget.sales => context.goNamed(AppRoute.sales.name),
              InsightsAlertTarget.costs => context.goNamed(AppRoute.costs.name),
              InsightsAlertTarget.wastage => context.goNamed(
                AppRoute.costs.name,
                queryParameters: const {'segment': 'wastage'},
              ),
            },
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.spaceLg),
    ];
  }

  Widget _padded(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
    child: child,
  );

  /// Reloads the restaurant's date first so the period follows its midnight.
  Future<void> _refresh(BuildContext context) async {
    final restaurant = context.read<RestaurantContextCubit>();
    final insights = context.read<InsightsCubit>();
    await restaurant.load();
    await insights.load(today: restaurant.state.context?.localDate);
  }

  Future<void> _pickRange(BuildContext context, InsightsState state) async {
    final cubit = context.read<InsightsCubit>();
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: state.range,
      firstDate: DateTime(2025),
      lastDate: state.today,
    );
    if (picked != null) await cubit.selectCustomRange(picked);
  }

  String _rangeLabel(InsightsState state) {
    final range = state.range;
    if (state.days == 1) {
      final day = DateFormat('d MMM').format(range.start);
      return state.period == AppPeriod.today ? 'Today' : day;
    }
    final sameYear = range.start.year == range.end.year;
    final start = DateFormat(
      sameYear ? 'd MMM' : 'd MMM y',
    ).format(range.start);
    return '$start – ${DateFormat('d MMM').format(range.end)}';
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: Column(
        children: [
          AppSkeleton(height: 260, borderRadius: AppRadius.xl),
          SizedBox(height: AppSpacing.spaceMd),
          AppSkeleton(height: 220, borderRadius: AppRadius.xl),
        ],
      ),
    );
  }
}
