import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Either;
import 'package:go_router/go_router.dart';

import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/presentation/widgets/menu_item_detail_widgets.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';

class MenuItemDetailsScreen extends StatefulWidget {
  const MenuItemDetailsScreen({
    required this.item,
    this.periodLabel = '1M · August 2026',
    this.demandMultiplier = 1,
    this.canManage = true,
    this.period = MenuAnalysisPeriod.month,
    this.repository,
    super.key,
  });

  final MenuItem item;
  final String periodLabel;
  final double demandMultiplier;
  final bool canManage;
  final MenuAnalysisPeriod period;
  final MenuRepository? repository;

  @override
  State<MenuItemDetailsScreen> createState() => _MenuItemDetailsScreenState();
}

class _MenuItemDetailsScreenState extends State<MenuItemDetailsScreen> {
  late MenuItem _item = widget.item;
  Future<Either<Failure, MenuItemPerformance>>? _performance;

  @override
  void initState() {
    super.initState();
    _performance = _fetchPerformance();
  }

  Future<Either<Failure, MenuItemPerformance>>? _fetchPerformance() =>
      widget.repository?.getItemPerformance(_item.id, widget.period);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Item Details'),
        actions: [
          if (widget.canManage)
            TextButton(onPressed: _editItem, child: const Text('Edit Item')),
          const SizedBox(width: AppSpacing.spaceXs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceMd,
            AppSpacing.spaceSm,
            AppSpacing.spaceMd,
            AppSpacing.space2xl,
          ),
          children: [
            MenuItemHeader(item: _item),
            const SizedBox(height: AppSpacing.spaceMd),
            if (widget.repository == null) ...[
              MenuPricingCard(item: _item),
              const SizedBox(height: AppSpacing.spaceMd),
              MenuPerformanceCard(item: _item, periodLabel: widget.periodLabel),
              const SizedBox(height: AppSpacing.spaceMd),
              MenuClassificationCard(
                item: _item,
                demandMultiplier: widget.demandMultiplier,
              ),
            ] else
              FutureBuilder<Either<Failure, MenuItemPerformance>>(
                future: _performance,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final result = snapshot.data;
                  final performance = result?.getRight().toNullable();
                  if (performance == null) {
                    return Column(
                      children: [
                        Text(
                          result?.getLeft().toNullable()?.message ??
                              'Could not load item performance.',
                        ),
                        TextButton(
                          onPressed: () => setState(
                            () => _performance = _fetchPerformance(),
                          ),
                          child: const Text('Try Again'),
                        ),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MenuPricingCard(item: _item, performance: performance),
                      const SizedBox(height: AppSpacing.spaceMd),
                      MenuPerformanceCard(
                        item: _item,
                        periodLabel: widget.periodLabel,
                        performance: performance,
                      ),
                    ],
                  );
                },
              ),
            const SizedBox(height: AppSpacing.spaceLg),
            if (widget.canManage)
              OutlinedButton.icon(
                onPressed: _confirmDelete,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                  side: BorderSide(color: Theme.of(context).colorScheme.error),
                ),
                icon: const AppIcon(AppIcons.delete_outline_rounded, size: 24),
                label: const Text('Delete Menu Item'),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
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
    if (confirmed == true && mounted) {
      context.pop(true);
    }
  }

  Future<void> _editItem() async {
    final updated = await context.pushNamed<MenuItem>(
      AppRoute.addMenuItem.name,
      extra: _item,
    );
    if (!mounted || updated == null) return;
    setState(() {
      _item = updated;
      _performance = _fetchPerformance();
    });
    showToast(context, message: 'Menu item updated', type: ToastType.success);
  }
}
