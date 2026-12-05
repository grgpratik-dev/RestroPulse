import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_popup_menu_item.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// One category row: name, how many dishes it holds, and rename/delete.
class MenuCategoryTile extends StatelessWidget {
  const MenuCategoryTile({
    required this.name,
    required this.itemCount,
    required this.onRename,
    required this.onDelete,
    super.key,
  });

  final String name;
  final int itemCount;
  final VoidCallback? onRename;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 68),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.spaceMd,
          AppSpacing.spaceXs,
          AppSpacing.spaceXs,
          AppSpacing.spaceXs,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.brandSoft,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Text(
                name.isEmpty ? '?' : name.characters.first.toUpperCase(),
                style: AppTypography.titleMedium.copyWith(
                  color: AppColors.brand,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.spaceSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.titleSmall.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    itemCount == 1 ? '1 dish' : '$itemCount dishes',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            if (onRename != null || onDelete != null)
              PopupMenuButton<String>(
                tooltip: '$name category actions',
                onSelected: (action) {
                  if (action == 'rename') onRename?.call();
                  if (action == 'delete') onDelete?.call();
                },
                itemBuilder: (context) => [
                  if (onRename != null)
                    appPopupMenuItem(
                      value: 'rename',
                      label: 'Rename',
                      icon: AppIcons.edit_outlined,
                    ),
                  if (onDelete != null)
                    appPopupMenuItem(
                      value: 'delete',
                      label: 'Delete',
                      icon: AppIcons.delete_outline_rounded,
                      destructive: true,
                    ),
                ],
                icon: const AppIcon(
                  AppIcons.more_vert_rounded,
                  size: 22,
                  color: AppColors.inkMuted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
