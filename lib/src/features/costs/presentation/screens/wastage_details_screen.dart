import 'package:flutter/material.dart';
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
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/presentation/costs_details_result.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_amount_hero_card.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_detail_rows.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_delete_button.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_edit_button.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/wastage_tile.dart';

/// One wastage entry. Pops [CostsDetailsResult.edited] after an edit, or
/// [CostsDetailsResult.deleteRequested] once the owner confirms a delete.
class WastageDetailsScreen extends StatelessWidget {
  const WastageDetailsScreen({
    required this.entry,
    this.canManage = true,
    super.key,
  });

  final WastageEntry entry;
  final bool canManage;

  @override
  Widget build(BuildContext context) {
    final loss = context.money(
      NumberFormat.decimalPattern().format(entry.loss),
    );
    final day = DateFormat('EEE d MMM y').format(entry.date);
    final quantity = wastageQuantityLabel(entry);
    final notes = entry.notes;
    return Scaffold(
      backgroundColor: AppColors.page,
      body: Column(
        children: [
          AppPageHeader(
            title: entry.itemName,
            subtitle: entry.reason.label,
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
                    label: 'Lost',
                    amount: loss,
                    caption: day,
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceMd),
                AppEntrance(
                  order: 1,
                  child: CostsDetailRows(
                    rows: [
                      (label: 'Reason', value: entry.reason.label),
                      if (quantity != null)
                        (label: 'Quantity', value: quantity),
                      (label: 'Date', value: day),
                      if (notes != null) (label: 'Notes', value: notes),
                    ],
                  ),
                ),
                if (canManage) ...[
                  const SizedBox(height: AppSpacing.spaceLg),
                  CostsDeleteButton(
                    label: 'Delete entry',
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
      AppRoute.addWastage.name,
      extra: entry,
    );
    if (saved == true && context.mounted) {
      context.pop(CostsDetailsResult.edited);
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const AppConfirmationDialog(
        title: 'Delete this entry?',
        message: 'It is removed from your wastage and reports.',
        confirmLabel: 'Delete entry',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (confirmed == true && context.mounted) {
      context.pop(CostsDetailsResult.deleteRequested);
    }
  }
}
