import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/widgets/app_card.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_performance_chip.dart';

class MenuItemHeader extends StatelessWidget {
  const MenuItemHeader({required this.item, super.key});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 84,
          height: 84,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.mintSoft,
            borderRadius: BorderRadius.circular(18),
          ),
          child: AppIcon(
            AppIcons.restaurant_menu_rounded,
            width: 36,
            height: 36,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.spaceMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.category,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MenuPricingCard extends StatelessWidget {
  const MenuPricingCard({required this.item, this.performance, super.key});

  final MenuItem item;
  final MenuItemPerformance? performance;

  @override
  Widget build(BuildContext context) {
    final data = performance;
    final cost = data == null ? item.estimatedCost : data.estimatedCost;
    final foodCost = data == null
        ? item.foodCostPercentage
        : data.foodCostPercent;
    final contribution = data == null
        ? item.contributionPerUnit
        : data.contributionPerUnit;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pricing',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Row(
            children: [
              Expanded(
                child: DetailMetric(
                  label: 'Selling price',
                  value: _money(data?.sellingPrice ?? item.sellingPrice),
                ),
              ),
              Expanded(
                child: DetailMetric(
                  label: 'Estimated cost',
                  value: _money(cost),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Row(
            children: [
              Expanded(
                child: DetailMetric(
                  label: 'Food cost',
                  value: foodCost == null
                      ? 'Unavailable'
                      : '${foodCost.toStringAsFixed(1)}%',
                ),
              ),
              Expanded(
                child: DetailMetric(
                  label: 'Contribution',
                  value: _money(contribution),
                  positive: contribution != null && contribution > 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MenuPerformanceCard extends StatelessWidget {
  const MenuPerformanceCard({
    required this.item,
    this.periodLabel = '1M · August 2026',
    this.performance,
    super.key,
  });

  final MenuItem item;
  final String periodLabel;
  final MenuItemPerformance? performance;

  @override
  Widget build(BuildContext context) {
    final data = performance;
    final units = data?.unitsSold ?? item.unitsSold;
    final cost = data == null
        ? item.estimatedHistoricalCost
        : data.historicalCost;
    final contribution = data == null
        ? item.estimatedHistoricalContribution
        : data.historicalContribution;
    final change = data?.unitsSoldChangePercent;
    final signal = switch (data?.signal) {
      MenuPerformanceSignal.reviewCost => 'Review cost',
      MenuPerformanceSignal.highDemand => 'High demand',
      MenuPerformanceSignal.healthyMargin => 'Healthy margin',
      MenuPerformanceSignal.lowDemand => 'Low demand',
      null => null,
    };
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Performance',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spaceSm,
                    vertical: AppSpacing.spaceXs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    periodLabel,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceLg),
          Row(
            children: [
              Expanded(
                child: DetailMetric(label: 'Units sold', value: '$units'),
              ),
              Expanded(
                child: DetailMetric(
                  label: 'Revenue',
                  value: _money(data?.revenue ?? item.revenue),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Row(
            children: [
              Expanded(
                child: DetailMetric(
                  label: 'Estimated cost',
                  value: _money(cost),
                ),
              ),
              Expanded(
                child: DetailMetric(
                  label: 'Contribution',
                  value: _money(contribution),
                  positive: contribution != null && contribution > 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          DetailMetric(
            label: 'Orders containing item',
            value: '${data?.ordersContainingItem ?? item.ordersContainingItem}',
          ),
          if (data != null) ...[
            const SizedBox(height: AppSpacing.spaceMd),
            if (units == 0) const Text('No sales in this period.'),
            DetailMetric(
              label: 'Previous period units sold',
              value: '${data.previousUnitsSold}',
            ),
            if (change != null)
              Text(
                '${change > 0 ? '+' : ''}${change.toStringAsFixed(1)}% units sold vs previous period',
              ),
            if (signal != null) ...[
              const SizedBox(height: AppSpacing.spaceSm),
              Text(signal, style: Theme.of(context).textTheme.titleSmall),
            ],
          ],
        ],
      ),
    );
  }
}

String _money(double? value) => value == null
    ? 'Unavailable'
    : 'Rs ${NumberFormat('#,##0.##').format(value)}';

class MenuClassificationCard extends StatelessWidget {
  const MenuClassificationCard({
    required this.item,
    this.demandMultiplier = 1,
    super.key,
  });

  final MenuItem item;
  final double demandMultiplier;

  @override
  Widget build(BuildContext context) {
    final status = MenuPerformanceClassifier.classify(
      item,
      demandMultiplier: demandMultiplier,
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Menu performance',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          MenuPerformanceChip(status: status),
          const SizedBox(height: AppSpacing.spaceSm),
          Text(status.description),
          const SizedBox(height: AppSpacing.spaceMd),
          Container(
            padding: const EdgeInsets.all(AppSpacing.spaceSm),
            decoration: BoxDecoration(
              color: AppColors.mintSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppIcon(
                  AppIcons.lightbulb_outline_rounded,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceXs),
                Expanded(child: Text(status.recommendation)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DetailMetric extends StatelessWidget {
  const DetailMetric({
    required this.label,
    required this.value,
    this.positive = false,
    super.key,
  });

  final String label;
  final String value;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: positive ? AppColors.primary : null,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
