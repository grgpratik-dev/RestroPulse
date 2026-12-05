import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';

/// "Your order": each chosen item with its line total and a − n + stepper
/// (− at one removes it).
class OrderLineItems extends StatelessWidget {
  const OrderLineItems({
    required this.items,
    required this.quantities,
    required this.onIncrement,
    required this.onDecrement,
    super.key,
  });

  final List<MenuItemSnapshot> items;
  final Map<String, int> quantities;
  final ValueChanged<MenuItemSnapshot> onIncrement;
  final ValueChanged<MenuItemSnapshot> onDecrement;

  @override
  Widget build(BuildContext context) {
    final chosen = [
      for (final item in items)
        if ((quantities[item.id] ?? 0) > 0) item,
    ];
    final amount = NumberFormat.decimalPattern();
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Your order',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.space2xs),
          if (chosen.isEmpty)
            Text(
              'Tap a dish above to add it.',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            )
          else
            for (var i = 0; i < chosen.length; i++) ...[
              if (i > 0) const Divider(height: 1, color: AppColors.border),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.spaceXs,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chosen[i].name,
                            style: AppTypography.titleSmall.copyWith(
                              color: AppColors.ink,
                            ),
                          ),
                          Text(
                            context.money(
                              amount.format(
                                chosen[i].sellingPrice *
                                    quantities[chosen[i].id]!,
                              ),
                            ),
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.inkMuted,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _Stepper(
                      name: chosen[i].name,
                      quantity: quantities[chosen[i].id]!,
                      onDecrement: () => onDecrement(chosen[i]),
                      onIncrement: () => onIncrement(chosen[i]),
                    ),
                  ],
                ),
              ),
            ],
        ],
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.name,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final String name;
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.full)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(
            icon: quantity == 1 ? AppIcons.navClose : AppIcons.navMinus,
            label: quantity == 1 ? 'Remove $name' : 'One less $name',
            onTap: onDecrement,
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: AppTypography.titleSmall.copyWith(
                color: AppColors.ink,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          _StepButton(
            icon: AppIcons.navAdd,
            label: 'One more $name',
            onTap: onIncrement,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final AppIconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox.square(
          dimension: 44,
          child: Center(
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: AppIcon(icon, size: 16, color: AppColors.ink),
            ),
          ),
        ),
      ),
    );
  }
}
