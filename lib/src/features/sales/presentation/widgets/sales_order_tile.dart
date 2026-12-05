import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_icon.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/sales_channel_split.dart';

/// One order in a list: channel tile, number and channel, items and time,
/// and the total. The whole row opens the order.
class SalesOrderTile extends StatelessWidget {
  const SalesOrderTile({required this.order, required this.onTap, super.key});

  final SalesOrder order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final items =
        '${order.itemCount} ${order.itemCount == 1 ? 'item' : 'items'}';
    final time = DateFormat.jm().format(order.orderedAt);
    final total = context.money(amount.format(order.total));
    final color = SalesChannelSplit.colorOf(order.channel);

    return Semantics(
      button: true,
      label:
          'Order ${order.orderNumber}, ${order.channel.label}, $items, '
          '$time, $total',
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('order-tile-${order.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceSm - 1),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                alignment: Alignment.center,
                child: OrderChannelIcon(
                  channel: order.channel,
                  size: 20,
                  color: order.channel == OrderChannel.delivery
                      ? AppColors.saffronInk
                      : AppColors.brandDeep,
                ),
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${order.orderNumber} · ${order.channel.label}',
                      style: AppTypography.titleSmall.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        items,
                        time,
                        if (order.discount > 0)
                          '${context.money(amount.format(order.discount))} off',
                      ].join(' · '),
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              Text(
                total,
                style: AppTypography.metricSmall.copyWith(
                  color: AppColors.ink,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
