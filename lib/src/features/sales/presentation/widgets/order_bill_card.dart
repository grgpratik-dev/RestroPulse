import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

/// The order as a bill: each dish with its quantity and price, a dashed
/// rule, then subtotal, discount and total.
class OrderBillCard extends StatelessWidget {
  const OrderBillCard({required this.order, super.key});

  final SalesOrder order;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    String money(num value) => context.money(amount.format(value));
    return AppSurfaceCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceMd + 2,
        AppSpacing.spaceMd,
        AppSpacing.spaceMd + 2,
        AppSpacing.spaceMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Bill',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceXs),
          for (final item in order.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceXs),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.brandSoft,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      '${item.quantity}×',
                      style: AppTypography.labelLarge.copyWith(
                        color: AppColors.brandDeep,
                        fontWeight: FontWeight.w800,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.spaceSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: AppTypography.titleSmall.copyWith(
                            color: AppColors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${money(item.unitPrice)} each',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.inkMuted,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    money(item.lineTotal),
                    style: AppTypography.labelLarge.copyWith(
                      color: AppColors.ink,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.spaceSm),
            child: _DashedRule(),
          ),
          _Row(label: 'Subtotal', value: money(order.subtotal)),
          if (order.discount > 0)
            _Row(
              label: 'Discount',
              value: '−${money(order.discount)}',
              valueColor: AppColors.chilliInk,
            ),
          const SizedBox(height: AppSpacing.space2xs),
          _Row(label: 'Total', value: money(order.total), strong: true),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    this.strong = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool strong;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final style = strong
        ? AppTypography.titleMedium.copyWith(
            color: AppColors.ink,
            fontWeight: FontWeight.w800,
          )
        : AppTypography.bodyMedium.copyWith(color: AppColors.inkSecondary);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(
            value,
            style: style.copyWith(
              color: valueColor ?? AppColors.ink,
              fontWeight: strong ? FontWeight.w800 : FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

/// A dashed hairline, like the tear line on a printed bill.
class _DashedRule extends StatelessWidget {
  const _DashedRule();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const dash = 6.0;
        const gap = 4.0;
        final count = (constraints.maxWidth / (dash + gap)).floor();
        return Row(
          children: [
            for (var i = 0; i < count; i++) ...[
              Container(width: dash, height: 1, color: AppColors.border),
              if (i < count - 1) const SizedBox(width: gap),
            ],
          ],
        );
      },
    );
  }
}
