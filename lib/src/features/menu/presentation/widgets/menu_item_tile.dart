import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_popup_menu_item.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_stat_chip.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/core/shared/widgets/app_dish_thumb.dart';

/// Short tag and tone for a dish's status on lists (the details screen
/// spells it out).
(String, AppStatTone) menuStatusTag(MenuPerformanceStatus status) =>
    switch (status) {
      MenuPerformanceStatus.highDemand => ('Popular', AppStatTone.positive),
      MenuPerformanceStatus.healthyMargin => (
        'Great margin',
        AppStatTone.positive,
      ),
      MenuPerformanceStatus.reviewCost => ('Check cost', AppStatTone.negative),
      MenuPerformanceStatus.lowDemand => ('Slow', AppStatTone.neutral),
      MenuPerformanceStatus.notEnoughData => ('New', AppStatTone.watch),
    };

/// Colour for a margin: green from 50%, saffron 30–49%, chilli below.
Color menuMarginColor(double margin) => margin >= 50
    ? AppColors.brand
    : margin >= 30
    ? AppColors.saffron
    : AppColors.chilli;

/// One dish: photo, name and status, price and units sold in the period, and
/// its margin as a small bar. Owners get an actions button.
class MenuItemTile extends StatelessWidget {
  const MenuItemTile({
    required this.item,
    required this.onTap,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final MenuItem item;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final (tag, tone) = menuStatusTag(item.status);
    final margin = item.hasEstimatedCost && item.sellingPrice > 0
        ? item.marginPercentage
        : null;
    final sold = item.unitsSold == 0 ? 'no sales' : '${item.unitsSold} sold';
    final price = context.money(amount.format(item.sellingPrice));

    return Semantics(
      button: true,
      label:
          '${item.name}, $tag, $price, $sold'
          '${margin == null ? '' : ', ${margin.round()} percent margin'}',
      child: InkWell(
        key: ValueKey('menu-item-${item.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceXs + 2),
          child: Row(
            children: [
              AppDishThumb(
                imageUrl: item.thumbUrl,
                size: 54,
                radius: AppRadius.md,
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: ExcludeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: AppSpacing.space2xs + 2,
                        runSpacing: 2,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            item.name,
                            style: AppTypography.titleSmall.copyWith(
                              color: AppColors.ink,
                            ),
                          ),
                          AppStatChip(label: tag, tone: tone),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$price · $sold',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.inkMuted,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              ExcludeSemantics(
                child: SizedBox(
                  width: 84,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        margin == null
                            ? 'No cost'
                            : '${margin.round()}% margin',
                        style: AppTypography.labelMedium.copyWith(
                          color: margin == null || margin >= 30
                              ? AppColors.ink
                              : AppColors.chilliInk,
                          fontWeight: FontWeight.w800,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.space2xs),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.full),
                        child: SizedBox(
                          height: 6,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              const ColoredBox(color: AppColors.surfaceMuted),
                              if (margin != null)
                                FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: (margin / 100).clamp(0.0, 1.0),
                                  child: ColoredBox(
                                    color: menuMarginColor(margin),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (onEdit != null && onDelete != null)
                PopupMenuButton<String>(
                  tooltip: 'Item actions',
                  icon: const AppIcon(
                    AppIcons.more_vert_rounded,
                    size: 20,
                    color: AppColors.inkMuted,
                  ),
                  onSelected: (action) =>
                      action == 'edit' ? onEdit!() : onDelete!(),
                  itemBuilder: (_) => [
                    appPopupMenuItem(
                      value: 'edit',
                      label: 'Edit dish',
                      icon: AppIcons.edit_outlined,
                    ),
                    appPopupMenuItem(
                      value: 'delete',
                      label: 'Delete dish',
                      icon: AppIcons.delete_outline_rounded,
                      destructive: true,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
