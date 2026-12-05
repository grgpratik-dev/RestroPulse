import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/delete_account_cubit.dart';

/// Opens the sheet that confirms deleting the account. Resolves true once
/// the account is deleted (the person is signed out by then).
Future<bool> showDeleteAccountSheet(
  BuildContext context, {
  required bool isOwner,
}) async {
  final deleted = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (_) => BlocProvider(
      create: (_) => sl<DeleteAccountCubit>(),
      child: DeleteAccountSheet(isOwner: isOwner),
    ),
  );
  return deleted ?? false;
}

/// Says what deleting the account removes, and asks for the word DELETE
/// before the button works: the typing guards against a stray tap, since
/// nothing can be brought back. An owner is told the restaurant goes too.
class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({required this.isOwner, super.key});

  final bool isOwner;

  /// What has to be typed. Case and surrounding spaces are ignored.
  static const confirmation = 'DELETE';

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  final _controller = TextEditingController();

  bool get _confirmed =>
      _controller.text.trim().toUpperCase() == DeleteAccountSheet.confirmation;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final consequences = widget.isOwner
        ? const [
            'Your restaurant is deleted with everything in it: menu, sales, '
                'costs, photos and receipts.',
            'Everyone you added loses access to it.',
            'Your profile and photo are deleted.',
          ]
        : const [
            'Your profile and photo are deleted.',
            'You lose access to the restaurant.',
            'Sales and costs you recorded stay with the restaurant.',
          ];

    return BlocConsumer<DeleteAccountCubit, DeleteAccountState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == DeleteAccountStatus.success) {
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        final deleting = state.status == DeleteAccountStatus.deleting;
        return PopScope(
          // Once it is under way the sheet stays until there is an answer.
          canPop: !deleting,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.spaceLg,
                AppSpacing.space2xs,
                AppSpacing.spaceLg,
                MediaQuery.viewInsetsOf(context).bottom + AppSpacing.spaceMd,
              ),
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
                        color: AppColors.chilliSoft,
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: const AppIcon(
                        AppIcons.delete_outline_rounded,
                        size: 26,
                        color: AppColors.chilliInk,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceSm),
                  Text(
                    'Delete your account?',
                    style: AppTypography.titleLarge.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space2xs),
                  Text(
                    "This is permanent and can't be undone.",
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  for (final line in consequences)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.space2xs,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '•  ',
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.chilliInk,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              line,
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.inkSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: AppSpacing.spaceSm),
                  AppTextFormField(
                    key: const ValueKey('delete-account-confirm-field'),
                    labelText:
                        'Type ${DeleteAccountSheet.confirmation} to confirm',
                    controller: _controller,
                    enabled: !deleting,
                    autocorrect: false,
                    textCapitalization: TextCapitalization.characters,
                    textInputAction: TextInputAction.done,
                    onChanged: (_) => setState(() {}),
                  ),
                  if (state.status == DeleteAccountStatus.failure) ...[
                    const SizedBox(height: AppSpacing.space2xs),
                    Text(
                      state.message ?? "Couldn't delete your account.",
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.chilliInk,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.spaceMd),
                  SizedBox(
                    height: 52,
                    child: FilledButton(
                      key: const ValueKey('delete-account-confirm'),
                      onPressed: _confirmed && !deleting
                          ? context.read<DeleteAccountCubit>().delete
                          : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.chilliInk,
                        shape: const StadiumBorder(),
                      ),
                      child: deleting
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.white,
                              ),
                            )
                          : Text(
                              widget.isOwner
                                  ? 'Delete account and restaurant'
                                  : 'Delete account',
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    child: TextButton(
                      onPressed: deleting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.inkSecondary,
                      ),
                      child: const Text('Keep my account'),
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
}
