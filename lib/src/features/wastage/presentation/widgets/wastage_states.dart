import 'package:flutter/material.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

class WastageStateMessage extends StatelessWidget {
  const WastageStateMessage({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.icon = AppIcons.delete_sweep_outlined,
    super.key,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final AppIconData icon;

  @override
  Widget build(BuildContext context) => AppStateMessage(
    icon: icon,
    title: title,
    message: message,
    iconBackgroundColor: AppColors.warningMuted,
    iconColor: AppColors.warning,
    actions: [FilledButton(onPressed: onAction, child: Text(actionLabel))],
  );
}

class WastageLoadingSkeleton extends StatelessWidget {
  const WastageLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final height in [150.0, 300.0, 220.0]) ...[
          AppSkeleton(height: height),
          const SizedBox(height: AppSpacing.spaceMd),
        ],
      ],
    );
  }
}
