enum OrderChannel { dineIn, takeaway, delivery }

extension OrderChannelLabel on OrderChannel {
  String get label => switch (this) {
    OrderChannel.dineIn => 'Dine-in',
    OrderChannel.takeaway => 'Takeaway',
    OrderChannel.delivery => 'Delivery',
  };
}

class MenuItemSnapshot {
  const MenuItemSnapshot({
    required this.id,
    required this.name,
    required this.category,
    required this.sellingPrice,
    required this.estimatedCost,
  });

  final String id;
  final String name;
  final String category;
  final num sellingPrice;
  final num estimatedCost;
}

class SalesOrderItem {
  const SalesOrderItem({
    required this.id,
    required this.menuItemId,
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.unitCost,
  });

  final String id;
  final String menuItemId;
  final String name;
  final int quantity;
  final num unitPrice;
  final num unitCost;

  num get lineTotal => quantity * unitPrice;
}

class SalesOrder {
  const SalesOrder({
    required this.id,
    required this.orderNumber,
    required this.orderedAt,
    required this.channel,
    required this.items,
    this.discount = 0,
    this.notes,
  });

  final String id;
  final String orderNumber;
  final DateTime orderedAt;
  final OrderChannel channel;
  final List<SalesOrderItem> items;
  final num discount;
  final String? notes;

  num get subtotal => items.fold(0, (total, item) => total + item.lineTotal);
  num get total => subtotal - discount;
  int get itemCount => items.fold(0, (total, item) => total + item.quantity);
  num get estimatedFoodCost =>
      items.fold(0, (total, item) => total + item.unitCost * item.quantity);
}
