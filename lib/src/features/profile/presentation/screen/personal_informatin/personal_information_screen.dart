import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/image_optimizer.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_image_picker_bottom_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/edit_restaurant_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/personal_info_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_form_section.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_photo_editor.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/delete_account_sheet.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_save_bar.dart';

/// The signed-in person's name, phone and photo. The email comes from
/// their sign-in and cannot be changed here. Expects a [PersonalInfoCubit]
/// above it; pops once saved.
class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({this.isOwner = false, super.key});

  /// Owners are told that deleting their account deletes the restaurant.
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ImagePickerBloc>(),
      child: _PersonalInformationForm(isOwner: isOwner),
    );
  }
}

class _PersonalInformationForm extends StatefulWidget {
  const _PersonalInformationForm({required this.isOwner});

  final bool isOwner;

  @override
  State<_PersonalInformationForm> createState() =>
      _PersonalInformationFormState();
}

class _PersonalInformationFormState extends State<_PersonalInformationForm> {
  /// The avatar bucket's limit.

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ImagePickerBloc, ImagePickerState>(listener: _onPicked),
        BlocListener<PersonalInfoCubit, PersonalInfoState>(listener: _onState),
      ],
      child: BlocBuilder<PersonalInfoCubit, PersonalInfoState>(
        builder: (context, state) {
          final account = state.account;
          final saving = state.action == ProfileFormAction.saving;
          final uploading = state.action == ProfileFormAction.uploading;
          return Scaffold(
            backgroundColor: AppColors.page,
            body: Column(
              children: [
                const AppPageHeader(
                  title: 'Personal information',
                  subtitle: 'How members see you',
                ),
                Expanded(
                  child: switch (state.load) {
                    ProfileFormLoad.loading => const Center(
                      child: CircularProgressIndicator(color: AppColors.brand),
                    ),
                    ProfileFormLoad.failure => Center(
                      child: AppStateMessage(
                        icon: AppIcons.cloud_off_rounded,
                        title: 'Could not load your details',
                        message:
                            state.message ??
                            'Check your connection and try again.',
                        actions: [
                          FilledButton(
                            onPressed: context.read<PersonalInfoCubit>().load,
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
                            initials: _initials(account?.fullName),
                            imageUrl: account?.avatarUrl,
                            label: account?.avatarUrl == null
                                ? 'Add photo'
                                : 'Change photo',
                            uploading: uploading,
                            onChange: () => showAppImagePickerBottomSheet(
                              context,
                              title: 'Profile photo',
                              maxWidth: 512,
                              maxHeight: 512,
                              imageQuality: 85,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.spaceMd),
                          ProfileFormSection(
                            title: 'About you',
                            children: [
                              AppTextFormField(
                                key: const ValueKey('personal-name-field'),
                                labelText: 'Full name',
                                controller: _name,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                maxLength: 80,
                                validator: (value) =>
                                    value == null || value.trim().isEmpty
                                    ? 'Enter your name'
                                    : null,
                              ),
                              AppTextFormField(
                                labelText: 'Phone (optional)',
                                controller: _phone,
                                keyboardType: TextInputType.phone,
                                maxLength: 20,
                              ),
                              AppTextFormField(
                                labelText: 'Email',
                                initialValue: account?.email ?? '',
                                readOnly: true,
                                enabled: false,
                                suffixIcon: const AppIcon(
                                  AppIcons.lock_outline_rounded,
                                  size: 20,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.spaceLg),
                          // Out of the way at the bottom, but where store
                          // reviewers and people expect it.
                          Center(
                            child: TextButton.icon(
                              key: const ValueKey('delete-account-button'),
                              onPressed: saving || uploading
                                  ? null
                                  : () => _deleteAccount(context),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.chilliInk,
                              ),
                              icon: const AppIcon(
                                AppIcons.delete_outline_rounded,
                                size: 18,
                                color: AppColors.chilliInk,
                              ),
                              label: const Text('Delete account'),
                            ),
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

  void _onState(BuildContext context, PersonalInfoState state) {
    final account = state.account;
    if (!_filled && account != null) {
      _filled = true;
      _name.text = account.fullName ?? '';
      _phone.text = account.phone ?? '';
    }
    switch (state.action) {
      case ProfileFormAction.saved:
        showToast(context, message: 'Details saved', type: ToastType.success);
        context.pop(true);
      case ProfileFormAction.uploaded:
        showToast(context, message: 'Photo updated', type: ToastType.success);
      case ProfileFormAction.failure:
        showToast(
          context,
          message: state.message ?? 'Could not save your details.',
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
    final cubit = context.read<PersonalInfoCubit>();
    // Shrink and compress on the phone before uploading.
    final photo = await optimizePickedPhotoPair(
      file,
      full: PhotoSizes.avatar,
      thumb: PhotoSizes.avatarThumb,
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
    await cubit.uploadAvatar(photo);
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final deleted = await showDeleteAccountSheet(
      context,
      isOwner: widget.isOwner,
    );
    // The session is gone, so the router is already heading to sign-in;
    // say why if this screen is still up.
    if (deleted && context.mounted) {
      showToast(
        context,
        message: 'Your account has been deleted.',
        type: ToastType.success,
      );
    }
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<PersonalInfoCubit>().save(
      fullName: _name.text,
      phone: _phone.text,
    );
  }

  static String _initials(String? name) {
    final words = (name ?? '').trim().split(RegExp(r'\s+'))
      ..removeWhere((word) => word.isEmpty);
    return words.take(2).map((word) => word[0].toUpperCase()).join();
  }
}
