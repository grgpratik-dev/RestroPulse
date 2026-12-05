import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_dish_thumb.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// The dish photo in the form, kept small like everywhere else a dish
/// photo shows: a square of the new photo ([newBytes]) or the current one
/// ([currentUrl]) beside "Change" and "Remove", or an "Add a photo" row.
/// A spinner covers the square while a picked photo is being prepared.
class MenuDishPhotoField extends StatelessWidget {
  const MenuDishPhotoField({
    required this.onPick,
    required this.onRemove,
    required this.preparing,
    this.newBytes,
    this.currentUrl,
    this.enabled = true,
    super.key,
  });

  /// The new photo's thumbnail.
  final Uint8List? newBytes;

  /// The saved photo's thumbnail link.
  final String? currentUrl;
  final bool preparing;
  final bool enabled;
  final VoidCallback onPick;
  final VoidCallback onRemove;

  static const _size = 88.0;

  @override
  Widget build(BuildContext context) {
    final bytes = newBytes;
    final url = currentUrl;
    final hasPhoto = bytes != null || url != null;
    final canAct = enabled && !preparing;
    final Widget preview = bytes != null
        ? Image.memory(bytes, fit: BoxFit.cover)
        : url != null
        ? Image(
            image: dishImageProvider(url),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const _EmptySquare(),
          )
        : const _EmptySquare();

    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceSm),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: hasPhoto ? 'Change dish photo' : 'Add a dish photo',
            excludeSemantics: true,
            child: GestureDetector(
              key: const ValueKey('dish-photo-field'),
              onTap: canAct ? onPick : null,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                child: SizedBox.square(
                  dimension: _size,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      preview,
                      if (preparing)
                        const ColoredBox(
                          color: Color(0x66000000),
                          child: Center(
                            child: SizedBox.square(
                              dimension: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasPhoto ? 'Dish photo' : 'Add a photo',
                  style: AppTypography.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                if (!hasPhoto)
                  Text(
                    'Dishes with photos are easier to spot',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  )
                else
                  Wrap(
                    spacing: AppSpacing.spaceXs,
                    children: [
                      _Action(
                        label: 'Change',
                        icon: AppIcons.camera_alt_outlined,
                        color: AppColors.brand,
                        onTap: canAct ? onPick : null,
                      ),
                      _Action(
                        key: const ValueKey('dish-photo-remove'),
                        label: 'Remove',
                        icon: AppIcons.delete_outline_rounded,
                        color: AppColors.chilliInk,
                        onTap: canAct ? onRemove : null,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String label;
  final AppIconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceXs),
        visualDensity: VisualDensity.compact,
      ),
      icon: AppIcon(icon, size: 18, color: color),
      label: Text(label),
    );
  }
}

class _EmptySquare extends StatelessWidget {
  const _EmptySquare();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.brandSoft,
      child: Center(
        child: AppIcon(
          AppIcons.camera_alt_outlined,
          size: 28,
          color: AppColors.brand,
        ),
      ),
    );
  }
}
