import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/entities/sales_overview.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

/// "How people ordered": one stacked bar of channel shares and a legend
/// with each channel's share and amount.
class SalesChannelSplit extends StatelessWidget {
  const SalesChannelSplit({required this.channels, super.key});

  final List<ChannelSales> channels;

  static Color colorOf(OrderChannel channel) => switch (channel) {
    OrderChannel.dineIn => AppColors.brand,
    OrderChannel.takeaway => AppColors.brandLight,
    OrderChannel.delivery => AppColors.saffron,
  };

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final byChannel = {
      for (final channel in OrderChannel.values)
        channel: channels
            .where((entry) => entry.channel == channel)
            .firstOrNull,
    };
    final shares = {
      for (final channel in OrderChannel.values)
        channel: (byChannel[channel]?.sharePercent ?? 0).round(),
    };

    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceMd + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'How people ordered',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.spaceSm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: SizedBox(
              height: 12,
              child: Row(
                children: [
                  for (final channel in OrderChannel.values)
                    if (shares[channel]! > 0)
                      Expanded(
                        flex: shares[channel]!,
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 1.5),
                          color: colorOf(channel),
                        ),
                      ),
                  if (shares.values.every((share) => share == 0))
                    const Expanded(
                      child: ColoredBox(color: AppColors.surfaceMuted),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.spaceSm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final channel in OrderChannel.values)
                Expanded(
                  child: Semantics(
                    label:
                        '${channel.label}: ${shares[channel]} percent, '
                        '${context.money(amount.format(byChannel[channel]?.totalSales ?? 0))}',
                    excludeSemantics: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: colorOf(channel),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.space2xs + 1),
                            Flexible(
                              child: Text(
                                channel.label,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.bodySmall.copyWith(
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${shares[channel]}%',
                          style: AppTypography.metricSmall.copyWith(
                            color: AppColors.ink,
                          ),
                        ),
                        Text(
                          context.money(
                            amount.format(byChannel[channel]?.totalSales ?? 0),
                          ),
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.inkMuted,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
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
