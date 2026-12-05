import 'package:flutter/material.dart';
import 'package:restropulse/gen/fonts.gen.dart';

/// Typography. Plus Jakarta Sans is the app's only font (DESIGN.md,
/// "Typography"). Every number style uses tabular figures so amounts line up.
abstract final class AppTypography {
  static const _family = FontFamily.plusJakartaSans;
  static const _tabular = [FontFeature.tabularFigures()];

  /// Hero number (today's sales).
  static const displayLarge = TextStyle(
    fontFamily: _family,
    fontSize: 40,
    height: 44 / 40,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    fontFeatures: _tabular,
  );

  /// Period totals on Sales, Costs and Insights.
  static const displayMedium = TextStyle(
    fontFamily: _family,
    fontSize: 34,
    height: 40 / 34,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
    fontFeatures: _tabular,
  );

  static const displaySmall = TextStyle(
    fontFamily: _family,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  /// Screen titles.
  static const headlineLarge = TextStyle(
    fontFamily: _family,
    fontSize: 28,
    height: 34 / 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  static const headlineMedium = TextStyle(
    fontFamily: _family,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.3,
  );

  static const headlineSmall = TextStyle(
    fontFamily: _family,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.2,
  );

  /// Section headings.
  static const titleLarge = TextStyle(
    fontFamily: _family,
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.1,
  );

  /// Card titles.
  static const titleMedium = TextStyle(
    fontFamily: _family,
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w700,
  );

  /// List item titles.
  static const titleSmall = TextStyle(
    fontFamily: _family,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w700,
  );

  static const bodyLarge = TextStyle(
    fontFamily: _family,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w400,
  );

  static const bodyMedium = TextStyle(
    fontFamily: _family,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
  );

  /// Secondary lines in lists and cards.
  static const bodySmall = TextStyle(
    fontFamily: _family,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w400,
  );

  /// Buttons.
  static const labelLarge = TextStyle(
    fontFamily: _family,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w700,
  );

  /// Chips and small labels.
  static const labelMedium = TextStyle(
    fontFamily: _family,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
  );

  /// Bottom-bar labels and chart axes.
  static const labelSmall = TextStyle(
    fontFamily: _family,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w600,
  );

  /// Big numbers (same as [displayLarge]).
  static const metricLarge = displayLarge;

  /// Card-level numbers.
  static const metricMedium = TextStyle(
    fontFamily: _family,
    fontSize: 28,
    height: 32 / 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    fontFeatures: _tabular,
  );

  /// Small stats and list amounts.
  static const metricSmall = TextStyle(
    fontFamily: _family,
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w800,
    fontFeatures: _tabular,
  );

  /// Uppercase markers ("BEST SELLER").
  static const eyebrow = TextStyle(
    fontFamily: _family,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6,
  );

  static const chartLabel = TextStyle(
    fontFamily: _family,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w500,
    fontFeatures: _tabular,
  );

  static const textTheme = TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}
