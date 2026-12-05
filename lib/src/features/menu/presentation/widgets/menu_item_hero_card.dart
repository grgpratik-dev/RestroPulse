import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/core/shared/widgets/app_dish_thumb.dart';

/// Deep-green card: the dish, its current price and cost, and what each
/// plate earns.
class MenuItemHeroCard extends StatelessWidget {
  const MenuItemHeroCard({required this.item, super.key});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    String money(num value) => context.money(amount.format(value));
    final hasCost = item.hasEstimatedCost;

    return AppSurfaceCard(
      color: AppColors.brandDeep,
      radius: AppRadius.hero,
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppDishThumb(
                imageUrl: item.thumbUrl,
                size: 64,
                radius: AppRadius.md,
              ),
              const SizedBox(width: AppSpacing.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selling price',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.onBrandMuted,
                      ),
                    ),
                    Text(
                      money(item.sellingPrice),
                      style: AppTypography.metricMedium.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      hasCost
                          ? 'Costs about ${money(item.estimatedCost)} to make'
                          : 'No cost added yet',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.onBrandMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (hasCost) ...[
            const SizedBox(height: AppSpacing.spaceMd),
            Row(
              children: [
                Expanded(
                  child: _Stat(
                    label: 'Food cost',
                    value: '${item.foodCostPercentage.toStringAsFixed(1)}%',
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceXs),
                Expanded(
                  child: _Stat(
                    label: 'Earns per plate',
                    value: money(item.contributionPerUnit),
                    highlight: item.contributionPerUnit > 0,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceSm,
          vertical: AppSpacing.spaceXs + 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.onBrandMuted,
              ),
            ),
            Text(
              value,
              style: AppTypography.metricSmall.copyWith(
                color: highlight ? AppColors.saffron : AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
