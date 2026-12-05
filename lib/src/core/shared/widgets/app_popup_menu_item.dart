import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// A row in a ⋯ menu: icon and label, chilli when [destructive], muted
/// when disabled. The menu's card comes from `popupMenuTheme`.
PopupMenuItem<T> appPopupMenuItem<T>({
  required T value,
  required String label,
  required AppIconData icon,
  bool destructive = false,
  bool enabled = true,
}) {
  final color = !enabled
      ? AppColors.inkMuted
      : destructive
      ? AppColors.chilliInk
      : AppColors.ink;
  return PopupMenuItem<T>(
    value: value,
    enabled: enabled,
    height: 48,
    child: Row(
      children: [
        AppIcon(icon, size: 20, color: color),
        const SizedBox(width: AppSpacing.spaceSm),
        Flexible(
          child: Text(
            label,
            style: AppTypography.labelLarge.copyWith(color: color),
          ),
        ),
      ],
    ),
  );
}
