import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/widgets/app_entrance.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_details_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_hero_card.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_period_card.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_verdict_card.dart';

/// One dish's numbers for the period chosen on the Menu tab. Expects a
/// [MenuItemDetailsCubit] above it. Pops `true` when the owner deletes the
/// dish (the Menu tab does the delete).
class MenuItemDetailsScreen extends StatelessWidget {
  const MenuItemDetailsScreen({
    required this.periodLabel,
    this.canManage = true,
    super.key,
  });

  final String periodLabel;
  final bool canManage;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuItemDetailsCubit, MenuItemDetailsState>(
      builder: (context, state) {
        final performance = state.performance;
        return Scaffold(
          backgroundColor: AppColors.page,
          body: Column(
            children: [
              AppPageHeader(
                title: state.item.name,
                subtitle: state.item.category,
                trailing: canManage
                    ? TextButton(
                        key: const ValueKey('edit-dish-button'),
                        onPressed: () => _editItem(context, state),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.brand,
                          backgroundColor: AppColors.surface,
                          shape: const StadiumBorder(),
                          minimumSize: const Size(44, 44),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.spaceMd,
                          ),
                        ),
                        child: const Text('Edit'),
                      )
                    : null,
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.spaceMd,
                    AppSpacing.spaceXs,
                    AppSpacing.spaceMd,
                    MediaQuery.paddingOf(context).bottom + AppSpacing.spaceLg,
                  ),
                  children: [
                    AppEntrance(child: MenuItemHeroCard(item: state.item)),
                    const SizedBox(height: AppSpacing.spaceMd),
                    if (performance != null) ...[
                      AppEntrance(
                        order: 1,
                        child: MenuItemPeriodCard(
                          performance: performance,
                          periodLabel: periodLabel,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      AppEntrance(
                        order: 2,
                        child: MenuItemVerdictCard(status: state.item.status),
                      ),
                    ] else if (state.status == MenuItemDetailsStatus.failure)
                      AppStateMessage(
                        icon: AppIcons.cloud_off_rounded,
                        title: 'Could not load this dish',
                        message:
                            state.message ??
                            'Check your connection and try again.',
                        actions: [
                          FilledButton(
                            onPressed: context
                                .read<MenuItemDetailsCubit>()
                                .load,
                            child: const Text('Try again'),
                          ),
                        ],
                      )
                    else ...const [
                      AppSkeleton(height: 190, borderRadius: AppRadius.xl),
                      SizedBox(height: AppSpacing.spaceMd),
                      AppSkeleton(height: 150, borderRadius: AppRadius.xl),
                    ],
                    if (canManage) ...[
                      const SizedBox(height: AppSpacing.spaceLg),
                      Center(
                        child: TextButton.icon(
                          key: const ValueKey('delete-dish-button'),
                          onPressed: () => _confirmDelete(context),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.chilliInk,
                            minimumSize: const Size(44, 44),
                          ),
                          icon: const AppIcon(
                            AppIcons.delete_outline_rounded,
                            size: 20,
                            color: AppColors.chilliInk,
                          ),
                          label: Text(
                            'Delete dish',
                            style: AppTypography.labelLarge.copyWith(
                              color: AppColors.chilliInk,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final name = context.read<MenuItemDetailsCubit>().state.item.name;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AppConfirmationDialog(
        title: 'Delete $name?',
        message:
            'It leaves your menu. Its past sales stay in your numbers and '
            'reports.',
        confirmLabel: 'Delete dish',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (confirmed == true && context.mounted) context.pop(true);
  }

  Future<void> _editItem(
    BuildContext context,
    MenuItemDetailsState state,
  ) async {
    final cubit = context.read<MenuItemDetailsCubit>();
    final saved = await context.pushNamed<MenuItemDraft>(
      AppRoute.addMenuItem.name,
      extra: state.item,
    );
    if (saved != null) await cubit.applyEdit(saved);
  }
}
