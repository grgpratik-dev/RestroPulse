import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Asks the owner to confirm something (DESIGN.md): a soft icon tile, the
/// question, one line of what happens, then full-width pill buttons with
/// the action on top and Cancel under it. [isDestructive] turns the action
/// and icon chilli. Pops `true` on confirm and `false` on cancel unless
/// [onConfirm] / [onCancel] are given.
class AppConfirmationDialog extends StatelessWidget {
  const AppConfirmationDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.cancelLabel = 'Cancel',
    this.showCancelButton = true,
    this.icon = AppIcons.help_outline_rounded,
    this.isDestructive = false,
    this.confirmButtonKey,
    this.onConfirm,
    this.onCancel,
    super.key,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;
  final bool showCancelButton;
  final AppIconData icon;
  final bool isDestructive;
  final Key? confirmButtonKey;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final (tile, accent, action) = isDestructive
        ? (AppColors.chilliSoft, AppColors.chilliInk, AppColors.chilliInk)
        : (AppColors.brandSoft, AppColors.brand, AppColors.brand);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spaceLg,
        vertical: AppSpacing.spaceLg,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceLg,
            AppSpacing.spaceLg,
            AppSpacing.spaceLg,
            AppSpacing.spaceMd,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                child: Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tile,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: AppIcon(icon, size: 26, color: accent),
                ),
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTypography.titleLarge.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.space2xs + 2),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.inkMuted,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceLg),
              SizedBox(
                height: 52,
                child: FilledButton(
                  key: confirmButtonKey,
                  onPressed: onConfirm ?? () => Navigator.of(context).pop(true),
                  style: FilledButton.styleFrom(
                    backgroundColor: action,
                    foregroundColor: AppColors.white,
                    shape: const StadiumBorder(),
                    textStyle: AppTypography.labelLarge,
                  ),
                  child: Text(confirmLabel),
                ),
              ),
              if (showCancelButton) ...[
                const SizedBox(height: AppSpacing.space2xs),
                SizedBox(
                  height: 48,
                  child: TextButton(
                    onPressed:
                        onCancel ?? () => Navigator.of(context).pop(false),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.inkSecondary,
                      shape: const StadiumBorder(),
                      textStyle: AppTypography.labelLarge,
                    ),
                    child: Text(cancelLabel),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
