import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// One destination in an [AppBottomNavBar].
class AppBottomNavItem {
  const AppBottomNavItem({required this.label, required this.icon});

  final String label;

  /// Drawn thin when resting and with a heavier stroke when selected: the
  /// free HugeIcons set has no filled style (saas swaps to filled SVGs).
  final AppIconData icon;
}

/// The app's floating pill bottom bar. Same design as saas's
/// `AppBottomNavBar` (spec §50 #14, DESIGN.md "Component conventions").
///
/// The shell's Scaffold uses `extendBody: true`, so content scrolls behind
/// it; screens pad their scroll views by [totalHeight].
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<AppBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  // Deliberately off the spacing scale, as in saas: tuned by eye for how the
  // pill sits above the home indicator and inside the screen edges.
  static const double _barHeight = 68;
  static const double _bottomMargin = 28;
  static const double _sideMargin = 20;
  static const double _innerPadding = 4;

  static const Duration _slideDuration = Duration(milliseconds: 240);

  /// Space the bar and its margin take from the bottom of the screen.
  static const double totalHeight = _barHeight + _bottomMargin;

  /// How far above the bar the fade reaches.
  static const double _fadeHeight = 40;

  @override
  Widget build(BuildContext context) {
    final page = Theme.of(context).scaffoldBackgroundColor;

    // A fade from the page colour sits under the bar, so content dissolves
    // before it reaches it. It paints upward past the bar's bounds (no extra
    // layout height) and ignores touches so content under it still scrolls.
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: -_fadeHeight,
          left: 0,
          right: 0,
          bottom: 0,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    page.withValues(alpha: 0),
                    page.withValues(alpha: 0.92),
                    page,
                  ],
                  stops: const [0, 0.4, 0.8],
                ),
              ),
            ),
          ),
        ),
        _bar(context),
      ],
    );
  }

  Widget _bar(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Container(
      height: _barHeight,
      padding: const EdgeInsets.all(_innerPadding),
      margin: const EdgeInsets.fromLTRB(
        _sideMargin,
        0,
        _sideMargin,
        _bottomMargin,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_barHeight / 2),
        // The bar floats over white cards as often as over the page, so the
        // hairline defines its edge; the two shadows lift it.
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      // One selected pill that slides between items, drawn under them.
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = constraints.maxWidth / items.length;
          return Stack(
            fit: StackFit.expand,
            children: [
              AnimatedPositioned(
                duration: reduceMotion ? Duration.zero : _slideDuration,
                curve: Curves.easeOutCubic,
                left: currentIndex * itemWidth,
                width: itemWidth,
                top: 0,
                bottom: 0,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceMuted,
                    borderRadius: BorderRadius.all(
                      Radius.circular((_barHeight - 2 * _innerPadding) / 2),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < items.length; i++)
                    _NavItem(
                      item: items[i],
                      selected: currentIndex == i,
                      onTap: () => onTap(i),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.inkMuted;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: item.label,
        excludeSemantics: true,
        child: GestureDetector(
          onTap: onTap,
          // Opaque so the whole item is the target: the pill is drawn behind
          // the row, not by each item. No ripple: the slide is the feedback.
          behavior: HitTestBehavior.opaque,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(
                item.icon,
                size: 24,
                color: color,
                strokeWidth: selected ? 2.2 : 1.6,
              ),
              const SizedBox(height: 2),
              Text(
                item.label,
                style: AppTypography.labelSmall.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
