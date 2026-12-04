import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';

/// Shared primary create action for bottom-navigation feature screens.
class AppAddFloatingActionButton extends StatelessWidget {
  const AppAddFloatingActionButton({
    required this.onPressed,
    required this.tooltip,
    required this.heroTag,
    super.key,
  });

  final VoidCallback onPressed;
  final String tooltip;
  final Object heroTag;

  /// Bottom padding a scrolling screen under this button needs so its last
  /// item can scroll clear of it: the lift above the bottom bar, the button
  /// itself (56) and a gap.
  static const double scrollClearance =
      AppSpacing.space6xl + 56 + AppSpacing.spaceLg;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.space6xl),
      child: FloatingActionButton(
        onPressed: onPressed,
        tooltip: tooltip,
        heroTag: heroTag,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        child: AppIcon(
          AppIcons.add_rounded,
          width: 30,
          height: 30,
          colorFilter: const ColorFilter.mode(
            AppColors.kNeutral100,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
