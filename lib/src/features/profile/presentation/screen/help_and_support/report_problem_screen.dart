import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/report_problem_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_form_section.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_save_bar.dart';

/// Tell the RestroPulse team what went wrong. Expects a
/// [ReportProblemCubit] above it.
class ReportProblemScreen extends StatefulWidget {
  const ReportProblemScreen({super.key});

  @override
  State<ReportProblemScreen> createState() => _ReportProblemScreenState();
}

class _ReportProblemScreenState extends State<ReportProblemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _subject = TextEditingController();
  final _description = TextEditingController();
  SupportArea? _area;

  @override
  void dispose() {
    _subject.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReportProblemCubit, ReportProblemState>(
      listener: (context, state) {
        if (state.status == ReportProblemStatus.failure) {
          showToast(
            context,
            message: state.message ?? 'Could not send your report.',
            type: ToastType.error,
          );
        }
      },
      builder: (context, state) {
        final sent = state.status == ReportProblemStatus.sent;
        return Scaffold(
          backgroundColor: AppColors.page,
          body: Column(
            children: [
              const AppPageHeader(title: 'Report a problem'),
              Expanded(child: sent ? const _Sent() : _form(state)),
            ],
          ),
          bottomNavigationBar: sent
              ? ProfileSaveBar(
                  label: 'Back to help',
                  saving: false,
                  onSave: () => Navigator.of(context).pop(),
                )
              : ProfileSaveBar(
                  label: 'Send report',
                  saving: state.status == ReportProblemStatus.sending,
                  onSave: _send,
                ),
        );
      },
    );
  }

  Widget _form(ReportProblemState state) {
    return Form(
      key: _formKey,
      child: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.spaceMd,
          AppSpacing.spaceXs,
          AppSpacing.spaceMd,
          AppSpacing.spaceLg,
        ),
        children: [
          ProfileFormSection(
            title: 'Where is the problem?',
            children: [
              FormField<SupportArea>(
                validator: (_) => _area == null ? 'Choose an area' : null,
                builder: (field) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppSpacing.spaceXs,
                      runSpacing: AppSpacing.spaceXs,
                      children: [
                        for (final area in SupportArea.values)
                          AppChoicePill(
                            key: ValueKey('support-area-${area.name}'),
                            label: area.label,
                            selected: _area == area,
                            onTap: () {
                              setState(() => _area = area);
                              field.didChange(area);
                            },
                          ),
                      ],
                    ),
                    if (field.hasError)
                      Padding(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.space2xs,
                        ),
                        child: Text(
                          field.errorText!,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          ProfileFormSection(
            title: 'What happened?',
            description: 'What you did, what you expected, and what you saw.',
            children: [
              AppTextFormField(
                key: const ValueKey('report-subject-field'),
                labelText: 'Subject',
                controller: _subject,
                textCapitalization: TextCapitalization.sentences,
                maxLength: 120,
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Add a short subject'
                    : null,
              ),
              AppTextFormField(
                key: const ValueKey('report-description-field'),
                labelText: 'Details',
                controller: _description,
                textCapitalization: TextCapitalization.sentences,
                minLines: 4,
                maxLines: 8,
                maxLength: 2000,
                validator: (value) => value == null || value.trim().length < 10
                    ? 'Describe the problem in a few words'
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _send() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<ReportProblemCubit>().send(
      area: _area!,
      subject: _subject.text,
      description: _description.text,
    );
  }
}

class _Sent extends StatelessWidget {
  const _Sent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.brandSoft,
                shape: BoxShape.circle,
              ),
              child: const AppIcon(
                AppIcons.check_rounded,
                size: 40,
                color: AppColors.brand,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            Text(
              'Report sent',
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceXs),
            Text(
              'Thanks for telling us. We read every report.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
