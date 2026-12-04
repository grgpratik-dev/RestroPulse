import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/core/shared/widgets/app_add_floating_action_button.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/widgets/app_feature_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_period_selector.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_card.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_performance_highlights.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';

enum MenuViewState { loaded, empty, loading, error }

class MenuScreen extends StatefulWidget {
  const MenuScreen({
    this.viewState = MenuViewState.loaded,
    this.initialItems,
    this.useBackend = false,
    this.canManage = true,
    super.key,
  });

  final MenuViewState viewState;
  final List<MenuItem>? initialItems;
  final bool useBackend;
  final bool canManage;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  late final List<MenuItem> _items = [
    ...(widget.initialItems ?? MenuMockData.items),
  ];
  String _category = 'All';
  MenuAnalysisPeriod _period = MenuAnalysisPeriod.month;

  @override
  Widget build(BuildContext context) {
    if (widget.useBackend) {
      return BlocBuilder<MenuCubit, MenuState>(
        builder: (context, state) => _buildScaffold(
          context,
          items: state.items,
          period: state.period,
          status: state.status,
          summary: state.summary,
          onPeriodChanged: (period) =>
              context.read<MenuCubit>().setPeriod(period),
          onRetry: () => context.read<MenuCubit>().load(),
        ),
      );
    }
    return _buildScaffold(
      context,
      items: MenuMockData.forPeriod(_items, _period),
      period: _period,
      status: MenuLoadStatus.loaded,
      onPeriodChanged: (period) => setState(() => _period = period),
      onRetry: () {},
    );
  }

