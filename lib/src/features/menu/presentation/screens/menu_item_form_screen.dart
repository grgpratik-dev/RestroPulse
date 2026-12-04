import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';

import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_form_widgets.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

class MenuItemFormScreen extends StatelessWidget {
  const MenuItemFormScreen({this.item, this.useBackend = false, super.key});

  final MenuItem? item;
  final bool useBackend;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ImagePickerBloc>(),
      child: _MenuItemForm(item: item, useBackend: useBackend),
    );
  }
}

class _MenuItemForm extends StatefulWidget {
  const _MenuItemForm({this.item, this.useBackend = false});

  final MenuItem? item;
  final bool useBackend;

  @override
  State<_MenuItemForm> createState() => _MenuItemFormState();
}

class _MenuItemFormState extends State<_MenuItemForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _costController;
  late final TextEditingController _notesController;
  final _categories = <String>[];
  final _categoryIds = <String, String>{};
  String? _category;
  bool _isSaving = false;

  bool get _isEditing => widget.item != null;
  double get _price => double.tryParse(_priceController.text) ?? 0;
  double get _cost => double.tryParse(_costController.text) ?? 0;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _nameController = TextEditingController(text: item?.name);
    _priceController = TextEditingController(
      text: item == null ? '' : item.sellingPrice.toStringAsFixed(2),
    );
    _costController = TextEditingController(
      text: item == null ? '' : item.estimatedCost.toStringAsFixed(2),
    );
    _notesController = TextEditingController(text: item?.notes);
    _category = item?.category;
    if (!widget.useBackend) {
      _categories.addAll(['Momo', 'Burgers', 'Pizza', 'Drinks', 'Snacks']);
      if (_category != null && !_categories.contains(_category)) {
        _categories.add(_category!);
      }
    } else {
      if (_category != null) _categories.add(_category!);
      _loadCategories();
    }
  }

  Future<void> _loadCategories({String? select}) async {
    final result = await sl<MenuRepository>().getCategories();
    if (!mounted) return;
    result.fold(
      (failure) {
        showToast(context, message: failure.message, type: ToastType.error);
      },
      (categories) {
        setState(() {
          _categories
            ..clear()
            ..addAll(categories.map((category) => category.name));
          _categoryIds
            ..clear()
            ..addEntries(
              categories.map(
                (category) => MapEntry(category.name, category.id),
              ),
            );
          if (_category != null && !_categories.contains(_category)) {
            _categories.add(_category!);
          }
          if (select != null && _categoryIds.containsKey(select)) {
            _category = select;
          }
        });
      },
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _costController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ImagePickerBloc, ImagePickerState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == ImagePickerStatus.failure,
      listener: (context, state) => showToast(
        context,
        message: state.errorMessage ?? 'Could not add photo.',
        type: ToastType.error,
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEditing ? 'Edit Menu Item' : 'Add Menu Item'),
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.all(AppSpacing.spaceMd),
          child: FilledButton(
            onPressed: _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(_isEditing ? 'Save Changes' : 'Save Item'),
          ),
        ),
        body: SafeArea(
          top: false,
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spaceMd,
                AppSpacing.spaceSm,
                AppSpacing.spaceMd,
                AppSpacing.spaceLg,
              ),
              children: [
                Text(
                  _isEditing
                      ? 'Update current pricing for future orders.'
                      : 'Add the basics now. You can refine them anytime.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                if (!widget.useBackend) ...[
                  MenuPhotoPicker(initialPath: widget.item?.imagePath),
                  const SizedBox(height: AppSpacing.spaceLg),
                ],
                AppTextFormField(
                  labelText: 'Item name',
                  hintText: 'e.g. Chicken Momo',
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,

                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter an item name'
                      : null,
                ),
                const SizedBox(height: AppSpacing.spaceMd),
                DropdownButtonFormField<String>(
                  key: ValueKey(_category),
                  initialValue: _category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    if (widget.useBackend &&
                        !_categories.contains('Uncategorized'))
                      const DropdownMenuItem(
                        value: 'Uncategorized',
                        child: Text('Uncategorized'),
                      ),
                    ..._categories.map(
                      (category) => DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      ),
                    ),
                    const DropdownMenuItem(
                      value: '__add__',
                      child: Text('+ Add New Category'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == '__add__') {
                      _addCategory();
                    } else {
                      setState(() => _category = value);
                    }
                  },
                  validator: (value) => !widget.useBackend && _category == null
                      ? 'Select a category'
                      : null,
                ),
                const SizedBox(height: AppSpacing.spaceMd),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppTextFormField(
                        labelText: 'Selling price',
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}'),
                          ),
                        ],

                        onChanged: (_) => setState(() {}),
                        validator: (value) =>
                            (double.tryParse(value ?? '') ?? 0) <= 0
                            ? 'Enter a price above 0'
                            : null,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.spaceSm),
                    Expanded(
                      child: AppTextFormField(
                        labelText: 'Estimated cost',
                        controller: _costController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}'),
                          ),
                        ],

                        onChanged: (_) => setState(() {}),
                        validator: (value) {
                          final cost = double.tryParse(value ?? '');
                          if (cost == null) return 'Enter a cost';
                          return cost < 0 ? 'Cannot be negative' : null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.spaceMd),
                if (_cost > _price && _price > 0) ...[
                  const MenuCostWarning(),
                  const SizedBox(height: AppSpacing.spaceMd),
                ],
                MenuCostPreview(sellingPrice: _price, estimatedCost: _cost),
                const SizedBox(height: AppSpacing.spaceMd),
                AppTextFormField(
                  labelText: 'Notes (optional)',
                  hintText: 'Add a short note about this item',
                  controller: _notesController,
                  minLines: 3,
                  maxLines: 5,
                ),
                if (_isEditing) ...[
                  const SizedBox(height: AppSpacing.spaceMd),
                  Text(
                    'Historical orders keep the price and cost stored when each sale was recorded.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _addCategory() async {
    final controller = TextEditingController();
    final value = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.spaceLg,
          AppSpacing.spaceLg,
          AppSpacing.spaceLg,
          MediaQuery.viewInsetsOf(context).bottom + AppSpacing.spaceLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add category',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(hintText: 'Category name'),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Add Category'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (!mounted || value == null || value.isEmpty) return;
    if (widget.useBackend) {
      setState(() => _isSaving = true);
      final result = await sl<MenuRepository>().saveCategory(name: value);
      if (!mounted) return;
      final failure = result.getLeft().toNullable();
      if (failure == null) {
        await _loadCategories(select: value);
      } else {
        showToast(context, message: failure.message, type: ToastType.error);
      }
      if (mounted) setState(() => _isSaving = false);
      return;
    }
    setState(() {
      if (!_categories.contains(value)) _categories.add(value);
      _category = value;
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final duplicate =
        !widget.useBackend &&
        MenuMockData.items.any(
          (item) =>
              item.id != widget.item?.id &&
              item.name.toLowerCase() ==
                  _nameController.text.trim().toLowerCase(),
        );
    if (duplicate) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => const AppConfirmationDialog(
          title: 'Similar item already exists',
          message:
              'An item with this name is already on your menu. Save it anyway?',
          confirmLabel: 'Save Anyway',
          cancelLabel: 'Review',
          icon: AppIcons.content_copy_outlined,
        ),
      );
      if (proceed != true || !mounted) return;
    }

    setState(() => _isSaving = true);
    if (widget.useBackend) {
      final result = await sl<MenuRepository>().saveItem(
        MenuItemDraft(
          id: widget.item?.id,
          name: _nameController.text.trim(),
          categoryId: _categoryIds[_category],
          sellingPrice: _price,
          costPrice: _cost,
          description: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
          imagePath: widget.item?.imagePath,
        ),
      );
      if (!mounted) return;
      result.fold(
        (failure) {
          setState(() => _isSaving = false);
          showToast(context, message: failure.message, type: ToastType.error);
        },
        (_) {
          final item = widget.item;
          if (item == null) {
            Navigator.pop(context, true);
          } else {
            Navigator.pop(
              context,
              item.copyWith(
                name: _nameController.text.trim(),
                category: _category ?? 'Uncategorized',
                categoryId: _categoryIds[_category],
                sellingPrice: _price,
                estimatedCost: _cost,
                notes: _notesController.text.trim(),
              ),
            );
          }
        },
      );
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    final imagePath = context.read<ImagePickerBloc>().state.image?.path;
    final savedItem =
        widget.item?.copyWith(
          name: _nameController.text.trim(),
          category: _category,
          sellingPrice: _price,
          estimatedCost: _cost,
          notes: _notesController.text.trim(),
          imagePath: imagePath,
        ) ??
        MenuItem(
          id: 'menu-${DateTime.now().microsecondsSinceEpoch}',
          name: _nameController.text.trim(),
          category: _category!,
          sellingPrice: _price,
          estimatedCost: _cost,
          unitsSold: 0,
          revenue: 0,
          historicalCost: 0,
          ordersContainingItem: 0,
          notes: _notesController.text.trim(),
          imagePath: imagePath,
        );
    Navigator.pop(context, savedItem);
  }
}
