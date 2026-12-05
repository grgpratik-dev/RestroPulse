final class MenuCategory {
  const MenuCategory({
    required this.id,
    required this.name,
    this.sortOrder = 0,
    this.itemCount = 0,
  });

  final String id;
  final String name;
  final int sortOrder;

  /// Active menu items in this category.
  final int itemCount;
}
