import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';

/// The full-width pill save button under a Profile form.
class ProfileSaveBar extends StatelessWidget {
  const ProfileSaveBar({
    required this.label,
    required this.saving,
    required this.onSave,
    super.key,
  });

  final String label;
  final bool saving;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.spaceMd,
        AppSpacing.spaceXs,
        AppSpacing.spaceMd,
        AppSpacing.spaceMd,
      ),
      child: SizedBox(
        height: 52,
        child: FilledButton(
          key: const ValueKey('profile-save-button'),
          onPressed: saving ? null : onSave,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.brand,
            shape: const StadiumBorder(),
          ),
          child: saving
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.white,
                  ),
                )
              : Text(label),
        ),
      ),
    );
  }
}
