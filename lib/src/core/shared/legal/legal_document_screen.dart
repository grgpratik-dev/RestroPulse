import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/legal/legal_document.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Shows a [LegalDocument]: when it was last updated, an introduction, then
/// each section as a heading with its paragraphs and bullets. Reachable
/// signed in (Profile) or out (the sign-in footer).
class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({required this.document, super.key});

  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final body = AppTypography.bodyMedium.copyWith(
      color: AppColors.inkSecondary,
      height: 1.55,
    );

    return Scaffold(
      backgroundColor: AppColors.page,
      body: Column(
        children: [
          AppPageHeader(
            title: document.title,
            subtitle: 'Last updated ${document.lastUpdated}',
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.spaceMdLg,
                AppSpacing.spaceSm,
                AppSpacing.spaceMdLg,
                MediaQuery.paddingOf(context).bottom + AppSpacing.spaceXl,
              ),
              children: [
                Text(document.intro, style: body),
                for (final section in document.sections) ...[
                  const SizedBox(height: AppSpacing.spaceLg),
                  Semantics(
                    header: true,
                    child: Text(
                      section.heading,
                      style: AppTypography.titleMedium.copyWith(
                        color: AppColors.ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  for (final paragraph in section.paragraphs) ...[
                    const SizedBox(height: AppSpacing.spaceXs),
                    Text(paragraph, style: body),
                  ],
                  for (final bullet in section.bullets) ...[
                    const SizedBox(height: AppSpacing.spaceXs),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '•  ',
                          style: body.copyWith(color: AppColors.brand),
                        ),
                        Expanded(child: Text(bullet, style: body)),
                      ],
                    ),
                  ],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
