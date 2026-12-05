import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// The chilli "Log out" pill at the foot of Profile.
class LogoutTile extends StatelessWidget {
  const LogoutTile({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.chilliSoft,
      shape: const StadiumBorder(),
      child: InkWell(
        key: const ValueKey('profile-logout-button'),
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceMd),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(
                AppIcons.logout_rounded,
                size: 20,
                color: AppColors.chilliInk,
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              Text(
                'Log out',
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.chilliInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
