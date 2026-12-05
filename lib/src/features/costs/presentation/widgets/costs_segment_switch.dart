import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

enum CostsSegment {
  expenses('Expenses'),
  wastage('Wastage');

  const CostsSegment(this.label);

  final String label;
}

/// Expenses | Wastage, a white thumb sliding on a muted track.
class CostsSegmentSwitch extends StatelessWidget {
  const CostsSegmentSwitch({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final CostsSegment selected;
  final ValueChanged<CostsSegment> onSelected;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
    return Container(
      height: 50,
      padding: const EdgeInsets.all(AppSpacing.space2xs),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: duration,
            curve: Curves.easeOutCubic,
            alignment: selected == CostsSegment.expenses
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(21),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.08),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (final segment in CostsSegment.values)
                Expanded(
                  child: Semantics(
                    selected: segment == selected,
                    button: true,
                    child: InkWell(
                      key: ValueKey('costs-segment-${segment.name}'),
                      borderRadius: BorderRadius.circular(21),
                      onTap: () => onSelected(segment),
                      child: Center(
                        child: Text(
                          segment.label,
                          style: AppTypography.labelLarge.copyWith(
                            color: segment == selected
                                ? AppColors.ink
                                : AppColors.inkMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
