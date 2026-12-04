import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// An SVG icon that behaves like Flutter's [Icon]: it takes its colour and
/// size from the surrounding [IconTheme] unless given its own.
///
/// Buttons pass their foreground colour to their icon through [IconTheme], so
/// use this for `FilledButton.icon` / `OutlinedButton.icon` / `TextButton.icon`
/// icons. A bare `SvgPicture.asset` ignores that and keeps the file's own
/// (dark) colour, which disappears on a filled green button.
class AppSvgIcon extends StatelessWidget {
  const AppSvgIcon(this.asset, {this.size, this.color, super.key});

  /// Path from `AppIcons`.
  final String asset;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 24;
    final resolvedColor = color ?? iconTheme.color;
    return SvgPicture.asset(
      asset,
      width: resolvedSize,
      height: resolvedSize,
      colorFilter: resolvedColor == null
          ? null
          : ColorFilter.mode(resolvedColor, BlendMode.srcIn),
    );
  }
}
