import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_count_up.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_trend_bars.dart';

/// The period's total, its change against the previous equal period, orders
/// and average, and (for more than one day) the trend.
class SalesSummaryCard extends StatelessWidget {
  const SalesSummaryCard({
    required this.rangeLabel,
    required this.summary,
    required this.trend,
    required this.grouping,
    required this.showsTrend,
    required this.comparisonLabel,
    super.key,
  });

  final String rangeLabel;
  final SalesSummary summary;
  final List<SalesTrendPoint> trend;
  final SalesTrendGrouping grouping;
  final bool showsTrend;

  /// "yesterday", "the 7 days before"… in "No sales … to compare".
  final String comparisonLabel;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final change = summary.changePercent;
    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            rangeLabel,
            style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: AppSpacing.space2xs + 2),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.spaceXs + 2,
            runSpacing: AppSpacing.space2xs,
            children: [
              AppCountUp(
                value: summary.totalSales.toDouble(),
                format: (value) => context.money(amount.format(value.round())),
                style: AppTypography.displayMedium.copyWith(
                  color: AppColors.ink,
                ),
              ),
              if (change != null)
                AppStatChip(
                  // "↑ 18% vs yesterday": say what it is compared with.
                  label:
                      '${change >= 0 ? '↑' : '↓'} '
                      '${change.abs().toStringAsFixed(change.abs() < 10 ? 1 : 0)}%'
                      ' vs ${comparisonLabel.replaceFirst('in ', '')}',
                  tone: change >= 0
                      ? AppStatTone.positive
                      : AppStatTone.negative,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.space2xs + 2),
          Text(
            '${summary.totalOrders} '
            '${summary.totalOrders == 1 ? 'order' : 'orders'} · '
            '${context.money(amount.format(summary.averageOrder.round()))} '
            'average',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.inkMuted,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (change == null)
            Text(
              'No sales $comparisonLabel to compare',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.inkMuted,
              ),
            ),
          if (showsTrend && trend.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.spaceMd),
            SalesTrendBars(points: trend, grouping: grouping),
          ],
        ],
      ),
    );
  }
}
