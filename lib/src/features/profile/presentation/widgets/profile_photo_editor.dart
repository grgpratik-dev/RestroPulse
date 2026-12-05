import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_avatar.dart';

/// The current photo (or initials) with a button to change it, and a
/// spinner while one uploads.
class ProfilePhotoEditor extends StatelessWidget {
  const ProfilePhotoEditor({
    required this.initials,
    required this.label,
    required this.onChange,
    required this.uploading,
    this.imageUrl,
    super.key,
  });

  final String initials;
  final String? imageUrl;
  final String label;
  final VoidCallback? onChange;
  final bool uploading;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            ProfileAvatar(initials: initials, imageUrl: imageUrl, size: 96),
            if (uploading)
              const ClipOval(
                child: SizedBox.square(
                  dimension: 96,
                  child: ColoredBox(
                    color: Color(0x66000000),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.white),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.spaceXs),
        TextButton.icon(
          key: const ValueKey('profile-change-photo-button'),
          onPressed: uploading ? null : onChange,
          style: TextButton.styleFrom(foregroundColor: AppColors.brand),
          icon: const AppIcon(
            AppIcons.camera_alt_outlined,
            size: 18,
            color: AppColors.brand,
          ),
          label: Text(label, style: AppTypography.labelLarge),
        ),
      ],
    );
  }
}
