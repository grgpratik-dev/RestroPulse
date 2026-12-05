import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/enums/app_period.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_nav_bar.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill_row.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/widgets/app_entrance.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_period_control.dart';
import 'package:restropulse/src/core/shared/widgets/app_pill_button.dart';
import 'package:restropulse/src/core/shared/widgets/app_screen_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_search_field.dart';
import 'package:restropulse/src/core/shared/widgets/app_section_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/menu_item_details_args.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_highlight_card.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_tile.dart';

/// The Menu tab (spec §51, DESIGN.md): the period's highlights, then every
/// dish with its numbers, searchable and filterable by category. Expects a
/// [MenuCubit] above it.
class MenuScreen extends StatefulWidget {
  const MenuScreen({this.canManage = true, super.key});

  /// Owners add, edit and delete dishes; Viewers only read.
  final bool canManage;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

const _all = 'All';

class _MenuScreenState extends State<MenuScreen> {
  String _category = _all;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuCubit, MenuState>(
      builder: (context, state) => Column(
        children: [
          AppScreenHeader(
            title: 'Menu',
            actionLabel: widget.canManage ? 'Dish' : null,
            onAction: widget.canManage ? _openAddItem : null,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.only(
                  top: AppSpacing.spaceXs,
                  bottom: AppBottomNavBar.totalHeight + AppSpacing.spaceMd,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceMd,
                    ),
                    child: AppPeriodControl(
                      selected: state.period,
                      onSelected: context.read<MenuCubit>().setPeriod,
                      onCustom: () => _pickRange(state),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  ..._content(state),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _content(MenuState state) {
    if (state.status == MenuLoadStatus.failure && state.items.isEmpty) {
      return [
        AppStateMessage(
          icon: AppIcons.cloud_off_rounded,
          title: 'Could not load the menu',
          message: state.message ?? 'Check your connection and try again.',
          actions: [
            FilledButton(onPressed: _refresh, child: const Text('Try again')),
          ],
        ),
      ];
    }
    if (state.items.isEmpty &&
        (state.status == MenuLoadStatus.initial ||
            state.status == MenuLoadStatus.loading)) {
      return const [_MenuSkeleton()];
    }
    if (state.items.isEmpty) {
      return [
        AppEntrance(
          child: _EmptyMenu(onAdd: widget.canManage ? _openAddItem : null),
        ),
      ];
    }

    final categories = {for (final item in state.items) item.category}.toList()
      ..sort();
    final category = categories.contains(_category) ? _category : _all;
    final query = _query.trim().toLowerCase();
    final shown = [
      for (final item in state.items)
        if ((category == _all || item.category == category) &&
            item.name.toLowerCase().contains(query))
          item,
    ];

    return [
      AppEntrance(
        child: _Highlights(state: state, onOpen: _openDetails),
      ),
      const SizedBox(height: AppSpacing.spaceLg),
      AppEntrance(
        order: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSectionHeader(
              title: 'Dishes',
              actionLabel: 'Categories',
              onAction: () => context.pushNamed(AppRoute.menuCategories.name),
            ),
            const SizedBox(height: AppSpacing.space2xs),
            // Searching only helps once there are a few dishes.
            if (state.items.length >= 3)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spaceMd,
                ),
                child: AppSearchField(
                  key: const ValueKey('menu-search'),
                  hintText: 'Search ${state.items.length} dishes',
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
            if (categories.length > 1) ...[
              const SizedBox(height: AppSpacing.spaceSm),
              AppChoicePillRow<String>(
                options: [_all, ...categories],
                selected: category,
                labelOf: (value) => value,
                onSelected: (value) => setState(() => _category = value),
                keyPrefix: 'menu-category',
              ),
            ],
            const SizedBox(height: AppSpacing.spaceSm),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.spaceMd,
              ),
              child: AppSurfaceCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spaceMd - 2,
                  vertical: AppSpacing.space2xs,
                ),
                child: shown.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(AppSpacing.spaceMd),
                        child: Text(
                          'No dishes match.',
                          textAlign: TextAlign.center,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.inkMuted,
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          for (var i = 0; i < shown.length; i++) ...[
                            if (i > 0)
                              const Divider(height: 1, color: AppColors.border),
                            MenuItemTile(
                              item: shown[i],
                              onTap: () => _openDetails(shown[i]),
                              onEdit: widget.canManage
                                  ? () => _openEdit(shown[i])
                                  : null,
                              onDelete: widget.canManage
                                  ? () => _confirmDelete(shown[i])
                                  : null,
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  /// Reloads the restaurant's date first so periods follow its calendar.
  Future<void> _refresh() async {
    final restaurant = context.read<RestaurantContextCubit>();
    final menu = context.read<MenuCubit>();
    await restaurant.load();
    await menu.load(today: restaurant.state.context?.localDate);
  }

  Future<void> _pickRange(MenuState state) async {
    final cubit = context.read<MenuCubit>();
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: state.range,
      firstDate: DateTime(2025),
      lastDate: state.today,
    );
    if (picked != null) await cubit.selectCustomRange(picked);
  }

  Future<void> _openAddItem() async {
    final saved = await context.pushNamed<Object>(AppRoute.addMenuItem.name);
    if (!mounted || saved == null) return;
    await context.read<MenuCubit>().load();
  }

  Future<void> _openEdit(MenuItem item) async {
    final saved = await context.pushNamed<Object>(
      AppRoute.addMenuItem.name,
      extra: item,
    );
    if (!mounted || saved == null) return;
    await context.read<MenuCubit>().load();
  }

  Future<void> _openDetails(MenuItem item) async {
    final state = context.read<MenuCubit>().state;
    final deleted = await context.pushNamed<bool>(
      AppRoute.menuItemDetails.name,
      extra: MenuItemDetailsArgs(
        item: item,
        start: state.range.start,
        end: state.range.end,
        periodLabel: menuPeriodLabel(state),
      ),
    );
    if (!mounted) return;
    if (deleted == true) {
      await _delete(item);
    } else {
      // Details may have edited the dish.
      await context.read<MenuCubit>().load();
    }
  }

  Future<void> _confirmDelete(MenuItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AppConfirmationDialog(
        title: 'Delete ${item.name}?',
        message:
            'It leaves your menu. Its past sales stay in your numbers and '
            'reports.',
        confirmLabel: 'Delete dish',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (!mounted || confirmed != true) return;
    await _delete(item);
  }

  Future<void> _delete(MenuItem item) async {
    final ok = await context.read<MenuCubit>().deleteItem(item.id);
    if (!mounted) return;
    if (ok) {
      showToast(context, message: 'Dish deleted', type: ToastType.success);
    } else {
      showToast(
        context,
        message:
            context.read<MenuCubit>().state.message ??
            'Could not delete the dish.',
        type: ToastType.error,
      );
    }
  }
}

/// "1M · 1 – 5 Dec", "Today · Sat 5 Dec": the period as the details screen
/// and the highlights show it.
String menuPeriodLabel(MenuState state) {
  final range = state.range;
  final days = range.end.difference(range.start).inDays + 1;
  final dates = days == 1
      ? DateFormat('EEE d MMM').format(range.start)
      : '${DateFormat('d MMM').format(range.start)} – '
            '${DateFormat('d MMM').format(range.end)}';
  return state.period == AppPeriod.custom
      ? dates
      : '${state.period.label} · $dates';
}

/// Best seller and most profitable for the period, as photo cards; a short
/// note when nothing sold.
class _Highlights extends StatelessWidget {
  const _Highlights({required this.state, required this.onOpen});

  final MenuState state;
  final ValueChanged<MenuItem> onOpen;

  @override
  Widget build(BuildContext context) {
    final best = state.summary?.bestSeller;
    final profitable = state.summary?.mostProfitable;
    MenuItem? find(String? name) =>
        state.items.where((item) => item.name == name).firstOrNull;

    if (best == null && profitable == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
        child: AppSurfaceCard(
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.saffronSoft,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                alignment: Alignment.center,
                child: const AppIcon(
                  AppIcons.navInsights,
                  size: 20,
                  color: AppColors.saffronInk,
                ),
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: Text(
                  'No dish sold in ${menuPeriodLabel(state)}. Highlights '
                  'appear once sales are recorded.',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.inkSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final bestItem = find(best?.name);
    final profitableItem = find(profitable?.name);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: Row(
        children: [
          if (best != null)
            Expanded(
              child: MenuHighlightCard(
                eyebrow: 'Best seller',
                eyebrowColor: AppColors.saffron,
                name: best.name,
                value: '${best.units} sold',
                imageUrl: bestItem?.imageUrl,
                onTap: bestItem == null ? null : () => onOpen(bestItem),
              ),
            ),
          if (best != null && profitable != null)
            const SizedBox(width: AppSpacing.spaceSm - 2),
          if (profitable != null)
            Expanded(
              child: MenuHighlightCard(
                eyebrow: 'Most profitable',
                eyebrowColor: AppColors.brandLight,
                name: profitable.name,
                value: '${profitable.marginPercent.round()}% margin on sales',
                imageUrl: profitableItem?.imageUrl,
                onTap: profitableItem == null
                    ? null
                    : () => onOpen(profitableItem),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyMenu extends StatelessWidget {
  const _EmptyMenu({required this.onAdd});

  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: AppSurfaceCard(
        padding: const EdgeInsets.all(AppSpacing.spaceLg),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.brandSoft,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              alignment: Alignment.center,
              child: const AppIcon(
                AppIcons.navMenu,
                size: 30,
                color: AppColors.brand,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            Text(
              'Your menu is empty',
              textAlign: TextAlign.center,
              style: AppTypography.titleLarge.copyWith(color: AppColors.ink),
            ),
            const SizedBox(height: AppSpacing.space2xs + 2),
            Text(
              onAdd == null
                  ? 'Dishes appear here once the owner adds them.'
                  : 'Add your dishes with their price and cost, and '
                        'RestroPulse tracks how each one sells and earns.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            ),
            if (onAdd != null) ...[
              const SizedBox(height: AppSpacing.spaceMd),
              AppPillButton(
                label: 'Add your first dish',
                icon: AppIcons.navAdd,
                onPressed: onAdd!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MenuSkeleton extends StatelessWidget {
  const _MenuSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: AppSkeleton(
                  height: MenuHighlightCard.height,
                  borderRadius: AppRadius.xl,
                ),
              ),
              SizedBox(width: AppSpacing.spaceSm - 2),
              Expanded(
                child: AppSkeleton(
                  height: MenuHighlightCard.height,
                  borderRadius: AppRadius.xl,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.spaceLg),
          AppSkeleton(height: 260, borderRadius: AppRadius.xl),
        ],
      ),
    );
  }
}
