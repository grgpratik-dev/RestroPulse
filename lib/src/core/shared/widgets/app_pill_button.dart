import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Primary pill action ("+ Record"). [tone] picks brand (default) or
/// saffron (on the deep-green hero card).
class AppPillButton extends StatelessWidget {
  const AppPillButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.saffron = false,
    super.key,
  });

  final String label;
  final AppIconData? icon;
  final VoidCallback onPressed;
  final bool saffron;

  @override
  Widget build(BuildContext context) {
    final background = saffron ? AppColors.saffron : AppColors.brand;
    final foreground = saffron ? AppColors.onSaffron : AppColors.white;
    return Material(
      color: background,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  AppIcon(icon!, size: 18, color: foreground, strokeWidth: 2.4),
                  const SizedBox(width: AppSpacing.space2xs + 2),
                ],
                Text(
                  label,
                  style: AppTypography.labelLarge.copyWith(color: foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
