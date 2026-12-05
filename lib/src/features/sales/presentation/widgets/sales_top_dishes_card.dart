import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_dish_thumb.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';

/// Today's best sellers as a ranked list: rank, photo, name, plates sold,
/// sales, and a bar against the top dish. Reads the same with one dish or
/// five.
class SalesTopDishesCard extends StatelessWidget {
  const SalesTopDishesCard({
    required this.dishes,
    required this.onTap,
    super.key,
  });

  final List<TopDish> dishes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final most = dishes.isEmpty ? 1 : dishes.first.unitsSold;
    return AppSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spaceMd - 2,
        vertical: AppSpacing.spaceXs,
      ),
      child: Column(
        children: [
          for (var i = 0; i < dishes.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.border),
            Padding(
              key: ValueKey('top-dish-${dishes[i].id}'),
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.spaceSm - 2,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 22,
                    child: Text(
                      '${i + 1}',
                      style: AppTypography.labelLarge.copyWith(
                        color: i == 0
                            ? AppColors.saffronInk
                            : AppColors.inkMuted,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  AppDishThumb(
                    imageUrl: dishes[i].thumbUrl,
                    size: 40,
                    radius: AppRadius.sm,
                  ),
                  const SizedBox(width: AppSpacing.spaceSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dishes[i].name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.titleSmall.copyWith(
                            color: AppColors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: most <= 0 ? 0 : dishes[i].unitsSold / most,
                            minHeight: 5,
                            backgroundColor: AppColors.surfaceMuted,
                            color: i == 0
                                ? AppColors.saffron
                                : AppColors.brandLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.spaceSm),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${amount.format(dishes[i].unitsSold)} sold',
                        style: AppTypography.labelLarge.copyWith(
                          color: AppColors.ink,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      Text(
                        context.money(amount.format(dishes[i].revenue.round())),
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.inkMuted,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
