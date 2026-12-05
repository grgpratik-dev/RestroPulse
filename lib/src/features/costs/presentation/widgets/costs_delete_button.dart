import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Centred chilli "Delete …" at the foot of a details screen.
class CostsDeleteButton extends StatelessWidget {
  const CostsDeleteButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton.icon(
        key: const ValueKey('costs-delete-button'),
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.chilliInk,
          minimumSize: const Size(44, 44),
        ),
        icon: const AppIcon(
          AppIcons.delete_outline_rounded,
          size: 20,
          color: AppColors.chilliInk,
        ),
        label: Text(
          label,
          style: AppTypography.labelLarge.copyWith(color: AppColors.chilliInk),
        ),
      ),
    );
  }
}
