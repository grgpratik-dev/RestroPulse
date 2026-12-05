import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';

/// The four things the Pulse weighs, for this period, each marked good,
/// to watch, or a problem. Ranges follow the Pulse scoring in
/// `get_dashboard_snapshot`.
class InsightsHealthCard extends StatelessWidget {
  const InsightsHealthCard({required this.overview, super.key});

  final InsightsOverview overview;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final sales = overview.revenueChangePercent;
    final food = overview.costDataComplete ? overview.foodCostPercent : null;
    final margin = overview.profitMarginPercent;
    final waste = overview.wastagePercent;
    String pct(double value) => value == 0
        ? '0%'
        : '${value.toStringAsFixed(value.abs() < 10 ? 1 : 0)}%';
    return AppSurfaceCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceMd + 2,
        AppSpacing.spaceMd,
        AppSpacing.spaceMd + 2,
        AppSpacing.spaceSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'How the period looks',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${overview.orders} ${overview.orders == 1 ? 'order' : 'orders'}'
            ' · ${context.money(amount.format(overview.averageOrder.round()))}'
            ' average',
            style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: AppSpacing.spaceXs),
          _Row(
            label: 'Sales trend',
            value: sales == null
                ? 'No earlier sales'
                : '${sales >= 0 ? '+' : '−'}${pct(sales.abs())}',
            chip: switch (sales) {
              null => (AppStatTone.neutral, '—'),
              >= 0 => (AppStatTone.positive, 'Up'),
              >= -10 => (AppStatTone.watch, 'Dipped'),
              _ => (AppStatTone.negative, 'Down'),
            },
          ),
          _Row(
            label: 'Food cost',
            value: food == null ? 'Costs missing' : pct(food),
            chip: switch (food) {
              null => (AppStatTone.watch, 'Check'),
              <= 30 => (AppStatTone.positive, 'Good'),
              <= 40 => (AppStatTone.watch, 'Watch'),
              _ => (AppStatTone.negative, 'High'),
            },
          ),
          _Row(
            label: 'Profit margin',
            value: margin == null ? 'Unknown' : pct(margin),
            chip: switch (margin) {
              null => (AppStatTone.neutral, '—'),
              >= 15 => (AppStatTone.positive, 'Good'),
              >= 0 => (AppStatTone.watch, 'Thin'),
              _ => (AppStatTone.negative, 'Loss'),
            },
          ),
          _Row(
            label: 'Wastage',
            value: '${pct(waste)} of sales',
            chip: waste <= 2
                ? (AppStatTone.positive, 'Good')
                : waste <= 5
                ? (AppStatTone.watch, 'Watch')
                : (AppStatTone.negative, 'High'),
            last: true,
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    required this.chip,
    this.last = false,
  });

  final String label;
  final String value;
  final (AppStatTone, String) chip;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceXs + 2),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.inkSecondary,
                  ),
                ),
              ),
              Text(
                value,
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.ink,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              SizedBox(
                width: 64,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: AppStatChip(label: chip.$2, tone: chip.$1),
                ),
              ),
            ],
          ),
        ),
        if (!last) const Divider(height: 1, color: AppColors.border),
      ],
    );
  }
}
