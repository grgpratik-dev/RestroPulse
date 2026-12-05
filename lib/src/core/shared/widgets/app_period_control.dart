import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// The one period selector (DESIGN.md): Today · 7D · 1M · 3M · 1Y and a
/// calendar button for a custom range. White track; the selected option is
/// an ink pill that slides between options.
class AppPeriodControl extends StatelessWidget {
  const AppPeriodControl({
    required this.selected,
    required this.onSelected,
    required this.onCustom,
    super.key,
  });

  final AppPeriod selected;
  final ValueChanged<AppPeriod> onSelected;

  /// Opens the custom range picker; the caller sets [AppPeriod.custom] once
  /// a range is picked.
  final VoidCallback onCustom;

  static const double _height = 46;
  static const double _padding = 4;

  @override
  Widget build(BuildContext context) {
    const options = [...AppPeriod.presets, AppPeriod.custom];
    final index = options.indexOf(selected);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      label: 'Period',
      container: true,
      child: Container(
        height: _height,
        padding: const EdgeInsets.all(_padding),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.full)),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth / options.length;
            return Stack(
              children: [
                AnimatedPositioned(
                  duration: reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  left: index * width,
                  width: width,
                  top: 0,
                  bottom: 0,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppRadius.full),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (final option in options)
                      Expanded(
                        child: _Option(
                          period: option,
                          selected: option == selected,
                          onTap: option == AppPeriod.custom
                              ? onCustom
                              : () => onSelected(option),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.period,
    required this.selected,
    required this.onTap,
  });

  final AppPeriod period;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.white : AppColors.inkMuted;
    return Semantics(
      button: true,
      selected: selected,
      label: period == AppPeriod.custom ? 'Custom range' : period.label,
      excludeSemantics: true,
      child: GestureDetector(
        key: ValueKey('period-${period.name}'),
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: period == AppPeriod.custom
              ? AppIcon(AppIcons.navCalendar, size: 18, color: color)
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space2xs,
                  ),
                  child: Text(
                    period.label,
                    maxLines: 1,
                    style: AppTypography.labelLarge.copyWith(
                      fontSize: 13,
                      color: color,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
