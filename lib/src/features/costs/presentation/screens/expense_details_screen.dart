import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/widgets/app_entrance.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/presentation/costs_details_result.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_receipt_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_receipt_card.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_amount_hero_card.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_detail_rows.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_delete_button.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_edit_button.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_badge.dart';

/// One expense, with its receipt when it has one (expects an
/// [ExpenseReceiptCubit] above it). Pops [CostsDetailsResult.edited] after an edit, or
/// [CostsDetailsResult.deleteRequested] once the owner confirms a delete
/// (the Costs tab does the delete).
class ExpenseDetailsScreen extends StatelessWidget {
  const ExpenseDetailsScreen({
    required this.expense,
    this.canManage = true,
    super.key,
  });

  final Expense expense;
  final bool canManage;

  @override
  Widget build(BuildContext context) {
    final amount = context.money(
      NumberFormat.decimalPattern().format(expense.amount),
    );
    final when = DateFormat('EEE d MMM y · h:mm a').format(expense.expenseAt);
    final notes = expense.notes;
    return Scaffold(
      backgroundColor: AppColors.page,
      body: Column(
        children: [
          AppPageHeader(
            title: expense.description,
            subtitle: expense.categoryName,
            trailing: canManage
                ? CostsEditButton(onPressed: () => _edit(context))
                : null,
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.spaceMd,
                AppSpacing.spaceXs,
                AppSpacing.spaceMd,
                MediaQuery.paddingOf(context).bottom + AppSpacing.spaceLg,
              ),
              children: [
                AppEntrance(
                  child: CostsAmountHeroCard(
                    label: 'Paid',
                    amount: amount,
                    caption: when,
                    leading: ExpenseCategoryBadge(
                      categoryName: expense.categoryName,
                      size: 52,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceMd),
                AppEntrance(
                  order: 1,
                  child: CostsDetailRows(
                    rows: [
                      (label: 'Category', value: expense.categoryName),
                      (label: 'Type', value: expense.type.label),
                      (label: 'Date', value: when),
                      if (notes != null) (label: 'Notes', value: notes),
                    ],
                  ),
                ),
                if (expense.receiptPath != null) ...[
                  const SizedBox(height: AppSpacing.spaceMd),
                  AppEntrance(
                    order: 2,
                    child: BlocBuilder<ExpenseReceiptCubit, String?>(
                      builder: (context, url) => ExpenseReceiptCard(url: url),
                    ),
                  ),
                ],
                if (canManage) ...[
                  const SizedBox(height: AppSpacing.spaceLg),
                  CostsDeleteButton(
                    label: 'Delete expense',
                    onPressed: () => _confirmDelete(context),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final saved = await context.pushNamed<bool>(
      AppRoute.addExpense.name,
      extra: expense,
    );
    if (saved == true && context.mounted) {
      context.pop(CostsDetailsResult.edited);
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const AppConfirmationDialog(
        title: 'Delete this expense?',
        message: 'It is removed from your costs and reports.',
        confirmLabel: 'Delete expense',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (confirmed == true && context.mounted) {
      context.pop(CostsDetailsResult.deleteRequested);
    }
  }
}
