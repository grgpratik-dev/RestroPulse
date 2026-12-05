import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_option_sheet.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// A form field that looks like the app's text fields and opens a bottom
/// sheet of [options] (in place of a dropdown menu). [onAction] runs when
/// the sheet's extra [actionLabel] row is chosen.
class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.sheetTitle,
    this.actionLabel,
    this.onAction,
    this.validator,
    this.enabled = true,
    this.hint,
    super.key,
  });

  final String label;
  final T? value;
  final List<AppSelectOption<T>> options;
  final ValueChanged<T> onChanged;

  /// Defaults to [label].
  final String? sheetTitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final FormFieldValidator<T>? validator;
  final bool enabled;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final selected = options.where((option) => option.value == value);
    final text = selected.isEmpty ? null : selected.first.label;
    return FormField<T>(
      // Rebuild with the latest value so validation sees it.
      key: ValueKey(value),
      initialValue: value,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (field) => Semantics(
        button: true,
        label: '$label, ${text ?? hint ?? 'not chosen'}',
        excludeSemantics: true,
        child: InkWell(
          onTap: enabled ? () => _open(context, field) : null,
          borderRadius: BorderRadius.circular(12),
          child: InputDecorator(
            isEmpty: text == null,
            decoration: InputDecoration(
              labelText: label,
              hintText: hint,
              errorText: field.errorText,
              enabled: enabled,
              // Same chevron as the date field.
              suffixIcon: const AppIcon(
                AppIcons.keyboard_arrow_down_rounded,
                size: 22,
                color: AppColors.inkMuted,
              ),
              suffixIconConstraints: const BoxConstraints(
                minWidth: 48,
                minHeight: 24,
                maxHeight: 24,
              ),
            ),
            child: text == null
                ? null
                : Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.ink,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, FormFieldState<T> field) async {
    final result = await showAppOptionSheet<T>(
      context,
      title: sheetTitle ?? label,
      options: options,
      selected: value,
      actionLabel: actionLabel,
    );
    switch (result) {
      case AppOptionPicked(:final value):
        field.didChange(value);
        onChanged(value);
      case AppOptionAction():
        onAction?.call();
      case null:
        break;
    }
  }
}