  Widget _buildScaffold(
    BuildContext context, {
    required List<MenuItem> items,
    required MenuAnalysisPeriod period,
    required MenuLoadStatus status,
    MenuPerformanceSummary? summary,
    required ValueChanged<MenuAnalysisPeriod> onPeriodChanged,
    required VoidCallback onRetry,
  }) {
    final analysisItems = items;
    final categories = items.map((item) => item.category).toSet().toList()
      ..sort();
    final displayItems =
        analysisItems
            .where((item) => _category == 'All' || item.category == _category)
            .toList()
          ..sort((a, b) => b.revenue.compareTo(a.revenue));
    return Scaffold(
      floatingActionButton: widget.canManage
          ? AppAddFloatingActionButton(
              onPressed: _openAddItem,
              tooltip: 'Add menu item',
              heroTag: 'menu-add-item-fab',
            )
          : null,
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceMd,
            AppSpacing.spaceXs,
            AppSpacing.spaceMd,
            AppAddFloatingActionButton.scrollClearance,
          ),
          children: [
            const AppFeatureHeader(
              title: 'Menu Performance',
              subtitle: 'Track menu profitability and popularity.',
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            AppPeriodSelector<MenuAnalysisPeriod>(
              selected: period,
              options: MenuAnalysisPeriod.values,
              labelOf: (period) => period.label,
              descriptionOf: (period) => widget.useBackend
                  ? period.dateLabel
                  : period.fixtureDateLabel,
              title: 'Menu analysis period',
              onChanged: onPeriodChanged,
            ),
            const SizedBox(height: AppSpacing.spaceLg),
            if (status == MenuLoadStatus.loaded &&
                (widget.useBackend
                    ? summary != null && analysisItems.isNotEmpty
                    : analysisItems.any((item) => item.unitsSold > 0))) ...[
              IntrinsicHeight(
                child: MenuPerformanceHighlights(
                  items: analysisItems,
                  summary: summary,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceXl),
            ],
            Row(
              children: [
                Expanded(
                  child: Text(
                    'ITEM BREAKDOWN',
                    style: AppTypography.eyebrow.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.spaceSm),
                _CategoryFilter(
                  categories: ['All', ...categories],
                  selected: _category,
                  onChanged: (category) => setState(() => _category = category),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            _buildContent(
              context,
              items: displayItems,
              period: period,
              status: status,
              onRetry: onRetry,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required List<MenuItem> items,
    required MenuAnalysisPeriod period,
    required MenuLoadStatus status,
    required VoidCallback onRetry,
  }) {
    if (status == MenuLoadStatus.loading || status == MenuLoadStatus.initial) {
      return const MenuLoadingSkeleton();
    }
    if (status == MenuLoadStatus.failure) {
      return MenuErrorState(onRetry: onRetry);
    }
    if (items.isEmpty) {
      return MenuEmptyState(onAddItem: widget.canManage ? _openAddItem : null);
    }
    return Column(
      children: [
        for (final item in items) ...[
          MenuItemCard(
            item: item,
            demandMultiplier: widget.useBackend ? 1 : period.fixtureMultiplier,
            onTap: () => _openDetails(item, period),
            onAction: widget.canManage
                ? (action) => _handleItemAction(item, period, action)
                : null,
          ),
          const SizedBox(height: AppSpacing.spaceSm),
        ],
      ],
    );
  }

  Future<void> _openAddItem() async {
    if (widget.useBackend) {
      final saved = await context.pushNamed<bool>(AppRoute.addMenuItem.name);
      if (!mounted || saved != true) return;
      await context.read<MenuCubit>().load();
      if (!mounted) return;
    } else {
      final item = await context.pushNamed<MenuItem>(AppRoute.addMenuItem.name);
      if (!mounted || item == null) return;
      setState(() => _items.insert(0, item));
    }
    showToast(context, message: 'Menu item added', type: ToastType.success);
  }

  Future<void> _openDetails(MenuItem item, MenuAnalysisPeriod period) async {
    final deleted = await context.pushNamed<bool>(
      AppRoute.menuItemDetails.name,
      extra: MenuItemDetailsData(
        item: item,
        period: period,
        periodLabel:
            '${period.label} · ${widget.useBackend ? period.dateLabel : period.fixtureDateLabel}',
        demandMultiplier: widget.useBackend ? 1 : period.fixtureMultiplier,
      ),
    );
    if (!mounted || deleted != true) return;
    if (widget.useBackend) {
      final saved = await context.read<MenuCubit>().deleteItem(item.id);
      if (!mounted || !saved) return;
    } else {
      setState(() {
        _items.removeWhere((entry) => entry.id == item.id);
        _normalizeCategorySelection();
      });
    }
    showToast(context, message: 'Menu item deleted', type: ToastType.success);
  }

  Future<void> _handleItemAction(
    MenuItem item,
    MenuAnalysisPeriod period,
    String action,
  ) async {
    final sourceItem = widget.useBackend
        ? item
        : _items.firstWhere((entry) => entry.id == item.id);
    if (action == 'details') {
      await _openDetails(item, period);
      return;
    }
    if (action == 'edit') {
      final updated = await context.pushNamed<MenuItem>(
        AppRoute.addMenuItem.name,
        extra: sourceItem,
      );
      if (!mounted || updated == null) return;
      if (widget.useBackend) {
        await context.read<MenuCubit>().load();
        if (!mounted) return;
      } else {
        setState(() {
          final index = _items.indexWhere((entry) => entry.id == item.id);
          if (index >= 0) _items[index] = updated;
          _normalizeCategorySelection();
        });
      }
      return;
    }

    if (action != 'delete') return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const AppConfirmationDialog(
        title: 'Delete this menu item?',
        message:
            'This removes the item from your current menu. Its historical sales will remain available in reports.',
        confirmLabel: 'Delete Item',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (!mounted || confirmed != true) return;
    if (widget.useBackend) {
      final saved = await context.read<MenuCubit>().deleteItem(item.id);
      if (!mounted || !saved) return;
    } else {
      setState(() {
        _items.removeWhere((entry) => entry.id == item.id);
        _normalizeCategorySelection();
      });
    }
    showToast(context, message: 'Menu item deleted', type: ToastType.success);
  }

  void _normalizeCategorySelection() {
    if (_category != 'All' &&
        !_items.any((item) => item.category == _category)) {
      _category = 'All';
    }
  }
}

class _CategoryFilter extends StatelessWidget {
  const _CategoryFilter({
    required this.categories,
    required this.selected,
    required this.onChanged,
  });

  final List<String> categories;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final label = selected == 'All' ? 'All Categories' : selected;

    return PopupMenuButton<String>(
      key: const ValueKey('menu-category-filter'),
      tooltip: 'Filter menu by category',
      initialValue: selected,
      position: PopupMenuPosition.under,
      onSelected: onChanged,
      itemBuilder: (_) => categories
          .map(
            (category) => PopupMenuItem(
              key: ValueKey('menu-category-$category'),
              value: category,
              child: Text(category == 'All' ? 'All Categories' : category),
            ),
          )
          .toList(),
      child: Container(
        height: 36,
        constraints: const BoxConstraints(maxWidth: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 6),
            AppIcon(
              AppIcons.keyboard_arrow_down_rounded,
              width: 18,
              height: 18,
            ),
          ],
        ),
      ),
    );
  }
}
