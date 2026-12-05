import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';

/// How far the pulse head travels per cycle, in path lengths. Past 1 the
/// trail slides off the right edge before the next beat starts.
const _travel = 1.35;

/// Share of the trail behind the head, in path lengths.
const _trail = 0.42;

/// The point in a cycle (0–1) where the head reaches the middle of the
/// screen, behind the logo. The logo beats and a ring ripples out here.
const splashBeatAt = 0.5 / _travel;

/// A heartbeat line across the full width with two beats, one either side
/// of the logo. [progress] runs 0–1 per cycle; null draws it still.
class SplashPulsePainter extends CustomPainter {
  SplashPulsePainter({required this.progress, required this.ringRadius})
    : super(repaint: progress);

  final Animation<double>? progress;

  /// Radius the ripple ring starts from (half the logo tile).
  final double ringRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _heartbeat(size);
    final metric = path.computeMetrics().first;

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round
        ..color = AppColors.white.withValues(alpha: 0.12),
    );

    final value = progress?.value;
    if (value == null) {
      canvas.drawPath(
        path,
        _linePaint(AppColors.saffron.withValues(alpha: 0.7)),
      );
      return;
    }

    _paintRipple(canvas, size, value);
    _paintTrail(canvas, size, metric, value);
  }

  void _paintTrail(Canvas canvas, Size size, PathMetric metric, double value) {
    final length = metric.length;
    final head = value * _travel * length;
    final tail = head - _trail * length;
    if (head <= 0 || tail >= length) return;

    final segment = metric.extractPath(
      tail.clamp(0, length),
      head.clamp(0, length),
    );
    final headPoint = metric
        .getTangentForOffset(head.clamp(0, length))!
        .position;
    final tailPoint = metric
        .getTangentForOffset(tail.clamp(0, length))!
        .position;

    canvas.drawPath(
      segment,
      _linePaint(AppColors.saffron)
        ..shader =
            LinearGradient(
              colors: [
                AppColors.saffron.withValues(alpha: 0),
                AppColors.saffron,
              ],
            ).createShader(
              Rect.fromPoints(tailPoint, headPoint + const Offset(1, 0)),
            ),
    );

    if (head <= length) {
      canvas
        ..drawCircle(
          headPoint,
          10,
          Paint()
            ..color = AppColors.saffron.withValues(alpha: 0.45)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
        )
        ..drawCircle(headPoint, 4, Paint()..color = AppColors.white);
    }
  }

  void _paintRipple(Canvas canvas, Size size, double value) {
    const span = 0.3;
    final t = (value - splashBeatAt) / span;
    if (t < 0 || t > 1) return;
    final eased = Curves.easeOutCubic.transform(t);
    canvas.drawCircle(
      size.center(Offset.zero),
      ringRadius + eased * ringRadius * 0.9,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = AppColors.brandLight.withValues(alpha: 0.45 * (1 - t)),
    );
  }

  Paint _linePaint(Color color) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = color;

  /// Flat line with a beat at 20% and 80% of the width.
  Path _heartbeat(Size size) {
    final mid = size.height / 2;
    final amp = size.height * 0.36;
    final unit = size.width * 0.028;
    final path = Path()..moveTo(0, mid);

    void beat(double centre) {
      // P wave, Q dip, tall R spike, deep S, back to the line, T wave.
      final points = <(double, double)>[
        (-4.5, 0),
        (-3.5, -0.14),
        (-2.6, 0),
        (-1.2, 0),
        (-0.7, 0.16),
        (0, -1),
        (0.8, 0.62),
        (1.4, 0),
        (2.6, 0),
        (3.6, -0.22),
        (4.6, 0),
      ];
      for (final (dx, dy) in points) {
        path.lineTo(centre + dx * unit, mid + dy * amp);
      }
    }

    beat(size.width * 0.2);
    beat(size.width * 0.8);
    return path..lineTo(size.width, mid);
  }

  @override
  bool shouldRepaint(SplashPulsePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.ringRadius != ringRadius;
}
