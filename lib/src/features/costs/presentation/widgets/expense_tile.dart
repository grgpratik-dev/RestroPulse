import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_badge.dart';

/// One expense in a list: category icon, what it was, category and time,
/// and the amount. The whole row opens it.
class ExpenseTile extends StatelessWidget {
  const ExpenseTile({required this.expense, required this.onTap, super.key});

  final Expense expense;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final amount = context.money(
      NumberFormat.decimalPattern().format(expense.amount),
    );
    final time = DateFormat.jm().format(expense.expenseAt);
    return Semantics(
      button: true,
      label: '${expense.description}, ${expense.categoryName}, $amount',
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('expense-tile-${expense.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceSm - 1),
          child: Row(
            children: [
              ExpenseCategoryBadge(categoryName: expense.categoryName),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titleSmall.copyWith(
                        color: AppColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${expense.categoryName} · $time',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.spaceXs),
              Text(
                amount,
                style: AppTypography.metricSmall.copyWith(
                  color: AppColors.ink,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
