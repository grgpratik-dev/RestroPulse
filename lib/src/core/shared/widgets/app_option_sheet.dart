import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// One choice in an option sheet or select field.
final class AppSelectOption<T> {
  const AppSelectOption({required this.value, required this.label});

  final T value;
  final String label;
}

/// What the option sheet closed with: a value, or its extra [action].
sealed class AppOptionResult<T> {
  const AppOptionResult();
}

final class AppOptionPicked<T> extends AppOptionResult<T> {
  const AppOptionPicked(this.value);

  final T value;
}

final class AppOptionAction<T> extends AppOptionResult<T> {
  const AppOptionAction();
}

/// A bottom sheet listing [options] as large rows, the [selected] one
/// tinted with a check, and an optional [actionLabel] row at the end
/// ("+ New category"). Null when dismissed.
Future<AppOptionResult<T>?> showAppOptionSheet<T>(
  BuildContext context, {
  required String title,
  required List<AppSelectOption<T>> options,
  T? selected,
  String? actionLabel,
}) => showModalBottomSheet<AppOptionResult<T>>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (sheetContext) => SafeArea(
    child: ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.75,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spaceLg,
              0,
              AppSpacing.spaceLg,
              AppSpacing.spaceSm,
            ),
            child: Text(
              title,
              style: AppTypography.titleLarge.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spaceSm,
                0,
                AppSpacing.spaceSm,
                AppSpacing.spaceSm,
              ),
              children: [
                for (final option in options)
                  _OptionRow(
                    label: option.label,
                    selected: option.value == selected,
                    onTap: () => Navigator.of(
                      sheetContext,
                    ).pop(AppOptionPicked<T>(option.value)),
                  ),
                if (actionLabel != null) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceSm,
                      vertical: AppSpacing.space2xs,
                    ),
                    child: Divider(height: 1, color: AppColors.border),
                  ),
                  _OptionRow(
                    key: const ValueKey('app-option-sheet-action'),
                    label: actionLabel,
                    icon: AppIcons.navAdd,
                    selected: false,
                    accent: true,
                    onTap: () =>
                        Navigator.of(sheetContext).pop(AppOptionAction<T>()),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  ),
);

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.accent = false,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final AppIconData? icon;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final color = accent || selected ? AppColors.brand : AppColors.ink;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: selected ? AppColors.brandSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          key: ValueKey('app-option-$label'),
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceMd,
              ),
              child: Row(
                children: [
                  if (icon != null) ...[
                    AppIcon(icon!, size: 20, color: color, strokeWidth: 2.2),
                    const SizedBox(width: AppSpacing.spaceSm),
                  ],
                  Expanded(
                    child: Text(
                      label,
                      style: AppTypography.bodyLarge.copyWith(
                        color: color,
                        fontWeight: selected || accent
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                  if (selected)
                    const AppIcon(
                      AppIcons.check_rounded,
                      size: 20,
                      color: AppColors.brand,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
