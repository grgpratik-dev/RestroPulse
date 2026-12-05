import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';

/// Sales per day/week/month as bars that grow in. The best bucket is
/// highlighted in brand green and labelled with its amount.
class SalesTrendBars extends StatelessWidget {
  const SalesTrendBars({
    required this.points,
    required this.grouping,
    super.key,
  });

  final List<SalesTrendPoint> points;
  final SalesTrendGrouping grouping;

  static const double _barsHeight = 96;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) return const SizedBox.shrink();
    final values = [for (final point in points) point.totalSales.toDouble()];
    final highest = values.reduce(math.max);
    final best = values.indexOf(highest);
    final amount = NumberFormat.decimalPattern();
    final bestLabel =
        '${_tooltipLabel(points[best].periodStart)} · '
        '${context.money(amount.format(highest))}';
    final gap = points.length > 14 ? 3.0 : AppSpacing.spaceXs + 2;

    return Semantics(
      label: 'Sales trend. Best: $bestLabel',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (highest > 0)
            Align(
              alignment: best >= points.length / 2
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.all(Radius.circular(AppRadius.sm)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spaceXs + 2,
                    vertical: AppSpacing.space2xs + 1,
                  ),
                  child: Text(
                    bestLabel,
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.spaceXs),
          SizedBox(
            height: _barsHeight,
            child: _GrowIn(
              builder: (progress) => Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < values.length; i++) ...[
                    if (i > 0) SizedBox(width: gap),
                    Expanded(
                      child: Container(
                        height: highest <= 0
                            ? 4
                            : math.max(4, _barsHeight * values[i] / highest) *
                                  progress,
                        decoration: BoxDecoration(
                          color: i == best && highest > 0
                              ? AppColors.brand
                              : AppColors.brandLight.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(
                            points.length > 14 ? 3 : AppRadius.xs,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.space2xs + 2),
          Row(
            children: [
              for (var i = 0; i < points.length; i++) ...[
                if (i > 0) SizedBox(width: gap),
                Expanded(
                  child: Text(
                    _showLabel(i) ? _axisLabel(points[i].periodStart) : '',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    softWrap: false,
                    style: AppTypography.chartLabel.copyWith(
                      color: i == best ? AppColors.ink : AppColors.inkMuted,
                      fontWeight: i == best ? FontWeight.w700 : null,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  /// Every label fits up to 8 buckets; beyond that only the first, the
  /// last and about every fifth.
  bool _showLabel(int index) {
    if (points.length <= 8) return true;
    final step = (points.length / 5).ceil();
    return index == 0 || index == points.length - 1 || index % step == 0;
  }

  String _axisLabel(DateTime date) => switch (grouping) {
    SalesTrendGrouping.daily =>
      points.length <= 8
          ? DateFormat('EEE').format(date)
          : DateFormat('d').format(date),
    SalesTrendGrouping.weekly => DateFormat('d MMM').format(date),
    SalesTrendGrouping.monthly => DateFormat('MMM').format(date),
  };

  String _tooltipLabel(DateTime date) => switch (grouping) {
    SalesTrendGrouping.daily => DateFormat('EEE d MMM').format(date),
    SalesTrendGrouping.weekly => 'Week of ${DateFormat('d MMM').format(date)}',
    SalesTrendGrouping.monthly => DateFormat('MMMM').format(date),
  };
}

/// Bars grow from zero after a short delay (DESIGN.md "Motion").
class _GrowIn extends StatelessWidget {
  const _GrowIn({required this.builder});

  final Widget Function(double progress) builder;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return builder(1);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1100),
      builder: (context, value, _) {
        // First 300 ms hold, then 800 ms ease out.
        final t = ((value * 1100 - 300) / 800).clamp(0.0, 1.0);
        return builder(Curves.easeOutCubic.transform(t));
      },
    );
  }
}
