import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';

/// How the dish did in the chosen period: units (with the change against the
/// previous equal period), revenue, cost of sales and what it earned, using
/// the price and cost stored with each sale.
class MenuItemPeriodCard extends StatelessWidget {
  const MenuItemPeriodCard({
    required this.performance,
    required this.periodLabel,
    super.key,
  });

  final MenuItemPerformance performance;
  final String periodLabel;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    String money(num? value) =>
        value == null ? '—' : context.money(amount.format(value.round()));
    final change = performance.unitsSoldChangePercent;
    final earned = performance.historicalContribution;

    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'In this period',
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              AppStatChip(label: periodLabel),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${performance.unitsSold}',
                style: AppTypography.displayMedium.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.space2xs),
                child: Text(
                  'sold',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
              const Spacer(),
              if (change != null)
                AppStatChip(
                  label:
                      '${change >= 0 ? '↑' : '↓'} '
                      '${change.abs().toStringAsFixed(0)}%',
                  tone: change >= 0
                      ? AppStatTone.positive
                      : AppStatTone.negative,
                ),
            ],
          ),
          Text(
            performance.unitsSold == 0
                ? 'No sales in this period.'
                : 'In ${performance.ordersContainingItem} '
                      '${performance.ordersContainingItem == 1 ? 'order' : 'orders'}'
                      ' · ${performance.previousUnitsSold} sold the period '
                      'before',
            style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  label: 'Revenue',
                  value: money(performance.revenue),
                ),
              ),
              Expanded(
                child: _Metric(
                  label: 'Cost of sales',
                  value: money(performance.historicalCost),
                ),
              ),
              Expanded(
                child: _Metric(
                  label: 'Earned',
                  value: money(earned),
                  color: earned == null
                      ? null
                      : earned >= 0
                      ? AppColors.brand
                      : AppColors.chilliInk,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.labelMedium.copyWith(color: AppColors.inkMuted),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.metricSmall.copyWith(
            color: color ?? AppColors.ink,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
