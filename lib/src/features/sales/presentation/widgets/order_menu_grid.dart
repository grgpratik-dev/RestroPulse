import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

/// Menu items as a two-column grid of large tap targets: tap adds one. Items
/// already in the order show their count.
class OrderMenuGrid extends StatelessWidget {
  const OrderMenuGrid({
    required this.items,
    required this.quantities,
    required this.onAdd,
    super.key,
  });

  final List<MenuItemSnapshot> items;
  final Map<String, int> quantities;
  final ValueChanged<MenuItemSnapshot> onAdd;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppSpacing.spaceXs;
        final width = (constraints.maxWidth - gap) / 2;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final item in items)
              SizedBox(
                width: width,
                child: _MenuTile(
                  item: item,
                  quantity: quantities[item.id] ?? 0,
                  onTap: () => onAdd(item),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.item,
    required this.quantity,
    required this.onTap,
  });

  final MenuItemSnapshot item;
  final int quantity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final price = context.money(
      NumberFormat.decimalPattern().format(item.sellingPrice),
    );
    final added = quantity > 0;
    return Semantics(
      button: true,
      label: added
          ? 'Add ${item.name}, $price. $quantity in order'
          : 'Add ${item.name}, $price',
      excludeSemantics: true,
      child: Material(
        key: ValueKey('menu-tile-${item.id}'),
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(
            color: added ? AppColors.brand : AppColors.surface,
            width: 1.5,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 84),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.spaceSm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.titleSmall.copyWith(
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space2xs),
                        Text(
                          price,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.inkMuted,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.space2xs),
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: added ? AppColors.brand : AppColors.brandSoft,
                      shape: BoxShape.circle,
                    ),
                    child: added
                        ? Text(
                            '$quantity',
                            style: AppTypography.labelMedium.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          )
                        : const AppIcon(
                            AppIcons.navAdd,
                            size: 16,
                            color: AppColors.brand,
                            strokeWidth: 2.4,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
