import 'package:flutter/material.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';

import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';

class MenuPerformanceChip extends StatelessWidget {
  const MenuPerformanceChip({required this.status, super.key});

  final MenuPerformanceStatus status;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (status) {
      MenuPerformanceStatus.star => (
        AppColors.mintChip,
        AppColors.primaryStrong,
      ),
      MenuPerformanceStatus.reviewCost => (
        AppColors.warningChipAlt,
        AppColors.warningStrong,
      ),
      MenuPerformanceStatus.promote => (
        AppColors.infoSurface,
        AppColors.infoStrong,
      ),
      MenuPerformanceStatus.lowPerformer => (
        AppColors.neutral75,
        AppColors.mutedStatus,
      ),
      MenuPerformanceStatus.notEnoughData => (
        AppColors.neutral100,
        AppColors.neutral700,
      ),
    };
    final label = switch (status) {
      MenuPerformanceStatus.star => 'High Demand',
      MenuPerformanceStatus.reviewCost => 'Review Cost',
      MenuPerformanceStatus.promote => 'Healthy Margin',
      MenuPerformanceStatus.lowPerformer => 'Low Demand',
      MenuPerformanceStatus.notEnoughData => 'Not Enough Data',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
