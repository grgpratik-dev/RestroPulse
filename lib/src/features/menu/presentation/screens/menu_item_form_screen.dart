import 'package:flutter/material.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_dish_photo_field.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/core/shared/widgets/app_image_picker_bottom_sheet.dart';
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/app_option_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_select_field.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_form_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_category_editor_sheet.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_cost_preview.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_cost_warning.dart';

/// Adds or edits a menu item. Expects a [MenuItemFormCubit] above it. Pops
/// the saved [MenuItemDraft] on success.
class MenuItemFormScreen extends StatefulWidget {
  const MenuItemFormScreen({this.item, super.key});

  final MenuItem? item;

  @override
  State<MenuItemFormScreen> createState() => _MenuItemFormScreenState();
}

const _uncategorized = '';

class _MenuItemFormScreenState extends State<MenuItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _costController;
  late final TextEditingController _notesController;
  late String _categoryId;

  /// A newly picked photo, optimized (full + thumbnail); uploaded on save.
  PhotoPair? _newPhoto;

  /// The owner removed the dish's current photo.
  bool _removePhoto = false;
  bool _preparingPhoto = false;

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
      text: item == null || !item.hasEstimatedCost
          ? ''
          : item.estimatedCost.toStringAsFixed(2),
    );
    _notesController = TextEditingController(text: item?.notes);
    _categoryId = item?.categoryId ?? _uncategorized;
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
      listener: _onPicked,
      child: _form(context),
    );
  }

  Widget _form(BuildContext context) {
    return BlocConsumer<MenuItemFormCubit, MenuItemFormState>(
      listenWhen: (previous, current) =>
          previous.submit != current.submit ||
          previous.createdCategoryId != current.createdCategoryId,
      listener: (context, state) {
        if (state.createdCategoryId != null &&
            state.createdCategoryId != _categoryId &&
            state.submit == MenuItemFormSubmit.idle) {
          setState(() => _categoryId = state.createdCategoryId!);
        }
        switch (state.submit) {
          case MenuItemFormSubmit.saved:
            showToast(
              context,
              message: _isEditing ? 'Dish updated' : 'Dish added',
              type: ToastType.success,
            );
            Navigator.pop(context, _draft());
          case MenuItemFormSubmit.savedWithoutPhoto:
            showToast(
              context,
              message:
                  'Dish saved, but the photo did not upload. Try '
                  'again from Edit.',
              type: ToastType.warning,
            );
            Navigator.pop(context, _draft());
          case MenuItemFormSubmit.failure:
            showToast(
              context,
              message: state.message ?? 'Could not save the dish.',
              type: ToastType.error,
            );
          case MenuItemFormSubmit.idle:
          case MenuItemFormSubmit.saving:
            break;
        }
      },
      builder: (context, state) {
        final saving = state.submit == MenuItemFormSubmit.saving;
        final knownIds = {for (final c in state.categories) c.id};
        // Until categories load, keep the item's own category selectable.
        final keepCurrent =
            _categoryId != _uncategorized && !knownIds.contains(_categoryId);
        return Scaffold(
          backgroundColor: AppColors.page,
          body: Column(
            children: [
              AppPageHeader(
                title: _isEditing ? 'Edit dish' : 'Add a dish',
                subtitle: _isEditing
                    ? 'Changes apply to future orders'
                    : 'The basics now; refine them anytime',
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
                      MenuDishPhotoField(
                        newBytes: _newPhoto?.thumb,
                        currentUrl: _removePhoto ? null : widget.item?.thumbUrl,
                        preparing: _preparingPhoto,
                        enabled: !saving,
                        onPick: () => showAppImagePickerBottomSheet(
                          context,
                          title: 'Dish photo',
                        ),
                        onRemove: () => setState(() {
                          _newPhoto = null;
                          _removePhoto = widget.item?.imagePath != null;
                        }),
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      _FormSection(
                        title: 'The dish',
                        children: [
                          AppTextFormField(
                            labelText: 'Dish name',
                            hintText: 'e.g. Chicken Momo',
                            controller: _nameController,
                            textCapitalization: TextCapitalization.words,
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                ? 'Enter the dish name'
                                : null,
                          ),
                          AppSelectField<String>(
                            key: const ValueKey('menu-item-category-field'),
                            label: 'Category',
                            sheetTitle: 'Choose a category',
                            value: _categoryId,
                            enabled: !saving,
                            options: [
                              const AppSelectOption(
                                value: _uncategorized,
                                label: 'Uncategorized',
                              ),
                              if (keepCurrent)
                                AppSelectOption(
                                  value: _categoryId,
                                  label: widget.item?.category ?? 'Category',
                                ),
                              for (final category in state.categories)
                                AppSelectOption(
                                  value: category.id,
                                  label: category.name,
                                ),
                            ],
                            actionLabel: 'New category',
                            onAction: _promptNewCategory,
                            onChanged: (value) =>
                                setState(() => _categoryId = value),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      _FormSection(
                        title: 'Price and cost',
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: AppTextFormField(
                                  labelText: 'Selling price',
                                  controller: _priceController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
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
                                  labelText: 'Cost to make',
                                  controller: _costController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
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
                                    return cost < 0
                                        ? 'Cannot be negative'
                                        : null;
                                  },
                                ),
                              ),
                            ],
                          ),
                          if (_cost > _price && _price > 0)
                            const MenuCostWarning(),
                          MenuCostPreview(
                            sellingPrice: _price,
                            estimatedCost: _cost,
                          ),
                          if (_isEditing)
                            Text(
                              'Past orders keep the price and cost stored '
                              'when each sale was recorded.',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.inkMuted,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      _FormSection(
                        title: 'Notes',
                        children: [
                          AppTextFormField(
                            labelText: 'Notes (optional)',
                            hintText: 'A short note about this dish',
                            controller: _notesController,
                            minLines: 3,
                            maxLines: 5,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            minimum: const EdgeInsets.fromLTRB(
              AppSpacing.spaceMd,
              AppSpacing.spaceXs,
              AppSpacing.spaceMd,
              AppSpacing.spaceMd,
            ),
            child: SizedBox(
              height: 52,
              child: FilledButton(
                key: const ValueKey('save-dish-button'),
                onPressed: saving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.brand,
                  shape: const StadiumBorder(),
                ),
                child: saving
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : Text(_isEditing ? 'Save changes' : 'Add dish'),
              ),
            ),
          ),
        );
      },
    );
  }

  MenuItemDraft _draft() {
    final notes = _notesController.text.trim();
    return MenuItemDraft(
      id: widget.item?.id,
      name: _nameController.text.trim(),
      categoryId: _categoryId == _uncategorized ? null : _categoryId,
      sellingPrice: _price,
      costPrice: _cost,
      description: notes.isEmpty ? null : notes,
    );
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<MenuItemFormCubit>().save(
      _draft(),
      photo: _newPhoto,
      // Only an existing photo can be removed.
      removePhoto: _removePhoto && widget.item?.imagePath != null,
    );
  }

  /// Shrinks the picked photo to a full size and a thumbnail on the phone,
  /// so the upload is small and lists load the small one.
  Future<void> _onPicked(BuildContext context, ImagePickerState state) async {
    final file = state.image;
    if (state.status != ImagePickerStatus.success || file == null) return;
    setState(() => _preparingPhoto = true);
    final photo = await optimizePickedPhotoPair(
      file,
      full: PhotoSizes.dishFull,
      thumb: PhotoSizes.dishThumb,
    );
    if (!context.mounted) return;
    setState(() {
      _preparingPhoto = false;
      if (photo != null) {
        _newPhoto = photo;
        _removePhoto = false;
      }
    });
    if (photo == null) {
      showToast(
        context,
        message: 'That file is not a photo we can use. Try another.',
        type: ToastType.error,
      );
    }
  }

  Future<void> _promptNewCategory() async {
    final cubit = context.read<MenuItemFormCubit>();
    final name = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (_) => MenuCategoryEditorSheet(
        existingNames: {
          for (final category in cubit.state.categories)
            category.name.toLowerCase(),
        },
      ),
    );
    if (name == null || name.isEmpty) return;
    await cubit.addCategory(name);
  }
}

/// A titled white card holding a group of fields, spaced evenly.
class _FormSection extends StatelessWidget {
  const _FormSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          for (final child in children) ...[
            const SizedBox(height: AppSpacing.spaceSm),
            child,
          ],
        ],
      ),
    );
  }
}
