import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_pill_button.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_category.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_categories_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_category_editor_sheet.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_category_tile.dart';

/// Menu categories. Expects a [MenuCategoriesCubit] above it.
class MenuCategoriesScreen extends StatelessWidget {
  const MenuCategoriesScreen({this.canManage = true, super.key});

  final bool canManage;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MenuCategoriesCubit, MenuCategoriesState>(
      listenWhen: (previous, current) => previous.action != current.action,
      listener: (context, state) {
        switch (state.action) {
          case MenuCategoryAction.saved:
            showToast(
              context,
              message: 'Category saved',
              type: ToastType.success,
            );
          case MenuCategoryAction.deleted:
            showToast(
              context,
              message: 'Category deleted',
              type: ToastType.success,
            );
          case MenuCategoryAction.failure:
            showToast(
              context,
              message: state.message ?? 'Could not save the category.',
              type: ToastType.error,
            );
          case MenuCategoryAction.idle:
          case MenuCategoryAction.saving:
            break;
        }
      },
      builder: (context, state) {
        final categories = state.categories;
        final dishes = state.totalItems;
        return Scaffold(
          backgroundColor: AppColors.page,
          body: Column(
            children: [
              AppPageHeader(
                title: 'Categories',
                subtitle: state.status == MenuCategoriesStatus.loaded
                    ? '${categories.length} '
                          '${categories.length == 1 ? 'category' : 'categories'}'
                          ' · $dishes ${dishes == 1 ? 'dish' : 'dishes'}'
                    : null,
                trailing: canManage
                    ? AppPillButton(
                        key: const ValueKey('menu-category-add-button'),
                        label: 'Add',
                        icon: AppIcons.navAdd,
                        onPressed: () => _editCategory(context, state),
                      )
                    : null,
              ),
              Expanded(
                child: switch (state.status) {
                  MenuCategoriesStatus.loading => const Center(
                    child: CircularProgressIndicator(color: AppColors.brand),
                  ),
                  MenuCategoriesStatus.failure => Center(
                    child: AppStateMessage(
                      icon: AppIcons.cloud_off_rounded,
                      title: 'Could not load categories',
                      message:
                          state.message ??
                          'Check your connection and try again.',
                      actions: [
                        FilledButton(
                          onPressed: context.read<MenuCategoriesCubit>().load,
                          child: const Text('Try again'),
                        ),
                      ],
                    ),
                  ),
                  MenuCategoriesStatus.loaded => _list(context, state),
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _list(BuildContext context, MenuCategoriesState state) {
    final categories = state.categories;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.spaceMd,
        AppSpacing.spaceXs,
        AppSpacing.spaceMd,
        MediaQuery.paddingOf(context).bottom + AppSpacing.spaceLg,
      ),
      children: [
        if (categories.isEmpty)
          const AppStateMessage(
            icon: AppIcons.category_outlined,
            title: 'No categories yet',
            message: 'Group dishes like Momo or Drinks to filter your menu.',
          )
        else
          AppSurfaceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var index = 0; index < categories.length; index++) ...[
                  MenuCategoryTile(
                    name: categories[index].name,
                    itemCount: categories[index].itemCount,
                    onRename: canManage
                        ? () => _editCategory(
                            context,
                            state,
                            category: categories[index],
                          )
                        : null,
                    onDelete: canManage
                        ? () => _confirmDelete(context, categories[index])
                        : null,
                  ),
                  if (index != categories.length - 1)
                    const Divider(
                      height: 1,
                      indent: AppSpacing.spaceMd,
                      endIndent: AppSpacing.spaceMd,
                      color: AppColors.border,
                    ),
                ],
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.spaceSm),
        Text(
          'Deleting a category moves its dishes to Uncategorized.',
          textAlign: TextAlign.center,
          style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
        ),
      ],
    );
  }

  Future<void> _editCategory(
    BuildContext context,
    MenuCategoriesState state, {
    MenuCategory? category,
  }) async {
    final cubit = context.read<MenuCategoriesCubit>();
    final name = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (context) => MenuCategoryEditorSheet(
        initialName: category?.name,
        existingNames: {
          for (final entry in state.categories)
            if (entry.id != category?.id) entry.name.toLowerCase(),
        },
      ),
    );
    if (name == null) return;
    await cubit.save(id: category?.id, name: name);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    MenuCategory category,
  ) async {
    final cubit = context.read<MenuCategoriesCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AppConfirmationDialog(
        title: 'Delete ${category.name}?',
        message: category.itemCount == 0
            ? 'It is removed from your menu. No dishes use it.'
            : 'Its ${category.itemCount} '
                  '${category.itemCount == 1 ? 'dish moves' : 'dishes move'} '
                  'to Uncategorized and stay on your menu.',
        confirmLabel: 'Delete',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
        confirmButtonKey: const ValueKey('confirm-delete-category-button'),
      ),
    );
    if (confirmed == true) await cubit.delete(category.id);
  }
}
