import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_popup_menu_item.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_badge.dart';

/// One expense category: icon, name, usual type and how many expenses use
/// it. Own categories get edit/delete; one in use cannot be deleted.
class ExpenseCategoryTile extends StatelessWidget {
  const ExpenseCategoryTile({
    required this.category,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final ExpenseCategory category;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final count = category.expenseCount;
    final inUse = count > 0;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.spaceMd,
          AppSpacing.spaceXs,
          AppSpacing.spaceXs,
          AppSpacing.spaceXs,
        ),
        child: Row(
          children: [
            ExpenseCategoryBadge(categoryName: category.name, size: 40),
            const SizedBox(width: AppSpacing.spaceSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.titleSmall.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${category.type.label} · '
                    '${count == 1 ? '1 expense' : '$count expenses'}',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            if (onEdit != null || onDelete != null)
              PopupMenuButton<String>(
                tooltip: '${category.name} category actions',
                onSelected: (action) {
                  if (action == 'edit') onEdit?.call();
                  if (action == 'delete') onDelete?.call();
                },
                itemBuilder: (context) => [
                  if (onEdit != null)
                    appPopupMenuItem(
                      value: 'edit',
                      label: 'Edit',
                      icon: AppIcons.edit_outlined,
                    ),
                  if (onDelete != null)
                    appPopupMenuItem(
                      value: 'delete',
                      label: inUse ? 'In use, can’t delete' : 'Delete',
                      icon: AppIcons.delete_outline_rounded,
                      destructive: true,
                      enabled: !inUse,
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
