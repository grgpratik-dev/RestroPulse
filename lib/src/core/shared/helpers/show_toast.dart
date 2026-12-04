import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Shows a themed toast.
///
/// Built on `FToast`, which renders a Flutter widget into an overlay and
/// queues messages. Deliberately not `Fluttertoast.showToast`: that path is
/// a native toast, and on Android 11+ every styling property is ignored.
///
/// Call it from a `BlocListener` or widget code, never from a cubit.
void showToast(
  BuildContext context, {
  required String message,
  ToastType type = ToastType.info,
  Duration duration = const Duration(seconds: 2),
}) {
  FToast()
    ..init(context)
    ..removeQueuedCustomToasts()
    ..showToast(
      toastDuration: duration,
      gravity: ToastGravity.TOP,
      child: _ToastBody(message: message, type: type),
    );
}

class _ToastBody extends StatelessWidget {
  const _ToastBody({required this.message, required this.type});

  final String message;
  final ToastType type;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (type) {
      ToastType.error => (
        AppColors.expenseSurface,
        AppColors.expenseForeground,
        AppColors.expenseBorder,
      ),
      ToastType.success => (
        AppColors.successSurface,
        AppColors.successStrong,
        AppColors.mintChip,
      ),
      ToastType.warning => (
        AppColors.warningSurface,
        AppColors.warningStrong,
        AppColors.warningBorder,
      ),
      ToastType.info => (
        AppColors.infoSurface,
        AppColors.infoForeground,
        AppColors.infoSurfaceSoft,
      ),
    };

    final icon = switch (type) {
      ToastType.success => AppIcons.check_circle_rounded,
      // The colour carries the meaning for both error and warning states.
      ToastType.error || ToastType.warning => AppIcons.warning_amber_rounded,
      ToastType.info => AppIcons.info_outline_rounded,
    };

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceLg),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spaceMd,
        vertical: AppSpacing.spaceSm,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: AppColors.ink.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(
            icon,
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
          ),
          const SizedBox(width: AppSpacing.spaceSm),
          Flexible(
            child: Text(
              message,
              style: AppTypography.labelMedium.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}
