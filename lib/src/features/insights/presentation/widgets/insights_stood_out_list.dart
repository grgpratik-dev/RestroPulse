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
import 'package:restropulse/src/features/insights/domain/entities/insights_overview.dart';

/// A few plain sentences about what led the period: the top dish, the
/// leading channel, and spending when it moved a lot.
class InsightsStoodOutList extends StatelessWidget {
  const InsightsStoodOutList({
    required this.overview,
    required this.drivers,
    required this.onOpenMenu,
    required this.onOpenSales,
    super.key,
  });

  final InsightsOverview overview;
  final InsightsDrivers drivers;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenSales;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    String money(num value) => context.money(amount.format(value.round()));
    final rows = <Widget>[];

    final dish = drivers.topDishName;
    final dishRevenue = drivers.topDishRevenue;
    if (dish != null && dishRevenue != null && overview.revenue > 0) {
      final share = (dishRevenue / overview.revenue * 100).clamp(0, 100);
      rows.add(
        _Row(
          key: const ValueKey('insight-top-dish'),
          icon: AppIcons.navMenu,
          lead: '$dish was your best seller.',
          detail:
              'It brought ${money(dishRevenue)}, about ${share.round()}% '
              'of sales.',
          onTap: onOpenMenu,
        ),
      );
    }

    final channel = drivers.leadingChannel;
    final channelShare = drivers.leadingChannelSharePercent;
    if (channel != null && channelShare != null) {
      rows.add(
        _Row(
          key: const ValueKey('insight-channel'),
          icon: AppIcons.navSales,
          lead: '${channel.label} made ${channelShare.round()}% of sales.',
          detail: channelShare >= 99.5
              ? 'All orders came through ${channel.label.toLowerCase()}.'
              : 'Compare channels on Sales.',
          onTap: onOpenSales,
        ),
      );
    }

    if (overview.revenue > 0 && overview.expenses > 0) {
      final share = overview.expenses / overview.revenue * 100;
      rows.add(
        _Row(
          key: const ValueKey('insight-expenses'),
          icon: AppIcons.navCosts,
          lead: 'Expenses were ${share.round()}% of sales.',
          detail: '${money(overview.expenses)} on bills, wages and stock.',
        ),
      );
    }

    if (rows.isEmpty) return const SizedBox.shrink();
    return AppSurfaceCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spaceMd - 2,
        vertical: AppSpacing.space2xs,
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.border),
            rows[i],
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.lead,
    required this.detail,
    this.onTap,
    super.key,
  });

  final AppIconData icon;
  final String lead;
  final String detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceSm),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.brandSoft,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: AppIcon(icon, size: 20, color: AppColors.brand),
            ),
            const SizedBox(width: AppSpacing.spaceSm),
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: '$lead ',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                  children: [
                    TextSpan(
                      text: detail,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.inkMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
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
      ),
    );
  }
}
