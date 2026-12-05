import 'package:flutter/material.dart';
import 'package:restropulse/gen/fonts.gen.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';

/// Application-wide Material theme configuration.
abstract final class AppTheme {
  static final ThemeData light = _create();

  static ThemeData _create() {
    final generatedScheme = ColorScheme.fromSeed(
      seedColor: AppColors.brand,
      brightness: Brightness.light,
    );
    final colorScheme = generatedScheme.copyWith(
      primary: AppColors.brand,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.brandSoft,
      onPrimaryContainer: AppColors.brandDeep,
      secondary: AppColors.saffron,
      onSecondary: AppColors.onSaffron,
      secondaryContainer: AppColors.saffronSoft,
      onSecondaryContainer: AppColors.saffronInk,
      tertiary: AppColors.chilli,
      tertiaryContainer: AppColors.chilliSoft,
      onTertiaryContainer: AppColors.chilliInk,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkMuted,
      surfaceContainerHighest: AppColors.surfaceMuted,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
      error: AppColors.error,
    );
    const buttonRadius = BorderRadius.all(Radius.circular(AppRadius.md));

    return ThemeData(
      fontFamily: FontFamily.plusJakartaSans,
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.page,
      textTheme: AppTypography.textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.page,
        surfaceTintColor: AppColors.page,

        titleTextStyle: AppTypography.headlineSmall.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spaceMd,
          vertical: AppSpacing.spaceMd,
        ),
        border: const OutlineInputBorder(borderRadius: buttonRadius),
        enabledBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        hintStyle: AppTypography.bodyLarge.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        labelStyle: AppTypography.bodyMedium.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        errorStyle: AppTypography.bodySmall.copyWith(color: colorScheme.error),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: const RoundedRectangleBorder(borderRadius: buttonRadius),
          textStyle: AppTypography.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brand,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          textStyle: AppTypography.labelLarge,
          shape: const RoundedRectangleBorder(borderRadius: buttonRadius),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: const RoundedRectangleBorder(borderRadius: buttonRadius),
          side: BorderSide(color: colorScheme.outline),
          textStyle: AppTypography.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: const RoundedRectangleBorder(borderRadius: buttonRadius),
          textStyle: AppTypography.labelLarge,
        ),
      ),
      listTileTheme: ListTileThemeData(
        titleTextStyle: AppTypography.titleMedium.copyWith(
          color: colorScheme.onSurface,
        ),
        subtitleTextStyle: AppTypography.bodyMedium.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        leadingAndTrailingTextStyle: AppTypography.labelLarge.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        labelStyle: AppTypography.labelMedium.copyWith(
          color: colorScheme.onSurface,
        ),
        secondaryLabelStyle: AppTypography.labelMedium.copyWith(
          color: colorScheme.onPrimary,
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelStyle: AppTypography.labelLarge,
        unselectedLabelStyle: AppTypography.labelLarge,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedLabelStyle: AppTypography.labelSmall,
        unselectedLabelStyle: AppTypography.labelSmall,
      ),
      cardTheme: const CardThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.xl)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        barrierColor: AppColors.ink.withValues(alpha: 0.45),
        titleTextStyle: AppTypography.titleLarge.copyWith(
          color: AppColors.ink,
          fontWeight: FontWeight.w800,
        ),
        contentTextStyle: AppTypography.bodyMedium.copyWith(
          color: AppColors.inkMuted,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.hero)),
        ),
      ),
      // ⋯ menus: a white rounded card with a soft shadow (items come from
      // appPopupMenuItem).
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shadowColor: AppColors.ink.withValues(alpha: 0.18),
        position: PopupMenuPosition.under,
        menuPadding: const EdgeInsets.symmetric(vertical: AppSpacing.space2xs),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.lg)),
        ),
        labelTextStyle: WidgetStatePropertyAll(
          AppTypography.labelLarge.copyWith(color: AppColors.ink),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: AppColors.ink.withValues(alpha: 0.45),
        dragHandleColor: AppColors.border,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.hero),
          ),
        ),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: AppColors.brandDeep,
        headerForegroundColor: AppColors.white,
        rangePickerBackgroundColor: AppColors.surface,
        rangePickerHeaderBackgroundColor: AppColors.brandDeep,
        rangePickerHeaderForegroundColor: AppColors.white,
        rangeSelectionBackgroundColor: AppColors.brandSoft,
        todayForegroundColor: const WidgetStatePropertyAll(AppColors.brand),
        todayBorder: const BorderSide(color: AppColors.brand),
        dayStyle: AppTypography.bodyMedium,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.hero)),
        ),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.inkSecondary,
          shape: const StadiumBorder(),
        ),
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.brand,
          shape: const StadiumBorder(),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        space: 1,
        thickness: 1,
      ),
    );
  }
}
