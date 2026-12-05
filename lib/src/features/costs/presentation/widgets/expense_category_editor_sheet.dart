import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';

/// What the category sheet pops with.
typedef ExpenseCategoryInput = ({String name, ExpenseType type});

/// Opens the sheet to add a category, or rename one when [initialName] is
/// set. [takenNames] are lower-case names already in use.
Future<ExpenseCategoryInput?> showExpenseCategoryEditorSheet(
  BuildContext context, {
  required Set<String> takenNames,
  String? initialName,
  ExpenseType initialType = ExpenseType.variable,
}) => showModalBottomSheet<ExpenseCategoryInput>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: AppColors.surface,
  builder: (_) => ExpenseCategoryEditorSheet(
    takenNames: takenNames,
    initialName: initialName,
    initialType: initialType,
  ),
);

/// Name and usual type of an expense category. Owns its text controller,
/// so it is disposed with the sheet.
class ExpenseCategoryEditorSheet extends StatefulWidget {
  const ExpenseCategoryEditorSheet({
    required this.takenNames,
    required this.initialType,
    this.initialName,
    super.key,
  });

  final Set<String> takenNames;
  final String? initialName;
  final ExpenseType initialType;

  @override
  State<ExpenseCategoryEditorSheet> createState() =>
      _ExpenseCategoryEditorSheetState();
}

class _ExpenseCategoryEditorSheetState
    extends State<ExpenseCategoryEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _controller = TextEditingController(text: widget.initialName);
  late ExpenseType _type = widget.initialType;

  bool get _isEditing => widget.initialName != null;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.spaceLg,
          AppSpacing.spaceXs,
          AppSpacing.spaceLg,
          MediaQuery.viewInsetsOf(context).bottom + AppSpacing.spaceLg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditing ? 'Edit category' : 'New category',
                style: AppTypography.titleLarge.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.space2xs),
              Text(
                'New expenses in it start as this type; you can change it '
                'on each one.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.inkMuted,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              AppTextFormField(
                key: const ValueKey('expense-category-name-field'),
                labelText: 'Category name',
                hintText: 'e.g. Laundry',
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                validator: (value) {
                  final name = value?.trim() ?? '';
                  if (name.isEmpty) return 'Enter a category name';
                  final unchanged =
                      name.toLowerCase() == widget.initialName?.toLowerCase();
                  if (!unchanged &&
                      widget.takenNames.contains(name.toLowerCase())) {
                    return 'This category already exists';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.spaceSm),
              Row(
                children: [
                  for (final type in ExpenseType.values) ...[
                    if (type != ExpenseType.values.first)
                      const SizedBox(width: AppSpacing.spaceXs),
                    AppChoicePill(
                      key: ValueKey('expense-category-type-${type.name}'),
                      label: type.label,
                      selected: _type == type,
                      onTap: () => setState(() => _type = type),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              SizedBox(
                height: 52,
                child: FilledButton(
                  key: const ValueKey('expense-category-submit-button'),
                  onPressed: _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.brand,
                    shape: const StadiumBorder(),
                  ),
                  child: Text(_isEditing ? 'Save changes' : 'Add category'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop((name: _controller.text.trim(), type: _type));
  }
}
