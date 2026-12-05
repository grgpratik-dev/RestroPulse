import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_image_picker_bottom_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/edit_restaurant_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_form_section.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_photo_editor.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_save_bar.dart';

/// The restaurant's name, phone, address and logo. Owners only. Expects an
/// [EditRestaurantCubit] above it; pops `true` once saved.
class EditRestaurantScreen extends StatelessWidget {
  const EditRestaurantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ImagePickerBloc>(),
      child: const _EditRestaurantForm(),
    );
  }
}

class _EditRestaurantForm extends StatefulWidget {
  const _EditRestaurantForm();

  @override
  State<_EditRestaurantForm> createState() => _EditRestaurantFormState();
}

class _EditRestaurantFormState extends State<_EditRestaurantForm> {
  /// The logo bucket's limit.

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ImagePickerBloc, ImagePickerState>(listener: _onPicked),
        BlocListener<EditRestaurantCubit, EditRestaurantState>(
          listener: _onState,
        ),
      ],
      child: BlocBuilder<EditRestaurantCubit, EditRestaurantState>(
        builder: (context, state) {
          final saving = state.action == ProfileFormAction.saving;
          final uploading = state.action == ProfileFormAction.uploading;
          final initials =
              context.read<RestaurantContextCubit>().state.context?.initials ??
              '';
          return Scaffold(
            backgroundColor: AppColors.page,
            body: Column(
              children: [
                const AppPageHeader(
                  title: 'Edit restaurant',
                  subtitle: 'How your restaurant appears in RestroPulse',
                ),
                Expanded(
                  child: switch (state.load) {
                    ProfileFormLoad.loading => const Center(
                      child: CircularProgressIndicator(color: AppColors.brand),
                    ),
                    ProfileFormLoad.failure => Center(
                      child: AppStateMessage(
                        icon: AppIcons.cloud_off_rounded,
                        title: 'Could not load the restaurant',
                        message:
                            state.message ??
                            'Check your connection and try again.',
                        actions: [
                          FilledButton(
                            onPressed: context.read<EditRestaurantCubit>().load,
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
                    ),
                    ProfileFormLoad.loaded => Form(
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
                          ProfilePhotoEditor(
                            initials: initials,
                            imageUrl: state.details?.logoUrl,
                            label: state.details?.logoUrl == null
                                ? 'Add logo'
                                : 'Change logo',
                            uploading: uploading,
                            onChange: () => showAppImagePickerBottomSheet(
                              context,
                              title: 'Restaurant logo',
                              maxWidth: 512,
                              maxHeight: 512,
                              imageQuality: 85,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.spaceMd),
                          ProfileFormSection(
                            title: 'Restaurant details',
                            description:
                                'Members see this name across RestroPulse.',
                            children: [
                              AppTextFormField(
                                key: const ValueKey(
                                  'edit-restaurant-name-field',
                                ),
                                labelText: 'Restaurant name',
                                controller: _name,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                maxLength: 80,
                                validator: (value) =>
                                    value == null || value.trim().isEmpty
                                    ? 'Enter the restaurant name'
                                    : null,
                              ),
                              AppTextFormField(
                                labelText: 'Business phone (optional)',
                                controller: _phone,
                                keyboardType: TextInputType.phone,
                                textInputAction: TextInputAction.next,
                                maxLength: 20,
                              ),
                              AppTextFormField(
                                key: const ValueKey(
                                  'edit-restaurant-location-field',
                                ),
                                labelText: 'Address (optional)',
                                hintText: 'Street, area and city',
                                controller: _address,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.done,
                                maxLength: 160,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  },
                ),
              ],
            ),
            bottomNavigationBar: state.load == ProfileFormLoad.loaded
                ? ProfileSaveBar(
                    label: 'Save changes',
                    saving: saving,
                    onSave: uploading ? null : _save,
                  )
                : null,
          );
        },
      ),
    );
  }

  void _onState(BuildContext context, EditRestaurantState state) {
    final details = state.details;
    if (!_filled && details != null) {
      _filled = true;
      _name.text = details.name;
      _phone.text = details.phone ?? '';
      _address.text = details.address ?? '';
    }
    switch (state.action) {
      case ProfileFormAction.saved:
        showToast(
          context,
          message: 'Restaurant updated',
          type: ToastType.success,
        );
        context.pop(true);
      case ProfileFormAction.uploaded:
        showToast(context, message: 'Logo updated', type: ToastType.success);
      case ProfileFormAction.failure:
        showToast(
          context,
          message: state.message ?? 'Could not save the restaurant.',
          type: ToastType.error,
        );
      case ProfileFormAction.idle:
      case ProfileFormAction.saving:
      case ProfileFormAction.uploading:
        break;
    }
  }

  Future<void> _onPicked(BuildContext context, ImagePickerState state) async {
    final file = state.image;
    if (state.status != ImagePickerStatus.success || file == null) return;
    final cubit = context.read<EditRestaurantCubit>();
    // Shrink and compress on the phone before uploading.
    final photo = await optimizePickedPhotoPair(
      file,
      full: PhotoSizes.logo,
      thumb: PhotoSizes.logoThumb,
    );
    if (!context.mounted) return;
    if (photo == null) {
      showToast(
        context,
        message: 'That file is not a photo we can use. Try another.',
        type: ToastType.error,
      );
      return;
    }
    await cubit.uploadLogo(photo);
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<EditRestaurantCubit>().save(
      name: _name.text,
      phone: _phone.text,
      address: _address.text,
    );
  }
}
