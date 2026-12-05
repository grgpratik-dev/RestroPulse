import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// The receipt photo in the expense form: a new one picked ([newBytes]),
/// the one already stored ([existingUrl]), or a button to add one.
class ExpenseReceiptField extends StatelessWidget {
  const ExpenseReceiptField({
    required this.onAdd,
    required this.onRemove,
    this.newBytes,
    this.existingUrl,
    this.hasExisting = false,
    this.enabled = true,
    super.key,
  });

  final Uint8List? newBytes;
  final String? existingUrl;

  /// The expense has a stored receipt (its link may still be loading).
  final bool hasExisting;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final bytes = newBytes;
    final url = existingUrl;
    if (bytes == null && !hasExisting) {
      return OutlinedButton.icon(
        key: const ValueKey('expense-add-receipt-button'),
        onPressed: enabled ? onAdd : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.brand,
          side: const BorderSide(color: AppColors.border),
          shape: const StadiumBorder(),
          minimumSize: const Size.fromHeight(48),
        ),
        icon: const AppIcon(
          AppIcons.camera_alt_outlined,
          size: 20,
          color: AppColors.brand,
        ),
        label: const Text('Add receipt photo'),
      );
    }
    final Widget image = bytes != null
        ? Image.memory(bytes, fit: BoxFit.cover)
        : url != null
        ? Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const _ReceiptIcon(),
          )
        : const _ReceiptIcon();
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: SizedBox.square(dimension: 64, child: image),
        ),
        const SizedBox(width: AppSpacing.spaceSm),
        Expanded(
          child: Text(
            bytes != null ? 'New receipt, saved with the expense' : 'Receipt',
            style: AppTypography.bodyMedium.copyWith(color: AppColors.ink),
          ),
        ),
        TextButton(
          onPressed: enabled ? onAdd : null,
          style: TextButton.styleFrom(foregroundColor: AppColors.brand),
          child: const Text('Replace'),
        ),
        TextButton(
          key: const ValueKey('expense-remove-receipt-button'),
          onPressed: enabled ? onRemove : null,
          style: TextButton.styleFrom(foregroundColor: AppColors.chilliInk),
          child: const Text('Remove'),
        ),
      ],
    );
  }
}

class _ReceiptIcon extends StatelessWidget {
  const _ReceiptIcon();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.brandSoft,
      child: Center(
        child: AppIcon(
          AppIcons.receipt_long_outlined,
          size: 26,
          color: AppColors.brand,
        ),
      ),
    );
  }
}
