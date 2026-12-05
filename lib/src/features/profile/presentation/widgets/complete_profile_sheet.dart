import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_completion_cubit.dart';

/// Opens the "What should we call you?" sheet over [context], which must
/// have a [ProfileCompletionCubit] above it.
Future<void> showCompleteProfileSheet(BuildContext context) {
  final cubit = context.read<ProfileCompletionCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) =>
        BlocProvider.value(value: cubit, child: const CompleteProfileSheet()),
  );
}

/// Name (required) and phone (optional) for someone who has not given a
/// name yet. "Later" closes it; it is asked again next time.
class CompleteProfileSheet extends StatefulWidget {
  const CompleteProfileSheet({super.key});

  @override
  State<CompleteProfileSheet> createState() => _CompleteProfileSheetState();
}

class _CompleteProfileSheetState extends State<CompleteProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  late final _phone = TextEditingController(
    text: context.read<ProfileCompletionCubit>().state.phone,
  );

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCompletionCubit, ProfileCompletionState>(
      listenWhen: (previous, current) => previous.submit != current.submit,
      listener: (context, state) {
        switch (state.submit) {
          case ProfileCompletionSubmit.saved:
            showToast(
              context,
              message: 'Thanks, ${_name.text.trim().split(' ').first}!',
              type: ToastType.success,
            );
            Navigator.of(context).pop();
          case ProfileCompletionSubmit.failure:
            showToast(
              context,
              message: state.message ?? 'Could not save your name.',
              type: ToastType.error,
            );
          case ProfileCompletionSubmit.idle:
          case ProfileCompletionSubmit.saving:
            break;
        }
      },
      builder: (context, state) {
        final saving = state.submit == ProfileCompletionSubmit.saving;
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.spaceLg,
              AppSpacing.space2xs,
              AppSpacing.spaceLg,
              MediaQuery.viewInsetsOf(context).bottom + AppSpacing.spaceMd,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 52,
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.brandSoft,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: const AppIcon(
                        AppIcons.person_outline_rounded,
                        size: 26,
                        color: AppColors.brand,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceSm),
                  Text(
                    'What should we call you?',
                    style: AppTypography.titleLarge.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space2xs),
                  Text(
                    'Your team sees this name in Members & Access.',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  AppTextFormField(
                    key: const ValueKey('complete-profile-name'),
                    labelText: 'Your name',
                    hintText: 'e.g. Asha Rai',
                    controller: _name,
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    maxLength: 80,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter your name'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.spaceSm),
                  AppTextFormField(
                    labelText: 'Phone (optional)',
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    maxLength: 20,
                    onFieldSubmitted: (_) => _save(),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  SizedBox(
                    height: 52,
                    child: FilledButton(
                      key: const ValueKey('complete-profile-save'),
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
                          : const Text('Continue'),
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    child: TextButton(
                      onPressed: saving
                          ? null
                          : () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.inkSecondary,
                      ),
                      child: const Text('Later'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ProfileCompletionCubit>().save(
      fullName: _name.text,
      phone: _phone.text,
    );
  }
}
