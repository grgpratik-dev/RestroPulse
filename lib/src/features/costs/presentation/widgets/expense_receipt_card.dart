import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// The expense's receipt photo; tap to see it full screen. [url] is null
/// while its link loads.
class ExpenseReceiptCard extends StatelessWidget {
  const ExpenseReceiptCard({required this.url, super.key});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final link = url;
    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.spaceSm),
      onTap: link == null ? null : () => _open(context, link),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: SizedBox.square(
              dimension: 72,
              child: link == null
                  ? const ColoredBox(
                      color: AppColors.surfaceMuted,
                      child: Center(
                        child: SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    )
                  : Image.network(
                      link,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: AppColors.brandSoft,
                        child: Center(
                          child: AppIcon(
                            AppIcons.receipt_long_outlined,
                            size: 26,
                            color: AppColors.brand,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          const SizedBox(width: AppSpacing.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Receipt',
                  style: AppTypography.titleSmall.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Tap to view',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          const AppIcon(
            AppIcons.chevron_right_rounded,
            size: 20,
            color: AppColors.inkMuted,
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, String link) {
    showDialog<void>(
      context: context,
      barrierColor: AppColors.black.withValues(alpha: 0.9),
      builder: (dialogContext) => GestureDetector(
        onTap: () => Navigator.of(dialogContext).pop(),
        child: InteractiveViewer(
          child: Center(child: Image.network(link, fit: BoxFit.contain)),
        ),
      ),
    );
  }
}
