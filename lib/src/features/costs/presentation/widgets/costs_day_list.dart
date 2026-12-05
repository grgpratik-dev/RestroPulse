import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// A card of [items], newest first, grouped under a day heading when the
/// period covers more than one day, with a spinner while more load.
class CostsDayList<T> extends StatelessWidget {
  const CostsDayList({
    required this.items,
    required this.dayOf,
    required this.tileOf,
    required this.showDays,
    required this.loadingMore,
    super.key,
  });

  final List<T> items;
  final DateTime Function(T item) dayOf;
  final Widget Function(T item) tileOf;
  final bool showDays;
  final bool loadingMore;

  @override
  Widget build(BuildContext context) {
    final groups = <DateTime, List<T>>{};
    for (final item in items) {
      final at = dayOf(item);
      groups
          .putIfAbsent(DateTime(at.year, at.month, at.day), () => [])
          .add(item);
    }
    return AppSurfaceCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceMd - 2,
        AppSpacing.space2xs,
        AppSpacing.spaceMd - 2,
        AppSpacing.space2xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final entry in groups.entries) ...[
            if (showDays)
              Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.spaceSm,
                  bottom: AppSpacing.space2xs,
                ),
                child: Text(
                  DateFormat('EEEE d MMM').format(entry.key),
                  style: AppTypography.labelMedium.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            for (var i = 0; i < entry.value.length; i++) ...[
              if (i > 0) const Divider(height: 1, color: AppColors.border),
              tileOf(entry.value[i]),
            ],
          ],
          if (loadingMore)
            const Padding(
              padding: EdgeInsets.all(AppSpacing.spaceMd),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
