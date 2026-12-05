import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';

import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

AppIconData orderChannelIconAsset(OrderChannel channel) => switch (channel) {
  OrderChannel.dineIn => AppIcons.orderDineIn,
  OrderChannel.takeaway => AppIcons.orderTakeaway,
  OrderChannel.delivery => AppIcons.orderDelivery,
};

class OrderChannelIcon extends StatelessWidget {
  const OrderChannelIcon({
    required this.channel,
    this.size = 24,
    this.color,
    super.key,
  });

  final OrderChannel channel;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return AppIcon(
      orderChannelIconAsset(channel),
      size: size,
      color: color ?? IconTheme.of(context).color,
    );
  }
}
