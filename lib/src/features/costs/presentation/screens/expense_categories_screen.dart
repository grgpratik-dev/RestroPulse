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
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_categories_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_editor_sheet.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_tile.dart';

/// Expense categories: the restaurant's own (add, edit, delete when unused)
/// and the shared ones every restaurant has. Expects an
/// [ExpenseCategoriesCubit] above it.
class ExpenseCategoriesScreen extends StatelessWidget {
  const ExpenseCategoriesScreen({this.canManage = true, super.key});

  final bool canManage;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExpenseCategoriesCubit, ExpenseCategoriesState>(
      listenWhen: (previous, current) => previous.action != current.action,
      listener: (context, state) {
        final (message, type) = switch (state.action) {
          ExpenseCategoryAction.saved => ('Category saved', ToastType.success),
          ExpenseCategoryAction.deleted => (
            'Category deleted',
            ToastType.success,
          ),
          ExpenseCategoryAction.failure => (
            state.message ?? 'Could not save the category.',
            ToastType.error,
          ),
          _ => (null, ToastType.info),
        };
        if (message != null) showToast(context, message: message, type: type);
      },
      builder: (context, state) => Scaffold(
        backgroundColor: AppColors.page,
        body: Column(
          children: [
            AppPageHeader(
              title: 'Expense categories',
              subtitle: state.status == ExpenseCategoriesStatus.loaded
                  ? '${state.custom.length} of your own · '
                        '${state.system.length} shared'
                  : null,
              trailing: canManage
                  ? AppPillButton(
                      key: const ValueKey('expense-category-add-button'),
                      label: 'Add',
                      icon: AppIcons.navAdd,
                      onPressed: () => _edit(context, state),
                    )
                  : null,
            ),
            Expanded(
              child: switch (state.status) {
                ExpenseCategoriesStatus.loading => const Center(
                  child: CircularProgressIndicator(color: AppColors.brand),
                ),
                ExpenseCategoriesStatus.failure => Center(
                  child: AppStateMessage(
                    icon: AppIcons.cloud_off_rounded,
                    title: 'Could not load categories',
                    message:
                        state.message ?? 'Check your connection and try again.',
                    actions: [
                      FilledButton(
                        onPressed: context.read<ExpenseCategoriesCubit>().load,
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
                ExpenseCategoriesStatus.loaded => _list(context, state),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _list(BuildContext context, ExpenseCategoriesState state) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.spaceMd,
        AppSpacing.spaceXs,
        AppSpacing.spaceMd,
        MediaQuery.paddingOf(context).bottom + AppSpacing.spaceLg,
      ),
      children: [
        const _Heading('Yours'),
        if (state.custom.isEmpty)
          AppSurfaceCard(
            child: Text(
              canManage
                  ? 'Add your own when none of the shared ones fit, like '
                        'Laundry or Rent deposit.'
                  : 'This restaurant has no categories of its own.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            ),
          )
        else
          _card([
            for (final category in state.custom)
              ExpenseCategoryTile(
                category: category,
                onEdit: canManage
                    ? () => _edit(context, state, category: category)
                    : null,
                onDelete: canManage
                    ? () => _confirmDelete(context, category)
                    : null,
              ),
          ]),
        const SizedBox(height: AppSpacing.spaceLg),
        const _Heading('Shared'),
        _card([
          for (final category in state.system)
            ExpenseCategoryTile(category: category),
        ]),
        const SizedBox(height: AppSpacing.spaceSm),
        Text(
          'Shared categories are the same for every restaurant and cannot '
          'be changed. A category with expenses cannot be deleted.',
          textAlign: TextAlign.center,
          style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
        ),
      ],
    );
  }

  Widget _card(List<Widget> tiles) => AppSurfaceCard(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0)
            const Divider(
              height: 1,
              indent: AppSpacing.spaceMd,
              endIndent: AppSpacing.spaceMd,
              color: AppColors.border,
            ),
          tiles[i],
        ],
      ],
    ),
  );

  Future<void> _edit(
    BuildContext context,
    ExpenseCategoriesState state, {
    ExpenseCategory? category,
  }) async {
    final cubit = context.read<ExpenseCategoriesCubit>();
    final input = await showExpenseCategoryEditorSheet(
      context,
      initialName: category?.name,
      initialType: category?.type ?? ExpenseType.variable,
      takenNames: {
        for (final entry in state.categories)
          if (entry.id != category?.id) entry.name.toLowerCase(),
      },
    );
    if (input == null) return;
    await cubit.save(id: category?.id, name: input.name, type: input.type);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    ExpenseCategory category,
  ) async {
    final cubit = context.read<ExpenseCategoriesCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AppConfirmationDialog(
        title: 'Delete ${category.name}?',
        message: 'No expenses use it, so nothing else changes.',
        confirmLabel: 'Delete',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
        confirmButtonKey: const ValueKey('confirm-delete-expense-category'),
      ),
    );
    if (confirmed == true) await cubit.delete(category.id);
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.space2xs,
        bottom: AppSpacing.spaceXs,
      ),
      child: Text(
        text,
        style: AppTypography.titleMedium.copyWith(
          color: AppColors.ink,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
