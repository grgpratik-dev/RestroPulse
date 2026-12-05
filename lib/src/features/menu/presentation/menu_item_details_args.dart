import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';

/// What the Menu screen hands the item details route: the item and the
/// period being looked at (restaurant-local, inclusive).
class MenuItemDetailsArgs {
  const MenuItemDetailsArgs({
    required this.item,
    required this.start,
    required this.end,
    required this.periodLabel,
  });

  final MenuItem item;
  final DateTime start;

  /// Inclusive.
  final DateTime end;

  /// Shown on the details screen ("1M · 1 – 5 Dec").
  final String periodLabel;
}
