import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';

/// Icon for a system category name (migration 20261204000000); custom
/// categories get the generic one.
AppIconData expenseCategoryIcon(String name) => switch (name) {
  'Ingredients / Stock' => AppIcons.expenseIngredients,
  'Salaries / Wages' => AppIcons.expenseSalaries,
  'Rent' => AppIcons.expenseRent,
  'Electricity' || 'Water' || 'Internet / Phone' => AppIcons.expenseUtilities,
  'Gas' => AppIcons.expenseGas,
  'Packaging' => AppIcons.expensePackaging,
  'Delivery Fees' => AppIcons.expenseDeliveryFees,
  'Marketing' => AppIcons.expenseMarketing,
  'Repairs & Maintenance' => AppIcons.expenseRepairs,
  'Equipment' => AppIcons.expenseEquipment,
  'Miscellaneous' || 'Cleaning Supplies' => AppIcons.expenseMiscellaneous,
  _ => AppIcons.expenseOther,
};

/// The category's icon on a soft green tile.
class ExpenseCategoryBadge extends StatelessWidget {
  const ExpenseCategoryBadge({
    required this.categoryName,
    this.size = 42,
    super.key,
  });

  final String categoryName;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.brandSoft,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: AppIcon(
        expenseCategoryIcon(categoryName),
        size: size * 0.48,
        color: AppColors.brand,
      ),
    );
  }
}
