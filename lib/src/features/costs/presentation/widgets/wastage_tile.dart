import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';

/// "2 kg" or "3 portions"; null when no quantity was recorded.
String? wastageQuantityLabel(WastageEntry entry) {
  final quantity = entry.quantity;
  final unit = entry.unit;
  if (quantity == null || unit == null) return null;
  final value = NumberFormat.decimalPattern().format(quantity);
  return unit == WastageUnit.other ? value : '$value ${unit.label}';
}

/// One wastage entry in a list: what was thrown away, why and how much,
/// and what it cost. The whole row opens it.
class WastageTile extends StatelessWidget {
  const WastageTile({required this.entry, required this.onTap, super.key});

  final WastageEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final loss = context.money(
      NumberFormat.decimalPattern().format(entry.loss),
    );
    final quantity = wastageQuantityLabel(entry);
    return Semantics(
      button: true,
      label: '${entry.itemName}, ${entry.reason.label}, $loss lost',
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('wastage-tile-${entry.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spaceSm - 1),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.chilliSoft,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: const AppIcon(
                  AppIcons.wastage,
                  size: 20,
                  color: AppColors.chilliInk,
                ),
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.itemName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titleSmall.copyWith(
                        color: AppColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [entry.reason.label, ?quantity].join(' · '),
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
                loss,
                style: AppTypography.metricSmall.copyWith(
                  color: AppColors.chilliInk,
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
