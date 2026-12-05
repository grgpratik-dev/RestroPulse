import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_tile.dart';

/// The dish's status in plain words and what to do about it.
class MenuItemVerdictCard extends StatelessWidget {
  const MenuItemVerdictCard({required this.status, super.key});

  final MenuPerformanceStatus status;

  @override
  Widget build(BuildContext context) {
    final (tag, tone) = menuStatusTag(status);
    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  status.label,
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              AppStatChip(label: tag, tone: tone),
            ],
          ),
          const SizedBox(height: AppSpacing.space2xs),
          Text(
            status.description,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.inkSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceSm),
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.saffronSoft,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.spaceSm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppIcon(
                    AppIcons.lightbulb_outline_rounded,
                    size: 20,
                    color: AppColors.saffronInk,
                  ),
                  const SizedBox(width: AppSpacing.spaceXs),
                  Expanded(
                    child: Text(
                      status.recommendation,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
