import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Live food cost and what each plate earns, worked out from the price and
/// cost typed in the dish form.
class MenuCostPreview extends StatelessWidget {
  const MenuCostPreview({
    required this.sellingPrice,
    required this.estimatedCost,
    super.key,
  });

  final double sellingPrice;
  final double estimatedCost;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final foodCost = sellingPrice <= 0
        ? 0.0
        : estimatedCost / sellingPrice * 100;
    final earns = sellingPrice - estimatedCost;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.brandSoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceSm + 2,
          vertical: AppSpacing.spaceSm,
        ),
        child: Row(
          children: [
            Expanded(
              child: _Metric(
                label: 'Food cost',
                value: '${foodCost.toStringAsFixed(1)}%',
              ),
            ),
            Expanded(
              child: _Metric(
                label: 'Earns per plate',
                value: context.money(amount.format(earns)),
                color: earns < 0 ? AppColors.chilliInk : AppColors.brand,
              ),
            ),
          ],
        ),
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
          ),
        ),
      ],
    );
  }
}
