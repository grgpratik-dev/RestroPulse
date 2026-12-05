import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// A small selectable pill (filters, categories). Selected is an ink pill,
/// like the period control; resting is white with a hairline.
class AppChoicePill extends StatelessWidget {
  const AppChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: selected ? AppColors.ink : AppColors.surface,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? AppColors.ink : AppColors.border),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36, minWidth: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceSm + 2,
              ),
              child: Center(
                widthFactor: 1,
                child: Text(
                  label,
                  style: AppTypography.labelLarge.copyWith(
                    fontSize: 13,
                    color: selected ? AppColors.white : AppColors.inkSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
