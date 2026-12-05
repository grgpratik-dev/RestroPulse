import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_avatar.dart';

/// Top of Profile, straight on the page (no card): the restaurant's logo,
/// name and address, centred, with the signed-in role and currency as two
/// small chips. Owners get a pencil badge on the logo to edit it.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.restaurantName,
    required this.initials,
    required this.role,
    this.logoUrl,
    this.address,
    this.currency,
    this.onEdit,
    super.key,
  });

  final String restaurantName;

  /// The restaurant's initials, shown until it has a logo.
  final String initials;
  final String? logoUrl;
  final String? address;

  /// "Owner" or "Viewer".
  final String role;
  final String? currency;

  /// Owners only.
  final VoidCallback? onEdit;

  static const _logoSize = 92.0;

  @override
  Widget build(BuildContext context) {
    final place = address?.trim() ?? '';
    return Column(
      children: [
        GestureDetector(
          onTap: onEdit,
          child: SizedBox(
            width: _logoSize + 8,
            height: _logoSize + 8,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ProfileAvatar(
                  initials: initials,
                  imageUrl: logoUrl,
                  size: _logoSize,
                ),
                if (onEdit != null)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Semantics(
                      button: true,
                      label: 'Edit restaurant',
                      child: Container(
                        key: const ValueKey('profile-edit-button'),
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.brand,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.page, width: 3),
                        ),
                        child: const AppIcon(
                          AppIcons.edit_outlined,
                          size: 16,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.spaceSm),
        Text(
          restaurantName,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.headlineSmall.copyWith(
            color: AppColors.ink,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (place.isNotEmpty) ...[
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(
                AppIcons.location_on_outlined,
                size: 15,
                color: AppColors.inkMuted,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  place,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.spaceSm),
        Wrap(
          spacing: 6,
          alignment: WrapAlignment.center,
          children: [
            _chip(role, AppColors.saffronSoft, AppColors.saffronInk),
            if (currency != null)
              _chip(currency!, AppColors.surfaceMuted, AppColors.inkSecondary),
          ],
        ),
      ],
    );
  }

  static Widget _chip(String label, Color background, Color foreground) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Text(
          label,
          style: AppTypography.labelMedium.copyWith(
            color: foreground,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}
