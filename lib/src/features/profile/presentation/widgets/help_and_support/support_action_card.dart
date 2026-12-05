import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// "Still need help?" with Report a problem and Email support.
class SupportActionCard extends StatelessWidget {
  const SupportActionCard({
    required this.onEmailSupport,
    required this.onReportProblem,
    super.key,
  });

  final VoidCallback onEmailSupport;
  final VoidCallback onReportProblem;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Still need help?',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            'Tell us what went wrong and we will look into it.',
            style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: AppSpacing.spaceMd),
          SizedBox(
            height: 48,
            child: FilledButton.icon(
              key: const ValueKey('report-problem-button'),
              onPressed: onReportProblem,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.brand,
                shape: const StadiumBorder(),
              ),
              icon: const AppIcon(
                AppIcons.bug_report_outlined,
                size: 20,
                color: AppColors.white,
              ),
              label: const Text('Report a problem'),
            ),
          ),
          const SizedBox(height: AppSpacing.spaceXs),
          SizedBox(
            height: 48,
            child: TextButton.icon(
              onPressed: onEmailSupport,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.brand,
                shape: const StadiumBorder(),
              ),
              icon: const AppIcon(
                AppIcons.email_outlined,
                size: 20,
                color: AppColors.brand,
              ),
              label: const Text('Email support'),
            ),
          ),
        ],
      ),
    );
  }
}
