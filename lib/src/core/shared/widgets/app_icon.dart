import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

/// HugeIcons renderer with the same IconTheme behavior used by Flutter icons.
/// Prefer [color]; [colorFilter] is still applied for older call sites.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    this.size,
    this.width,
    this.height,
    this.color,
    this.colorFilter,
    this.strokeWidth,
    super.key,
  });

  final AppIconData icon;
  final double? size;
  final double? width;
  final double? height;
  final Color? color;
  final ColorFilter? colorFilter;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final resolvedColor = color ?? theme.color;
    final resolvedSize = size ?? theme.size ?? 24;
    final iconSize = width ?? height ?? resolvedSize;

    final glyph = HugeIcon(
      icon: icon,
      color: resolvedColor,
      size: iconSize,
      strokeWidth: strokeWidth,
    );
    // Older call sites tint with a ColorFilter instead of [color]; honour it
    // so they do not fall back to the theme's dark icon colour.
    final filter = colorFilter;
    if (color != null || filter == null) return glyph;
    return ColorFiltered(colorFilter: filter, child: glyph);
  }
}
