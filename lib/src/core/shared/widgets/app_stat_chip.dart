import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Meaning of an [AppStatChip].
enum AppStatTone { positive, negative, watch, neutral }

/// Small rounded chip for changes and states ("↑ 12%", "Watch").
class AppStatChip extends StatelessWidget {
  const AppStatChip({
    required this.label,
    this.tone = AppStatTone.neutral,
    super.key,
  });

  final String label;
  final AppStatTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (tone) {
      AppStatTone.positive => (AppColors.brandSoft, AppColors.brandDeep),
      AppStatTone.negative => (AppColors.chilliSoft, AppColors.chilliInk),
      AppStatTone.watch => (AppColors.saffronSoft, AppColors.saffronInk),
      AppStatTone.neutral => (AppColors.surfaceMuted, AppColors.inkSecondary),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.full)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceXs + 2,
          vertical: AppSpacing.space2xs,
        ),
        child: Text(
          label,
          style: AppTypography.labelMedium.copyWith(
            color: foreground,
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}
