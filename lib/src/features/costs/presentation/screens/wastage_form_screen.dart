import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill.dart';
import 'package:restropulse/src/core/shared/widgets/app_option_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_select_field.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_form_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_date_field.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_form_section.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_save_bar.dart';

/// Record wastage, or edit [entry]. Expects a [WastageFormCubit] above it.
/// Pops `true` once saved.
class WastageFormScreen extends StatefulWidget {
  const WastageFormScreen({this.entry, super.key});

  final WastageEntry? entry;

  @override
  State<WastageFormScreen> createState() => _WastageFormScreenState();
}

class _WastageFormScreenState extends State<WastageFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _item = TextEditingController(text: widget.entry?.itemName);
  late final _loss = TextEditingController(
    text: widget.entry == null ? '' : _plain(widget.entry!.loss),
  );
  late final _quantity = TextEditingController(
    text: widget.entry?.quantity == null ? '' : _plain(widget.entry!.quantity!),
  );
  late final _notes = TextEditingController(text: widget.entry?.notes);
  late final DateTime _today = context
      .read<RestaurantContextCubit>()
      .state
      .localDate;
  late DateTime _date = widget.entry?.date ?? _today;
  late WastageReason? _reason = widget.entry?.reason;
  late WastageUnit _unit = widget.entry?.unit ?? WastageUnit.kg;

  bool get _isEditing => widget.entry != null;

  @override
  void dispose() {
    _item.dispose();
    _loss.dispose();
    _quantity.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final decimal = [
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,3}')),
    ];
    return BlocConsumer<WastageFormCubit, WastageFormState>(
      listener: _onState,
      builder: (context, state) {
        final saving = state.submit == WastageFormSubmit.saving;
        return Scaffold(
          backgroundColor: AppColors.page,
          body: Column(
            children: [
              AppPageHeader(
                title: _isEditing ? 'Edit wastage' : 'Record wastage',
                subtitle: _isEditing ? null : 'What was thrown away, and why',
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
                        title: 'What was wasted',
                        children: [
                          AppTextFormField(
                            key: const ValueKey('wastage-item-field'),
                            labelText: 'Item',
                            hintText: 'e.g. Tomatoes, Chicken Momo',
                            controller: _item,
                            textCapitalization: TextCapitalization.words,
                            maxLength: 80,
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                ? 'Enter what was wasted'
                                : null,
                          ),
                          AppTextFormField(
                            key: const ValueKey('wastage-loss-field'),
                            labelText: 'What it cost you',
                            controller: _loss,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: decimal,
                            validator: (value) =>
                                (double.tryParse(value ?? '') ?? 0) <= 0
                                ? 'Enter an amount above 0'
                                : null,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: AppTextFormField(
                                  key: const ValueKey('wastage-quantity-field'),
                                  labelText: 'Quantity (optional)',
                                  controller: _quantity,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  inputFormatters: decimal,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.spaceSm),
                              SizedBox(
                                width: 120,
                                child: AppSelectField<WastageUnit>(
                                  key: const ValueKey('wastage-unit-field'),
                                  label: 'Unit',
                                  value: _unit,
                                  enabled: !saving,
                                  options: [
                                    for (final unit in WastageUnit.values)
                                      AppSelectOption(
                                        value: unit,
                                        label: unit.label,
                                      ),
                                  ],
                                  onChanged: (unit) =>
                                      setState(() => _unit = unit),
                                ),
                              ),
                            ],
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
                        title: 'Why',
                        children: [
                          FormField<WastageReason>(
                            initialValue: _reason,
                            validator: (_) =>
                                _reason == null ? 'Choose a reason' : null,
                            builder: (field) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: AppSpacing.spaceXs,
                                  runSpacing: AppSpacing.spaceXs,
                                  children: [
                                    for (final reason in WastageReason.values)
                                      AppChoicePill(
                                        key: ValueKey(
                                          'wastage-reason-${reason.name}',
                                        ),
                                        label: reason.label,
                                        selected: _reason == reason,
                                        onTap: () {
                                          setState(() => _reason = reason);
                                          field.didChange(reason);
                                        },
                                      ),
                                  ],
                                ),
                                if (field.hasError) ...[
                                  const SizedBox(height: AppSpacing.space2xs),
                                  Text(
                                    field.errorText!,
                                    style: AppTypography.bodySmall.copyWith(
                                      color: AppColors.error,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      CostsFormSection(
                        title: 'Notes',
                        children: [
                          AppTextFormField(
                            labelText: 'Notes (optional)',
                            hintText: 'What happened, how to avoid it',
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
            label: _isEditing ? 'Save changes' : 'Record wastage',
            saving: saving,
            onSave: _save,
          ),
        );
      },
    );
  }

  void _onState(BuildContext context, WastageFormState state) {
    switch (state.submit) {
      case WastageFormSubmit.saved:
        showToast(
          context,
          message: _isEditing ? 'Wastage updated' : 'Wastage recorded',
          type: ToastType.success,
        );
        context.pop(true);
      case WastageFormSubmit.failure:
        showToast(
          context,
          message: state.message ?? 'Could not save the wastage.',
          type: ToastType.error,
        );
      case WastageFormSubmit.idle:
      case WastageFormSubmit.saving:
        break;
    }
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final quantity = double.tryParse(_quantity.text);
    final hasQuantity = quantity != null && quantity > 0;
    final notes = _notes.text.trim();
    context.read<WastageFormCubit>().save((
      id: widget.entry?.id,
      itemName: _item.text.trim(),
      loss: double.parse(_loss.text),
      reason: _reason!,
      date: _date,
      quantity: hasQuantity ? quantity : null,
      unit: hasQuantity ? _unit : null,
      notes: notes.isEmpty ? null : notes,
    ));
  }

  static String _plain(num value) => value == value.roundToDouble()
      ? value.round().toString()
      : value.toString();
}
