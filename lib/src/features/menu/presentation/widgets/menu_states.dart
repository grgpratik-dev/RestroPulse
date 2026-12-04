import 'package:flutter/material.dart';

import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

class MenuEmptyState extends StatelessWidget {
  const MenuEmptyState({required this.onAddItem, super.key});

  final VoidCallback? onAddItem;

  @override
  Widget build(BuildContext context) {
    return AppStateMessage(
      icon: AppIcons.menu_book_outlined,
      title: 'Your menu is empty',
      message: onAddItem == null
          ? 'Menu items will appear here after the owner adds them.'
          : 'Add menu items so RestroPulse can track item sales, food cost, and profitability.',
      verticalPadding: AppSpacing.space2xl,
      maxWidth: 320,
      actions: [
        if (onAddItem != null)
          FilledButton(
            onPressed: onAddItem,
            child: const Text('Add Menu Item'),
          ),
      ],
    );
  }
}

class MenuErrorState extends StatelessWidget {
  const MenuErrorState({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppStateMessage(
      icon: AppIcons.cloud_off_rounded,
      title: "Couldn't load your menu",
      message: 'Check your connection and try again.',
      verticalPadding: AppSpacing.space2xl,
      maxWidth: 320,
      actions: [
        FilledButton(onPressed: onRetry, child: const Text('Try Again')),
      ],
    );
  }
}

class MenuLoadingSkeleton extends StatelessWidget {
  const MenuLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(3, (index) => const AppSkeleton(height: 132))
          .expand(
            (widget) => [widget, const SizedBox(height: AppSpacing.spaceSm)],
          )
          .toList(),
    );
  }
}
