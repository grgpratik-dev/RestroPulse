import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Bottom sheet to add or rename a category. Pops the trimmed name.
class MenuCategoryEditorSheet extends StatefulWidget {
  const MenuCategoryEditorSheet({
    required this.existingNames,
    this.initialName,
    super.key,
  });

  final Set<String> existingNames;
  final String? initialName;

  @override
  State<MenuCategoryEditorSheet> createState() =>
      _MenuCategoryEditorSheetState();
}

class _MenuCategoryEditorSheetState extends State<MenuCategoryEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  bool get _isEditing => widget.initialName != null;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName ?? '');
  }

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
                _isEditing ? 'Rename category' : 'Add category',
                style: AppTypography.titleLarge.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.space2xs),
              Text(
                'A short name your staff will recognise.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.inkMuted,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              AppTextFormField(
                labelText: 'Category name',
                hintText: 'e.g. Desserts',
                key: const ValueKey('menu-category-name-field'),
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
                      widget.existingNames.contains(name.toLowerCase())) {
                    return 'This category already exists';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              SizedBox(
                height: 52,
                child: FilledButton(
                  key: const ValueKey('menu-category-submit-button'),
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
    Navigator.of(context).pop(_controller.text.trim());
  }
}
