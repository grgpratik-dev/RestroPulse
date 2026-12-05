import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_count_up.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';

/// Estimated profit for the period and how sales become it: sales, minus
/// food cost, expenses and wastage, each a bar on the same scale.
class InsightsProfitCard extends StatelessWidget {
  const InsightsProfitCard({
    required this.overview,
    required this.rangeLabel,
    required this.comparisonLabel,
    super.key,
  });

  final InsightsOverview overview;
  final String rangeLabel;

  /// "the previous 30 days"…
  final String comparisonLabel;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    String money(num value) => context.money(amount.format(value.round()));
    final profit = overview.netProfit;
    final margin = overview.profitMarginPercent;
    final change = overview.profitChangePercent;
    final revenue = overview.revenue;
    final foodCost = overview.costDataComplete ? overview.foodCost : null;

    // Bars share one scale: sales, or total costs when they are larger.
    final costs = (foodCost ?? 0) + overview.expenses + overview.wastage;
    final scale = math.max(revenue.toDouble(), costs.toDouble());
    double share(num value) => scale <= 0 ? 0 : value / scale;
    final foodShare = share(foodCost ?? 0);
    final expenseShare = share(overview.expenses);
    final wasteShare = share(overview.wastage);

    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Estimated profit · $rangeLabel',
            style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: AppSpacing.space2xs + 2),
          if (profit == null)
            Text(
              '—',
              style: AppTypography.displayMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            )
          else
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.end,
              spacing: AppSpacing.spaceXs + 2,
              runSpacing: AppSpacing.space2xs,
              children: [
                AppCountUp(
                  value: profit.toDouble(),
                  format: money,
                  style: AppTypography.displayMedium.copyWith(
                    color: profit < 0 ? AppColors.chilliInk : AppColors.brand,
                  ),
                ),
                if (margin != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '${margin.toStringAsFixed(0)}% of sales',
                      style: AppTypography.labelLarge.copyWith(
                        color: AppColors.inkSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: AppSpacing.space2xs + 2),
          Align(
            alignment: Alignment.centerLeft,
            child: profit == null
                ? Text(
                    'Some dishes sold have no cost, so profit is unknown. '
                    'Add their cost on Menu.',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.saffronInk,
                    ),
                  )
                : change == null
                ? Text(
                    'Nothing $comparisonLabel to compare',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  )
                : AppStatChip(
                    label:
                        '${change >= 0 ? '↑' : '↓'} '
                        '${change.abs().toStringAsFixed(change.abs() < 10 ? 1 : 0)}%'
                        ' vs $comparisonLabel',
                    tone: change >= 0
                        ? AppStatTone.positive
                        : AppStatTone.negative,
                  ),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          _BarRow(
            label: 'Sales',
            value: amount.format(revenue.round()),
            start: 0,
            width: share(revenue),
            color: AppColors.brand,
            strong: true,
          ),
          if (foodCost != null)
            _BarRow(
              label: 'Food cost',
              value: _minus(amount, foodCost),
              start: 0,
              width: foodShare,
              color: AppColors.chilli,
              valueColor: foodCost.round() == 0
                  ? AppColors.inkMuted
                  : AppColors.chilliInk,
            ),
          _BarRow(
            label: 'Expenses',
            value: _minus(amount, overview.expenses),
            start: foodShare,
            width: expenseShare,
            color: AppColors.chilli.withValues(alpha: 0.6),
            valueColor: overview.expenses.round() == 0
                ? AppColors.inkMuted
                : AppColors.chilliInk,
          ),
          _BarRow(
            label: 'Wastage',
            value: _minus(amount, overview.wastage),
            start: foodShare + expenseShare,
            width: wasteShare,
            color: AppColors.saffron,
            valueColor: overview.wastage.round() == 0
                ? AppColors.inkMuted
                : AppColors.saffronInk,
          ),
          if (profit != null) ...[
            const SizedBox(height: AppSpacing.space2xs),
            const Divider(height: 1, color: AppColors.border),
            const SizedBox(height: AppSpacing.space2xs),
            _BarRow(
              label: 'Profit',
              value: amount.format(profit.round()),
              start: profit > 0 ? 1 - share(profit) : 0,
              width: profit > 0 ? share(profit) : 0,
              color: AppColors.brand,
              valueColor: profit < 0 ? AppColors.chilliInk : AppColors.brand,
              strong: true,
            ),
          ],
        ],
      ),
    );
  }
}

/// "−280", or "0" when nothing was spent (never "−0").
String _minus(NumberFormat amount, num value) {
  final rounded = value.round();
  return rounded == 0 ? '0' : '−${amount.format(rounded)}';
}

/// A label, a bar from [start] spanning [width] (both 0–1 of the track),
/// and the amount.
class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.value,
    required this.start,
    required this.width,
    required this.color,
    this.valueColor,
    this.strong = false,
  });

  final String label;
  final String value;
  final double start;
  final double width;
  final Color color;
  final Color? valueColor;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final left = start.clamp(0.0, 1.0);
    final span = width.clamp(0.0, 1.0 - left);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: AppTypography.bodySmall.copyWith(
                color: strong ? AppColors.ink : AppColors.inkMuted,
                fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(6),
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: still ? 1 : 0, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, grow, _) => LayoutBuilder(
                  builder: (context, constraints) => Stack(
                    children: [
                      Positioned(
                        left: constraints.maxWidth * left,
                        top: 0,
                        bottom: 0,
                        width: constraints.maxWidth * span * grow,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 84,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTypography.labelLarge.copyWith(
                color: valueColor ?? AppColors.ink,
                fontWeight: strong ? FontWeight.w800 : FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
