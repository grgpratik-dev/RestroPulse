import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Bottom bar of New order / Batch entry: item count and subtotal, Discount
/// and Note, and the save button carrying the total ("Save order · Rs 340").
/// In batch mode a second button finishes the batch.
class OrderSummaryBar extends StatelessWidget {
  const OrderSummaryBar({
    required this.itemCount,
    required this.subtotal,
    required this.discount,
    required this.hasNote,
    required this.saving,
    required this.saveLabel,
    required this.onSave,
    required this.onDiscount,
    required this.onNote,
    this.finishLabel,
    this.onFinish,
    super.key,
  });

  final int itemCount;
  final num subtotal;
  final num discount;
  final bool hasNote;
  final bool saving;

  /// "Save order" or "Add to batch"; the total is appended.
  final String saveLabel;
  final VoidCallback? onSave;
  final VoidCallback onDiscount;
  final VoidCallback onNote;

  /// Batch only: "Finish (2)".
  final String? finishLabel;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    final total = subtotal - discount;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceMd,
            AppSpacing.spaceSm,
            AppSpacing.spaceMd,
            0,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      itemCount == 0
                          ? 'No items yet'
                          : '$itemCount ${itemCount == 1 ? 'item' : 'items'}'
                                ' · ${context.money(amount.format(subtotal))}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.inkSecondary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  _BarAction(
                    icon: AppIcons.navDiscount,
                    label: discount > 0
                        ? '${context.money(amount.format(discount))} off'
                        : 'Discount',
                    active: discount > 0,
                    onTap: onDiscount,
                  ),
                  _BarAction(
                    icon: AppIcons.navNote,
                    label: hasNote ? 'Note added' : 'Note',
                    active: hasNote,
                    onTap: onNote,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.spaceSm),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: FilledButton(
                        key: const ValueKey('save-order-button'),
                        onPressed: saving ? null : onSave,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.brand,
                          shape: const StadiumBorder(),
                          textStyle: AppTypography.labelLarge.copyWith(
                            fontSize: 15,
                          ),
                        ),
                        child: saving
                            ? const SizedBox.square(
                                dimension: 22,
                                child: CircularProgressIndicator(
                                  color: AppColors.white,
                                  strokeWidth: 2.4,
                                ),
                              )
                            : Text(
                                itemCount == 0
                                    ? saveLabel
                                    : '$saveLabel · '
                                          '${context.money(amount.format(total))}',
                              ),
                      ),
                    ),
                  ),
                  if (finishLabel != null) ...[
                    const SizedBox(width: AppSpacing.spaceXs),
                    SizedBox(
                      height: 52,
                      child: OutlinedButton(
                        key: const ValueKey('finish-batch-button'),
                        onPressed: saving ? null : onFinish,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.ink,
                          side: const BorderSide(color: AppColors.ink),
                          shape: const StadiumBorder(),
                          minimumSize: const Size(0, 52),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.spaceMd,
                          ),
                        ),
                        child: Text(finishLabel!),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BarAction extends StatelessWidget {
  const _BarAction({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final AppIconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.brand : AppColors.inkSecondary;
    return TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(44, 44),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceXs),
        textStyle: AppTypography.labelMedium.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      icon: AppIcon(icon, size: 18, color: color),
      label: Text(label),
    );
  }
}
