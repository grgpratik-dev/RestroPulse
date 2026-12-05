import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/core/shared/widgets/app_dish_thumb.dart';

/// "Best seller" / "Most profitable": the dish's photo (or tile) with a dark
/// caption band carrying the label, name and number.
class MenuHighlightCard extends StatelessWidget {
  const MenuHighlightCard({
    required this.eyebrow,
    required this.eyebrowColor,
    required this.name,
    required this.value,
    required this.imageUrl,
    this.onTap,
    super.key,
  });

  final String eyebrow;
  final Color eyebrowColor;
  final String name;
  final String value;
  final String? imageUrl;
  final VoidCallback? onTap;

  static const double height = 156;

  @override
  Widget build(BuildContext context) {
    final hasPhoto = imageUrl != null && imageUrl!.isNotEmpty;
    return Semantics(
      button: onTap != null,
      label: '$eyebrow: $name, $value',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: SizedBox(
            height: height,
            child: hasPhoto ? _photo() : _plain(),
          ),
        ),
      ),
    );
  }

  /// No photo yet: a solid deep-green card, so a placeholder never shows
  /// through the label.
  Widget _plain() {
    return ColoredBox(
      color: AppColors.brandDeep,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.spaceSm + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: const AppIcon(
                AppIcons.navMenu,
                size: 20,
                color: AppColors.white,
              ),
            ),
            const Spacer(),
            ..._label(),
          ],
        ),
      ),
    );
  }

  List<Widget> _label() => [
    Text(
      eyebrow.toUpperCase(),
      style: AppTypography.eyebrow.copyWith(color: eyebrowColor),
    ),
    Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTypography.titleSmall.copyWith(color: AppColors.white),
    ),
    Text(
      value,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTypography.bodySmall.copyWith(
        color: AppColors.onBrandMuted,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    ),
  ];

  Widget _photo() {
    return Stack(
      fit: StackFit.expand,
      children: [
        LayoutBuilder(
          builder: (context, constraints) => AppDishThumb(
            imageUrl: imageUrl,
            size: constraints.maxWidth,
            radius: 0,
          ),
        ),
        Positioned(
          left: AppSpacing.spaceXs,
          right: AppSpacing.spaceXs,
          bottom: AppSpacing.spaceXs,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.ink.withValues(alpha: 0.82),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceSm - 1,
                vertical: AppSpacing.spaceXs + 1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: _label(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
