import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:restropulse/src/core/shared/helpers/picked_image.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill.dart';
import 'package:restropulse/src/core/shared/widgets/app_image_picker_bottom_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_option_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_select_field.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_form_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_date_field.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_form_section.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_save_bar.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_category_editor_sheet.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_receipt_field.dart';

/// Add an expense, or edit [expense]. Expects an [ExpenseFormCubit] above
/// it. Pops `true` once saved.
class ExpenseFormScreen extends StatefulWidget {
  const ExpenseFormScreen({this.expense, super.key});

  final Expense? expense;

  @override
  State<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends State<ExpenseFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _amount = TextEditingController(
    text: widget.expense == null ? '' : _plain(widget.expense!.amount),
  );
  late final _description = TextEditingController(
    text: widget.expense?.description,
  );
  late final _notes = TextEditingController(text: widget.expense?.notes);
  late final DateTime _today = context
      .read<RestaurantContextCubit>()
      .state
      .localDate;
  late DateTime _date = widget.expense == null
      ? _today
      : DateUtils.dateOnly(widget.expense!.expenseAt);
  late String? _categoryId = widget.expense?.categoryId;
  late ExpenseType _type = widget.expense?.type ?? ExpenseType.variable;

  /// Once the owner picks a type, changing category no longer resets it.
  late bool _typeChosen = widget.expense != null;

  /// The receipt bucket's limit.
  static const _maxReceiptBytes = 1024 * 1024;

  /// A receipt picked in this form, uploaded with the save.
  PickedImage? _newReceipt;

  /// The owner removed the receipt the expense already had.
  bool _removeExisting = false;

  bool get _hasExisting =>
      widget.expense?.receiptPath != null && !_removeExisting;

  @override
  void initState() {
    super.initState();
    final path = widget.expense?.receiptPath;
    if (path != null) context.read<ExpenseFormCubit>().loadReceipt(path);
  }

