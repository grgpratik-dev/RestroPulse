import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

enum SalesEntryType { singleOrder, batchEntry }

Future<SalesEntryType?> showSalesEntryTypeSheet(BuildContext context) {
  return showModalBottomSheet<SalesEntryType>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.page,
    builder: (context) => const _SalesEntryTypeSheet(),
  );
}

class _SalesEntryTypeSheet extends StatelessWidget {
  const _SalesEntryTypeSheet();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.spaceMd,
          0,
          AppSpacing.spaceMd,
          AppSpacing.spaceLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space2xs,
              ),
              child: Text(
                'Record sales',
                style: AppTypography.headlineSmall.copyWith(
                  color: AppColors.ink,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space2xs),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space2xs,
              ),
              child: Text(
                'Choose how you want to enter sales.',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.inkMuted,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            _EntryOption(
              icon: AppIcons.navSales,
              title: 'Single order',
              subtitle: 'One customer’s order, as it happens.',
              primary: true,
              onTap: () => Navigator.pop(context, SalesEntryType.singleOrder),
            ),
            const SizedBox(height: AppSpacing.spaceSm),
            _EntryOption(
              icon: AppIcons.playlist_add_rounded,
              title: 'Batch entry',
              subtitle: 'Several bills in one go, saved together.',
              onTap: () => Navigator.pop(context, SalesEntryType.batchEntry),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryOption extends StatelessWidget {
  const _EntryOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.primary = false,
  });

  final AppIconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  /// The usual choice: drawn on brand green.
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final foreground = primary ? AppColors.white : AppColors.ink;
    return Semantics(
      button: true,
      label: '$title. $subtitle',
      excludeSemantics: true,
      child: Material(
        color: primary ? AppColors.brandDeep : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.spaceMd),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: primary ? AppColors.saffron : AppColors.brandSoft,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: AppIcon(
                    icon,
                    size: 26,
                    color: primary ? AppColors.onSaffron : AppColors.brand,
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTypography.titleMedium.copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: AppTypography.bodySmall.copyWith(
                          color: primary
                              ? AppColors.onBrandMuted
                              : AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                AppIcon(
                  AppIcons.navChevron,
                  size: 20,
                  color: primary ? AppColors.onBrandMuted : AppColors.inkMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
