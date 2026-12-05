import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Round profile button with the restaurant's initials.
class AppAvatarButton extends StatelessWidget {
  const AppAvatarButton({
    required this.initials,
    required this.onPressed,
    super.key,
  });

  final String initials;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Profile',
      excludeSemantics: true,
      child: Material(
        color: AppColors.brandSoft,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: Text(
                initials,
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.brandDeep,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
