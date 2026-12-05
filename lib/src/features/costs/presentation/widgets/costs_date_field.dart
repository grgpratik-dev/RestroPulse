import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// The day a cost happened. Opens a date picker up to [today] (the
/// restaurant's date); costs cannot be in the future.
class CostsDateField extends StatelessWidget {
  const CostsDateField({
    required this.value,
    required this.today,
    required this.onChanged,
    this.enabled = true,
    super.key,
  });

  final DateTime value;
  final DateTime today;
  final ValueChanged<DateTime> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final isToday = DateUtils.isSameDay(value, today);
    final label = DateFormat('EEE d MMM y').format(value);
    return Semantics(
      button: true,
      label: 'Date, $label',
      excludeSemantics: true,
      child: InkWell(
        key: const ValueKey('costs-date-field'),
        onTap: enabled ? () => _pick(context) : null,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spaceSm + 2,
            vertical: AppSpacing.spaceSm,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(
            children: [
              const AppIcon(
                AppIcons.calendar_today_outlined,
                size: 20,
                color: AppColors.brand,
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Date',
                      style: AppTypography.labelMedium.copyWith(
                        color: AppColors.inkMuted,
                      ),
                    ),
                    Text(
                      isToday ? 'Today · $label' : label,
                      style: AppTypography.bodyLarge.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              const AppIcon(
                AppIcons.keyboard_arrow_down_rounded,
                size: 22,
                color: AppColors.inkMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: value.isAfter(today) ? today : value,
      firstDate: DateTime(2025),
      lastDate: today,
    );
    if (picked != null) onChanged(picked);
  }
}
