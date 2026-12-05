import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_pill_button.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Top of every main tab (DESIGN.md): the title on the left and an optional
/// primary pill action on the right. Profile is its own tab, so there is no
/// avatar here.
class AppScreenHeader extends StatelessWidget {
  const AppScreenHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;

  /// Shown only when both are set (Owner only; hide it for Viewers).
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.spaceMdLg,
        MediaQuery.paddingOf(context).top + AppSpacing.spaceSm,
        AppSpacing.spaceMdLg,
        AppSpacing.spaceXs,
      ),
      child: ConstrainedBox(
        // Same height with or without the action, so tabs line up.
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: AppTypography.headlineLarge.copyWith(
                    color: AppColors.ink,
                  ),
                ),
              ),
            ),
            if (actionLabel != null && onAction != null)
              AppPillButton(
                label: actionLabel!,
                icon: AppIcons.navAdd,
                onPressed: onAction!,
              ),
          ],
        ),
      ),
    );
  }
}
