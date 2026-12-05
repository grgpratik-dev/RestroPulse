import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/insights/domain/entities/pulse_snapshot.dart';

/// Where tapping an alert takes the owner.
enum InsightsAlertTarget { menu, sales, wastage, costs }

/// The one alert worth a look today, in words, or an all-clear note.
class InsightsAlertCard extends StatelessWidget {
  const InsightsAlertCard({
    required this.alert,
    required this.onOpen,
    super.key,
  });

  final PulseAlert? alert;
  final ValueChanged<InsightsAlertTarget> onOpen;

  @override
  Widget build(BuildContext context) {
    final alert = this.alert;
    if (alert == null) {
      return const _AlertRow(
        icon: AppIcons.check_circle_outline_rounded,
        background: AppColors.brandSoft,
        foreground: AppColors.brand,
        title: 'Nothing needs attention today',
        message: 'Sales, food cost and wastage look fine so far.',
      );
    }
    final value = alert.value;
    String percent() => value == null ? '' : '${value.toStringAsFixed(0)}%';
    final (icon, title, message, target, urgent) = switch (alert.code) {
      PulseAlertCode.missingCostData => (
        AppIcons.calculate_outlined,
        'Some dishes sold today have no cost',
        'Add their cost on Menu to see profit and food cost.',
        InsightsAlertTarget.menu,
        false,
      ),
      PulseAlertCode.negativeProfit => (
        AppIcons.trending_down_rounded,
        'Today is running at a loss',
        'Costs so far are ${value == null ? 'above' : context.money(NumberFormat.decimalPattern().format(value.abs().round()))} more than sales.',
        InsightsAlertTarget.costs,
        true,
      ),
      PulseAlertCode.highFoodCost => (
        AppIcons.warning_amber_rounded,
        'Food cost hit ${percent()} today',
        'Above 40% eats most of the margin. Check prices on Menu.',
        InsightsAlertTarget.menu,
        true,
      ),
      PulseAlertCode.highWastage => (
        AppIcons.delete_sweep_outlined,
        'Wastage is ${percent()} of sales today',
        'More than 5% is worth a look. See what was thrown away.',
        InsightsAlertTarget.wastage,
        true,
      ),
      PulseAlertCode.salesDecline => (
        AppIcons.trending_down_rounded,
        'Sales are down ${value == null ? '' : '${value.abs().toStringAsFixed(0)}% '}on yesterday',
        'Compare channels and dishes on Sales.',
        InsightsAlertTarget.sales,
        true,
      ),
      PulseAlertCode.foodCostWarning => (
        AppIcons.lightbulb_outline_rounded,
        'Food cost is ${percent()} today',
        'Most restaurants aim for under 28–30%. Your dish margins are on Menu.',
        InsightsAlertTarget.menu,
        false,
      ),
    };
    return _AlertRow(
      icon: icon,
      background: urgent ? AppColors.chilliSoft : AppColors.saffronSoft,
      foreground: urgent ? AppColors.chilliInk : AppColors.saffronInk,
      title: title,
      message: message,
      onTap: () => onOpen(target),
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.title,
    required this.message,
    this.onTap,
  });

  final AppIconData icon;
  final Color background;
  final Color foreground;
  final String title;
  final String message;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      key: const ValueKey('insights-alert-card'),
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.spaceSm + 2),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: AppIcon(icon, size: 20, color: foreground),
          ),
          const SizedBox(width: AppSpacing.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.titleSmall.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            const AppIcon(
              AppIcons.chevron_right_rounded,
              size: 20,
              color: AppColors.inkMuted,
            ),
        ],
      ),
    );
  }
}
