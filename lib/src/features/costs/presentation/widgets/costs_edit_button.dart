import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';

/// "Edit" pill in a details header.
class CostsEditButton extends StatelessWidget {
  const CostsEditButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      key: const ValueKey('costs-edit-button'),
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.brand,
        backgroundColor: AppColors.surface,
        shape: const StadiumBorder(),
        minimumSize: const Size(44, 44),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      ),
      child: const Text('Edit'),
    );
  }
}
