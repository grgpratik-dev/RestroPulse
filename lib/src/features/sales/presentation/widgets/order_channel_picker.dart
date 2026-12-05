import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_icon.dart';

/// Three large tiles for Dine-in, Takeaway and Delivery. The selected one is
/// deep green.
class OrderChannelPicker extends StatelessWidget {
  const OrderChannelPicker({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final OrderChannel selected;
  final ValueChanged<OrderChannel> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final channel in OrderChannel.values) ...[
          if (channel != OrderChannel.values.first)
            const SizedBox(width: AppSpacing.spaceXs),
          Expanded(
            child: _ChannelTile(
              channel: channel,
              selected: channel == selected,
              onTap: () => onSelected(channel),
            ),
          ),
        ],
      ],
    );
  }
}

class _ChannelTile extends StatelessWidget {
  const _ChannelTile({
    required this.channel,
    required this.selected,
    required this.onTap,
  });

  final OrderChannel channel;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? AppColors.white : AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      label: channel.label,
      excludeSemantics: true,
      child: Material(
        key: ValueKey('channel-${channel.name}'),
        color: selected ? AppColors.brandDeep : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: SizedBox(
            height: 72,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OrderChannelIcon(channel: channel, size: 24, color: foreground),
                const SizedBox(height: AppSpacing.space2xs + 2),
                Text(
                  channel.label,
                  style: AppTypography.labelLarge.copyWith(color: foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
