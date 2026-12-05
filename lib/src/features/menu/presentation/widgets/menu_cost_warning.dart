import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Shown in the dish form when the cost is above the selling price.
class MenuCostWarning extends StatelessWidget {
  const MenuCostWarning({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.saffronSoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.spaceSm),
        child: Row(
          children: [
            const AppIcon(
              AppIcons.warning_amber_rounded,
              size: 20,
              color: AppColors.saffronInk,
            ),
            const SizedBox(width: AppSpacing.spaceXs),
            Expanded(
              child: Text(
                'It costs more to make than it sells for.',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.saffronInk,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
