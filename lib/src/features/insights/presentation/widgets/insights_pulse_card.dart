import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';

/// The Pulse score (0–100, last 7 days) in a ring, its health and change,
/// and three signals behind it.
class InsightsPulseCard extends StatelessWidget {
  const InsightsPulseCard({required this.snapshot, super.key});

  final PulseSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final score = snapshot.pulseScore;
    final change = snapshot.pulseChange;
    return AppSurfaceCard(
      key: const ValueKey('insights-pulse-card'),
      padding: const EdgeInsets.all(AppSpacing.spaceMd),
      child: Row(
        children: [
          _PulseRing(score: score),
          const SizedBox(width: AppSpacing.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: Text(
                        'Pulse · ${snapshot.pulseHealth.label}',
                        style: AppTypography.titleMedium.copyWith(
                          color: AppColors.ink,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (change != null && change != 0)
                      Text(
                        '${change > 0 ? '↑' : '↓'} ${change.abs()} this week',
                        style: AppTypography.labelMedium.copyWith(
                          color: change > 0
                              ? AppColors.brand
                              : AppColors.chilliInk,
                        ),
                      ),
                  ],
                ),
                Text(
                  'Health score for the last 7 days',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceXs),
                if (score == null)
                  Text(
                    switch (snapshot.pulseDataStatus) {
                      PulseDataStatus.missingCostData =>
                        'Add a cost to every dish you sell to get a score.',
                      _ => 'Record a few days of sales to get a score.',
                    },
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  )
                else
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _salesSignal(snapshot.salesStatus),
                      _foodCostSignal(snapshot.foodCostPercent),
                      _profitSignal(snapshot.profitabilityStatus),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _salesSignal(SalesTrendStatus status) => switch (status) {
    SalesTrendStatus.strong => const _Signal('Sales up', good: true),
    SalesTrendStatus.stable => const _Signal('Sales steady', good: true),
    SalesTrendStatus.soft ||
    SalesTrendStatus.weak => const _Signal('Sales dipped', good: false),
    SalesTrendStatus.neutral => const _Signal('Sales: too early', good: null),
  };

  Widget _foodCostSignal(double? percent) => percent == null
      ? const _Signal('Food cost', good: null)
      : _Signal(
          'Food cost ${percent.round()}%',
          good: percent < 28 ? true : (percent <= 40 ? null : false),
        );

  Widget _profitSignal(ProfitabilityStatus status) => switch (status) {
    ProfitabilityStatus.healthy => const _Signal('Healthy profit', good: true),
    ProfitabilityStatus.moderate => const _Signal('Fair profit', good: true),
    ProfitabilityStatus.low => const _Signal('Thin profit', good: null),
    ProfitabilityStatus.negative => const _Signal('Loss today', good: false),
    ProfitabilityStatus.unknown => const _Signal('Profit unknown', good: null),
  };
}

/// A small chip: green when fine, saffron to watch ([good] null), chilli
/// when it needs attention.
class _Signal extends StatelessWidget {
  const _Signal(this.label, {required this.good});

  final String label;
  final bool? good;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, dot) = switch (good) {
      true => (AppColors.brandSoft, AppColors.brandDeep, AppColors.brand),
      null => (AppColors.saffronSoft, AppColors.saffronInk, AppColors.saffron),
      false => (AppColors.chilliSoft, AppColors.chilliInk, AppColors.chilli),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseRing extends StatelessWidget {
  const _PulseRing({required this.score});

  final int? score;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final value = score;
    return Semantics(
      label: value == null ? 'No Pulse score yet' : 'Pulse score $value of 100',
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: 72,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: const Duration(milliseconds: 1100),
          curve: Curves.easeOutCubic,
          builder: (context, progress, _) => CustomPaint(
            painter: _RingPainter(
              fraction: value == null ? 0 : value / 100 * progress,
            ),
            child: Center(
              child: Text(
                value == null ? '–' : '${(value * progress).round()}',
                style: AppTypography.titleLarge.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.fraction});

  final double fraction;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      paint..color = AppColors.brandSoft,
    );
    if (fraction <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * fraction,
      false,
      paint..color = AppColors.brand,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      oldDelegate.fraction != fraction;
}
