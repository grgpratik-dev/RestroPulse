import 'dart:io';

import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';

/// A stored photo's URL, a bundled sample (`assets/`), or a local file.
ImageProvider<Object> dishImageProvider(String path) {
  if (path.startsWith('http')) return NetworkImage(path);
  if (path.startsWith('assets/')) return AssetImage(path);
  return FileImage(File(path));
}

/// A dish's photo, or a soft green tile with a dish icon when it has none
/// (or while it loads).
class AppDishThumb extends StatelessWidget {
  const AppDishThumb({
    required this.imageUrl,
    required this.size,
    required this.radius,
    this.height,
    super.key,
  });

  /// A web URL (stored photo), a bundled `assets/` path, or null.
  final String? imageUrl;

  /// Width, and height too unless [height] is set.
  final double size;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final path = imageUrl;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: height ?? size,
        child: path == null || path.isEmpty
            ? _Placeholder(size: size)
            : Image(
                image: dishImageProvider(path),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _Placeholder(size: size),
              ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.brandSoft,
      child: Center(
        child: AppIcon(
          AppIcons.navMenu,
          size: size * 0.42,
          color: AppColors.brand,
        ),
      ),
    );
  }
}
