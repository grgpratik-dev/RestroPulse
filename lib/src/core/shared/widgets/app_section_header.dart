import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Section title (`titleLarge`) with an optional trailing link.
class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    this.trailingText,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// A quiet count or note on the right ("52"), when there is no action.
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMdLg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: AppTypography.titleLarge.copyWith(color: AppColors.ink),
              ),
            ),
          ),
          if (trailingText != null && actionLabel == null)
            Text(
              trailingText!,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.inkMuted,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.brand,
                minimumSize: const Size(44, 44),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spaceXs,
                ),
              ),
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}
