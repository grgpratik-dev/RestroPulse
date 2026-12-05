import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// A logo or profile photo by its link, always a circle (the app's rule
/// for logos and people), or [initials] on a soft green circle when there
/// is none (or it fails to load).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    required this.initials,
    required this.size,
    this.imageUrl,
    this.onDark = false,
    super.key,
  });

  final String initials;
  final String? imageUrl;
  final double size;

  /// On the deep-green card the placeholder is light.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    final placeholder = ColoredBox(
      color: onDark ? AppColors.white : AppColors.brandSoft,
      child: Center(
        child: Text(
          initials.isEmpty ? '?' : initials,
          style: AppTypography.titleLarge.copyWith(
            color: AppColors.brand,
            fontWeight: FontWeight.w800,
            fontSize: size * 0.34,
          ),
        ),
      ),
    );
    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: url == null
            ? placeholder
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
