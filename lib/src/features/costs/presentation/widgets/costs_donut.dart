import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// One part of a [CostsDonut].
typedef CostsSlice = ({String label, num value, Color color});

/// A ring split by [slices], sweeping in once; the biggest slice's name and
/// share sit in the middle.
class CostsDonut extends StatelessWidget {
  const CostsDonut({
    required this.slices,
    required this.centerTitle,
    required this.centerValue,
    this.size = 132,
    super.key,
  });

  final List<CostsSlice> slices;
  final String centerTitle;
  final String centerValue;
  final double size;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      label:
          'Breakdown: '
          '${slices.map((slice) => slice.label).join(', ')}',
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, progress, child) => CustomPaint(
            painter: _DonutPainter(slices: slices, progress: progress),
            child: child,
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(size * 0.2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    centerTitle,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  ),
                  Text(
                    centerValue,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.titleSmall.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({required this.slices, required this.progress});

  final List<CostsSlice> slices;
  final double progress;

  static const _stroke = 16.0;
  static const _gap = 0.035;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(_stroke / 2);
    final total = slices.fold<num>(0, (sum, slice) => sum + slice.value);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.butt;
    if (total <= 0) {
      canvas.drawArc(
        rect,
        0,
        math.pi * 2,
        false,
        paint..color = AppColors.surfaceMuted,
      );
      return;
    }
    final visible = slices.where((slice) => slice.value > 0).toList();
    final gap = visible.length > 1 ? _gap : 0.0;
    var start = -math.pi / 2;
    final full = math.pi * 2 * progress;
    for (final slice in visible) {
      final sweep = full * (slice.value / total);
      canvas.drawArc(
        rect,
        start + gap / 2,
        math.max(sweep - gap, 0.001),
        false,
        paint..color = slice.color,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.slices != slices;
}
