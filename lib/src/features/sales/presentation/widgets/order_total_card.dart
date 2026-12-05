import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_icon.dart';

/// Deep-green hero for one order: channel and items, what was paid, then
/// what the food cost, what the order earned and its margin (from the cost
/// stored with each item when it was sold).
class OrderTotalCard extends StatelessWidget {
  const OrderTotalCard({required this.order, super.key});

  final SalesOrder order;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    String money(num value) => context.money(amount.format(value.round()));
    final cost = order.estimatedFoodCost;
    final earned = order.total - cost;
    final margin = order.total <= 0
        ? null
        : (earned / order.total * 100).round();
    final items =
        '${order.itemCount} ${order.itemCount == 1 ? 'item' : 'items'}';

    return AppSurfaceCard(
      color: AppColors.brandDeep,
      radius: AppRadius.hero,
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.spaceXs,
            runSpacing: AppSpacing.spaceXs,
            children: [
              _Chip(
                icon: OrderChannelIcon(
                  channel: order.channel,
                  size: 16,
                  color: AppColors.white,
                ),
                label: order.channel.label,
              ),
              _Chip(label: items),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Text(
            'Total paid',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.onBrandMuted,
            ),
          ),
          Text(
            money(order.total),
            style: AppTypography.displayLarge.copyWith(
              color: AppColors.white,
              fontSize: 38,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          Row(
            children: [
              Expanded(
                child: _Stat(label: 'Food cost', value: money(cost)),
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              Expanded(
                child: _Stat(
                  label: 'Earned',
                  value: money(earned),
                  valueColor: earned >= 0
                      ? AppColors.saffron
                      : AppColors.chilliSoft,
                ),
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              Expanded(
                child: _Stat(
                  label: 'Margin',
                  value: margin == null ? '—' : '$margin%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, this.icon});

  final String label;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceSm,
          vertical: AppSpacing.space2xs + 2,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: AppSpacing.space2xs + 2),
            ],
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceSm,
          vertical: AppSpacing.spaceXs + 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.onBrandMuted,
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: AppTypography.metricSmall.copyWith(
                  color: valueColor ?? AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
