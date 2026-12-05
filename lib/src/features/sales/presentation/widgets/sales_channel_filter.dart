import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill_row.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

/// All · Dine-in · Takeaway · Delivery pills for the order list.
class SalesChannelFilter extends StatelessWidget {
  const SalesChannelFilter({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  /// Null means all channels.
  final OrderChannel? selected;
  final ValueChanged<OrderChannel?> onSelected;

  @override
  Widget build(BuildContext context) {
    return AppChoicePillRow<OrderChannel?>(
      options: [null, ...OrderChannel.values],
      selected: selected,
      labelOf: (channel) => channel?.label ?? 'All',
      onSelected: onSelected,
      keyPrefix: 'channel-filter',
    );
  }
}
