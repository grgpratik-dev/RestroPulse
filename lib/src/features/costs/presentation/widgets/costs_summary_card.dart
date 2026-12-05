import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_count_up.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_donut.dart';

/// Colours for the breakdown, biggest slice first; "Other" is neutral.
const costsSliceColors = [
  AppColors.brand,
  AppColors.brandLight,
  AppColors.saffron,
  AppColors.chilli,
];

/// The biggest [costsSliceColors].length rows as slices, the rest folded
/// into "Other".
List<CostsSlice> costsSlicesOf<T>(
  List<T> rows, {
  required String Function(T row) label,
  required num Function(T row) value,
}) {
  final sorted = [...rows]..sort((a, b) => value(b).compareTo(value(a)));
  final top = sorted.take(costsSliceColors.length).toList();
  final rest = sorted
      .skip(costsSliceColors.length)
      .fold<num>(0, (sum, row) => sum + value(row));
  return [
    for (var i = 0; i < top.length; i++)
      (label: label(top[i]), value: value(top[i]), color: costsSliceColors[i]),
    if (rest > 0) (label: 'Other', value: rest, color: AppColors.chartNeutral),
  ];
}

/// The period's total for one side of Costs, its change (up is bad here),
/// a donut with a legend, and two small figures underneath.
class CostsSummaryCard extends StatelessWidget {
  const CostsSummaryCard({
    required this.rangeLabel,
    required this.total,
    required this.changePercent,
    required this.comparisonLabel,
    required this.slices,
    required this.figures,
    super.key,
  });

  final String rangeLabel;
  final num total;
  final double? changePercent;

  /// "in the previous 30 days"… for the chip and the no-comparison line.
  final String comparisonLabel;
  final List<CostsSlice> slices;
  final List<({String label, String value})> figures;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final change = changePercent;
    final sliceTotal = slices.fold<num>(0, (sum, slice) => sum + slice.value);
    final biggest = slices.isEmpty ? null : slices.first;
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
          AppCountUp(
            value: total.toDouble(),
            format: (value) => context.money(amount.format(value.round())),
            style: AppTypography.displayMedium.copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: AppSpacing.space2xs + 2),
          Align(
            alignment: Alignment.centerLeft,
            child: change == null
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
                    // Spending more is the bad direction.
                    tone: change > 0
                        ? AppStatTone.negative
                        : AppStatTone.positive,
                  ),
          ),
          if (biggest != null && sliceTotal > 0) ...[
            const SizedBox(height: AppSpacing.spaceMd),
            Row(
              children: [
                CostsDonut(
                  slices: slices,
                  centerTitle: 'Biggest',
                  centerValue: '${(biggest.value / sliceTotal * 100).round()}%',
                ),
                const SizedBox(width: AppSpacing.spaceMd),
                Expanded(
                  child: Column(
                    children: [
                      for (final slice in slices)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: slice.color,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.spaceXs),
                              Expanded(
                                child: Text(
                                  slice.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.bodySmall.copyWith(
                                    color: AppColors.inkSecondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.spaceXs),
                              Text(
                                amount.format(slice.value.round()),
                                style: AppTypography.labelLarge.copyWith(
                                  color: AppColors.ink,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          if (figures.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.spaceMd),
            Row(
              children: [
                for (var i = 0; i < figures.length; i++) ...[
                  if (i > 0) const SizedBox(width: AppSpacing.spaceXs),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.spaceSm,
                        vertical: AppSpacing.spaceXs + 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.page,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            figures[i].label,
                            style: AppTypography.labelMedium.copyWith(
                              color: AppColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            figures[i].value,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.metricSmall.copyWith(
                              color: AppColors.ink,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
