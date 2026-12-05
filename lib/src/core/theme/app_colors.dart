import 'package:flutter/material.dart';

/// Colour tokens. Meanings and rules are in DESIGN.md ("Color system").
///
/// Green = money in / going well, chilli = money out, saffron = "look here".
/// Never use them decoratively.
abstract final class AppColors {
  // Brand.
  static const brand = Color(0xFF016C49);
  static const brandDeep = Color(0xFF01563A);
  static const brandSoft = Color(0xFFE3F1EA);
  static const brandLight = Color(0xFF7CCBA2);
  static const onBrandMuted = Color(0xFFA8DCC1);

  // Saffron: highlights (today, Record on the hero, rank 1, "watch").
  static const saffron = Color(0xFFF2A93B);
  static const saffronSoft = Color(0xFFFDF1DC);
  static const saffronInk = Color(0xFF7A4A00);
  static const onSaffron = Color(0xFF2A1A00);

  // Chilli: money out (costs, food cost, losses).
  static const chilli = Color(0xFFD9643F);
  static const chilliSoft = Color(0xFFFBE7E1);
  static const chilliInk = Color(0xFFA2341E);

  // Neutrals.
  static const page = Color(0xFFF4F5F1);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFEEF1EC);
  static const border = Color(0xFFE6E9E3);
  static const ink = Color(0xFF12201A);
  static const inkSecondary = Color(0xFF3D4842);
  static const inkMuted = Color(0xFF5D6862);
  static const chartNeutral = Color(0xFFC9CEC8);

  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const error = Color(0xFFBA1A1A);

  // ---------------------------------------------------------------------
  // Auth & Onboarding only: the sign-in, onboarding and restaurant setup
  // screens are kept as designed (owner, 2026-12-04), so they keep their
  // original colours. Nothing else may use these; when those screens are
  // restyled, delete this block.
  // ---------------------------------------------------------------------
  static const splashAccent = Color(0xFFB7F7DF);
  static const success = Color(0xFF2E7D32);
  static const mintSurface = Color(0xFFF0FBF7);
  static const mintSoft = Color(0xFFE4F5EF);
  static const mintChip = Color(0xFFDDF7EC);
  static const mintBright = Color(0xFF7DE2B8);
  static const successSurface = Color(0xFFEAF7EF);
  static const warning = Color(0xFFB45309);
  static const warningSoft = Color(0xFFFFF4E5);
  static const warningMuted = Color(0xFFFFF2DF);
  static const info = Color(0xFF2563EB);
  static const infoForeground = Color(0xFF173B6C);
  static const infoSurface = Color(0xFFDBEAFE);
  static const neutral800 = Color(0xFF334155);
  static const neutral700 = Color(0xFF475569);
  static const neutral600 = Color(0xFF64748B);
  static const neutral300 = Color(0xFFE2E8F0);
  static const neutral50 = Color(0xFFF8FAFC);
  static const authBackground = Color(0xFFF3F8F6);
  static const kNeutral100 = Color(0xFFF1F5F9);
}