  bool get _isEditing => widget.expense != null;

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ImagePickerBloc, ImagePickerState>(
      listener: _onPicked,
      child: _form(context),
    );
  }

  Widget _form(BuildContext context) {
    return BlocConsumer<ExpenseFormCubit, ExpenseFormState>(
      listener: _onState,
      builder: (context, state) {
        final saving = state.submit == ExpenseFormSubmit.saving;
        return Scaffold(
          backgroundColor: AppColors.page,
          body: Column(
            children: [
              AppPageHeader(
                title: _isEditing ? 'Edit expense' : 'Add an expense',
                subtitle: _isEditing ? null : 'What you paid, and for what',
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.spaceMd,
                      AppSpacing.spaceXs,
                      AppSpacing.spaceMd,
                      AppSpacing.spaceLg,
                    ),
                    children: [
                      CostsFormSection(
                        title: 'The expense',
                        children: [
                          AppTextFormField(
                            key: const ValueKey('expense-amount-field'),
                            labelText: 'Amount',
                            controller: _amount,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            validator: (value) =>
                                (double.tryParse(value ?? '') ?? 0) <= 0
                                ? 'Enter an amount above 0'
                                : null,
                          ),
                          AppTextFormField(
                            key: const ValueKey('expense-description-field'),
                            labelText: 'What was it for?',
                            hintText: 'e.g. Vegetables from Kalimati',
                            controller: _description,
                            textCapitalization: TextCapitalization.sentences,
                            maxLength: 120,
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                ? 'Describe the expense'
                                : null,
                          ),
                          CostsDateField(
                            value: _date,
                            today: _today,
                            enabled: !saving,
                            onChanged: (date) => setState(() => _date = date),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      CostsFormSection(
                        title: 'Filed under',
                        children: [
                          _categoryField(state, saving),
                          Text(
                            'Type',
                            style: AppTypography.labelMedium.copyWith(
                              color: AppColors.inkMuted,
                            ),
                          ),
                          Row(
                            children: [
                              for (final type in ExpenseType.values) ...[
                                if (type != ExpenseType.values.first)
                                  const SizedBox(width: AppSpacing.spaceXs),
                                AppChoicePill(
                                  key: ValueKey('expense-type-${type.name}'),
                                  label: type.label,
                                  selected: _type == type,
                                  onTap: () => setState(() {
                                    _type = type;
                                    _typeChosen = true;
                                  }),
                                ),
                              ],
                            ],
                          ),
                          Text(
                            _type == ExpenseType.fixed
                                ? 'Fixed: about the same every month, like '
                                      'rent or salaries.'
                                : 'Variable: goes up and down with how busy '
                                      'you are, like stock or gas.',
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      CostsFormSection(
                        title: 'Receipt (optional)',
                        children: [
                          ExpenseReceiptField(
                            newBytes: _newReceipt?.bytes,
                            existingUrl: state.receiptUrl,
                            hasExisting: _hasExisting,
                            enabled: !saving,
                            onAdd: () => showAppImagePickerBottomSheet(
                              context,
                              title: 'Receipt photo',
                              maxWidth: 1600,
                              maxHeight: 1600,
                              imageQuality: 70,
                            ),
                            onRemove: () => setState(() {
                              if (_newReceipt != null) {
                                _newReceipt = null;
                              } else {
                                _removeExisting = true;
                              }
                            }),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      CostsFormSection(
                        title: 'Notes',
                        children: [
                          AppTextFormField(
                            labelText: 'Notes (optional)',
                            hintText: 'Supplier, bill number…',
                            controller: _notes,
                            minLines: 2,
                            maxLines: 4,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: CostsSaveBar(
            label: _isEditing ? 'Save changes' : 'Add expense',
            saving: saving,
            onSave: _save,
          ),
        );
      },
    );
  }

  Widget _categoryField(ExpenseFormState state, bool saving) {
    if (state.categoriesStatus == ExpenseFormCategories.failure &&
        state.categories.isEmpty) {
      return TextButton(
        onPressed: context.read<ExpenseFormCubit>().loadCategories,
        child: const Text('Could not load categories. Try again'),
      );
    }
    final ids = {for (final category in state.categories) category.id};
    // Keep an edited expense's category even if it was since turned off.
    final keepCurrent = _categoryId != null && !ids.contains(_categoryId);
    return AppSelectField<String>(
      key: const ValueKey('expense-category-field'),
      label: 'Category',
      sheetTitle: 'Choose a category',
      hint: 'Choose a category',
      value: _categoryId,
      enabled: !saving,
      validator: (value) => value == null ? 'Choose a category' : null,
      options: [
        if (keepCurrent)
          AppSelectOption(
            value: _categoryId!,
            label: widget.expense?.categoryName ?? 'Category',
          ),
        for (final category in state.categories)
          AppSelectOption(value: category.id, label: category.name),
      ],
      actionLabel: 'New category',
      onAction: () => _newCategory(state),
      onChanged: (value) {
        final category = state.categories
            .where((entry) => entry.id == value)
            .firstOrNull;
        setState(() {
          _categoryId = value;
          if (category != null && !_typeChosen) _type = category.type;
        });
      },
    );
  }

  Future<void> _newCategory(ExpenseFormState state) async {
    final cubit = context.read<ExpenseFormCubit>();
    final input = await showExpenseCategoryEditorSheet(
      context,
      takenNames: {
        for (final category in state.categories) category.name.toLowerCase(),
      },
    );
    if (input != null) await cubit.addCategory(input.name, input.type);
  }

  void _onState(BuildContext context, ExpenseFormState state) {
    final added = state.addedCategoryId;
    if (added != null && added != _categoryId) {
      final category = state.categories
          .where((entry) => entry.id == added)
          .firstOrNull;
      setState(() {
        _categoryId = added;
        if (category != null && !_typeChosen) _type = category.type;
      });
    }
    switch (state.submit) {
      case ExpenseFormSubmit.saved:
        showToast(
          context,
          message: _isEditing ? 'Expense updated' : 'Expense added',
          type: ToastType.success,
        );
        context.pop(true);
      case ExpenseFormSubmit.savedWithoutReceipt:
        showToast(
          context,
          message:
              'Expense saved, but the receipt did not upload. Add it '
              'again from the expense.',
          type: ToastType.warning,
        );
        context.pop(true);
      case ExpenseFormSubmit.failure:
        showToast(
          context,
          message: state.message ?? 'Could not save the expense.',
          type: ToastType.error,
        );
      case ExpenseFormSubmit.idle:
      case ExpenseFormSubmit.saving:
        break;
    }
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final notes = _notes.text.trim();
    final existing = widget.expense?.receiptPath;
    context.read<ExpenseFormCubit>().save(
      (
        id: widget.expense?.id,
        categoryId: _categoryId!,
        amount: double.parse(_amount.text),
        description: _description.text.trim(),
        type: _type,
        date: _date,
        notes: notes.isEmpty ? null : notes,
      ),
      receipt: _newReceipt,
      removeReceiptPath: _removeExisting && _newReceipt == null
          ? existing
          : null,
    );
  }

  Future<void> _onPicked(BuildContext context, ImagePickerState state) async {
    final file = state.image;
    if (state.status != ImagePickerStatus.success || file == null) return;
    // Shrink and compress on the phone before uploading.
    final image = await optimizePickedPhoto(file, PhotoSizes.receipt);
    if (!context.mounted) return;
    if (image == null) {
      showToast(
        context,
        message: 'That file is not a photo we can use. Try another.',
        type: ToastType.error,
      );
      return;
    }
    if (image.bytes.length > _maxReceiptBytes) {
      showToast(
        context,
        message: 'That photo is too large. Try again a little further away.',
        type: ToastType.error,
      );
      return;
    }
    setState(() {
      _newReceipt = image;
      _removeExisting = widget.expense?.receiptPath != null;
    });
  }

  /// 1700 rather than 1700.0 in the field.
  static String _plain(num value) => value == value.roundToDouble()
      ? value.round().toString()
      : value.toString();
}
