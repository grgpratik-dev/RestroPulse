import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Deep-green card at the top of a cost's details: the amount large, with a
/// label above and a caption below.
class CostsAmountHeroCard extends StatelessWidget {
  const CostsAmountHeroCard({
    required this.label,
    required this.amount,
    required this.caption,
    this.leading,
    super.key,
  });

  final String label;
  final String amount;
  final String caption;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      color: AppColors.brandDeep,
      radius: AppRadius.hero,
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 4),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: AppSpacing.spaceMd),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.onBrandMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  amount,
                  style: AppTypography.displayMedium.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  caption,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.onBrandMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
