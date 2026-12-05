import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill_row.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_search_field.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_input_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_entry_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_channel_picker.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_line_items.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_menu_grid.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_summary_bar.dart';

/// New order, batch entry, or changes to a saved order ([editing]).
/// Expects an [OrderEntryCubit] above it (the router provides one and loads
/// the sellable menu). The order being composed is form state and lives
/// here; loading and saving go through the cubit.
class OrderEntryScreen extends StatefulWidget {
  const OrderEntryScreen({this.isBatchMode = false, this.editing, super.key})
    : assert(!isBatchMode || editing == null, 'Batches only add orders');

  final bool isBatchMode;

  /// The saved order being changed. Its dishes keep their sold price.
  final SalesOrder? editing;

  @override
  State<OrderEntryScreen> createState() => _OrderEntryScreenState();
}

class _OrderEntryScreenState extends State<OrderEntryScreen> {
  final _searchController = TextEditingController();
  final _quantities = <String, int>{};
  final _sessionOrders = <_BatchOrderSummary>[];
  OrderChannel _channel = OrderChannel.dineIn;
  String _category = 'All';
  String _searchQuery = '';
  String? _notes;
  num _discount = 0;

  /// Position in the batch of the order being re-edited, if any.
  int? _editingSessionIndex;

  /// Set once "Discard" is confirmed, so the pop goes through.
  bool _discardedEdit = false;

  /// What [OrderEntryScreen.editing] started as, to tell if anything changed.
  late final OrderDraft? _original = _draftOf(widget.editing);

  @override
  void initState() {
    super.initState();
    final original = _original;
    if (original != null) {
      _channel = original.channel;
      _quantities.addAll(original.quantities);
      _discount = original.discount;
      _notes = original.notes;
    }
  }

  static OrderDraft? _draftOf(SalesOrder? order) => order == null
      ? null
      : (
          channel: order.channel,
          quantities: {
            for (final line in order.items)
              if (line.menuItemId.isNotEmpty) line.menuItemId: line.quantity,
          },
          discount: order.discount,
          notes: order.notes,
        );

  /// For an edit: whether the order differs from how it was saved.
  bool get _changed {
    final original = _original;
    if (original == null) return _quantities.isNotEmpty;
    return original.channel != _channel ||
        original.discount != _discount ||
        (original.notes ?? '') != (_notes ?? '') ||
        original.quantities.length != _quantities.length ||
        original.quantities.entries.any(
          (entry) => _quantities[entry.key] != entry.value,
        );
  }

  List<MenuItemSnapshot> get _menuItems =>
      context.read<OrderEntryCubit>().state.items;

  List<MenuItemSnapshot> get _visibleMenuItems {
    return _menuItems.where((item) {
      final matchesCategory = _category == 'All' || item.category == _category;
      final matchesSearch = item.name.toLowerCase().contains(
        _searchQuery.trim().toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  num get _subtotal {
    return _menuItems.fold(0, (total, item) {
      return total + item.sellingPrice * (_quantities[item.id] ?? 0);
    });
  }

  num get _sessionTotal {
    return _sessionOrders.fold(0, (total, order) => total + order.total);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderEntryCubit, OrderEntryState>(
      listenWhen: (previous, current) =>
          previous.submitStatus != current.submitStatus,
      listener: _onSubmitStatus,
      builder: (context, state) => _buildScreen(context, state),
    );
  }

  void _onSubmitStatus(BuildContext context, OrderEntryState state) {
    switch (state.submitStatus) {
      case OrderSubmitStatus.savedOrder:
        showToast(
          context,
          message: widget.editing == null ? 'Order saved' : 'Order updated',
          type: ToastType.success,
        );
        Navigator.of(context).pop(true);
      case OrderSubmitStatus.savedBatch:
        showToast(context, message: 'Batch saved', type: ToastType.success);
        Navigator.of(context).pop(_sessionOrders.length);
      case OrderSubmitStatus.failure:
        showToast(
          context,
          message: state.message ?? 'Could not save. Please try again.',
          type: ToastType.error,
        );
      case OrderSubmitStatus.idle:
      case OrderSubmitStatus.saving:
        break;
    }
  }

  Widget _buildScreen(BuildContext context, OrderEntryState state) {
    final isSaving = state.submitStatus == OrderSubmitStatus.saving;
    final itemsLoaded = state.itemsStatus == MenuItemsStatus.loaded;
    final itemCount = _quantities.values.fold(0, (sum, qty) => sum + qty);

    final hasUnsaved =
        !isSaving && !_discardedEdit && (_changed || _sessionOrders.isNotEmpty);
    final editing = widget.editing;
    return PopScope(
      // Leaving drops the order (and any batch) being built; ask first.
      canPop: !hasUnsaved,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: Scaffold(
        backgroundColor: AppColors.page,
        body: Column(
          children: [
            AppPageHeader(
              title: editing != null
                  ? 'Edit order ${editing.orderNumber}'
                  : widget.isBatchMode
                  ? 'Batch entry'
                  : 'New order',
              subtitle: editing != null
                  ? 'Dishes keep the price they were sold at'
                  : widget.isBatchMode
                  ? _batchSubtitle(context)
                  : 'Numbered when saved',
            ),
            Expanded(
              child: ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.only(
                  top: AppSpacing.spaceXs,
                  bottom: AppSpacing.spaceLg,
                ),
                children: [
                  _section(
                    'How is it ordered?',
                    OrderChannelPicker(
                      selected: _channel,
                      onSelected: (channel) =>
                          setState(() => _channel = channel),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceLg),
                  _sectionTitle('Add dishes'),
                  const SizedBox(height: AppSpacing.spaceXs),
                  ..._menu(context, state, itemsLoaded),
                  const SizedBox(height: AppSpacing.spaceMd),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceMd,
                    ),
                    child: OrderLineItems(
                      items: _menuItems,
                      quantities: _quantities,
                      onIncrement: _increment,
                      onDecrement: _decrement,
                    ),
                  ),
                  if (widget.isBatchMode && _sessionOrders.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.spaceMd),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.spaceMd,
                      ),
                      child: _SessionOrdersCard(
                        orders: _sessionOrders,
                        onOrderTap: _editSessionOrder,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: OrderSummaryBar(
          itemCount: itemCount,
          subtotal: _subtotal,
          discount: _discount,
          hasNote: (_notes ?? '').isNotEmpty,
          saving: isSaving,
          saveLabel: editing != null
              ? 'Save changes'
              : widget.isBatchMode
              ? 'Add to batch'
              : 'Save order',
          // Nothing to save until a dish is added (or, editing, changed).
          onSave: itemsLoaded && itemCount > 0 && (editing == null || _changed)
              ? _saveOrder
              : null,
          onDiscount: _showDiscountSheet,
          onNote: _showNoteSheet,
          finishLabel: widget.isBatchMode
              ? 'Finish (${_sessionOrders.length})'
              : null,
          onFinish: _sessionOrders.isEmpty || _quantities.isNotEmpty
              ? null
              : _finishBatch,
        ),
      ),
    );
  }

  Future<void> _confirmDiscard() async {
    final batch = _sessionOrders.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AppConfirmationDialog(
        key: const ValueKey('discard-order-dialog'),
        title: widget.editing != null
            ? 'Discard your changes?'
            : widget.isBatchMode && batch > 0
            ? 'Discard this batch?'
            : 'Discard this order?',
        message: widget.editing != null
            ? 'The order stays as it was saved.'
            : widget.isBatchMode && batch > 0
            ? 'The $batch ${batch == 1 ? 'order' : 'orders'} in this batch '
                  'have not been saved yet.'
            : 'The dishes you added have not been saved.',
        confirmLabel: 'Discard',
        cancelLabel: 'Keep editing',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _quantities.clear();
      _sessionOrders.clear();
      // Lets the edit screen close without asking again.
      if (widget.editing != null) _discardedEdit = true;
    });
    Navigator.of(context).pop();
  }

  /// "Sun 16 Aug · 2 orders · Rs 680": the restaurant's date and the batch
  /// so far.
  String _batchSubtitle(BuildContext context) {
    final date = context
        .read<RestaurantContextCubit>()
        .state
        .context
        ?.localDate;
    final count = _sessionOrders.length;
    return [
      if (date != null) DateFormat('EEE d MMM').format(date),
      '$count ${count == 1 ? 'order' : 'orders'}',
      context.money(NumberFormat.decimalPattern().format(_sessionTotal)),
    ].join(' · ');
  }

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMdLg),
    child: Text(
      text,
      style: AppTypography.titleMedium.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w800,
      ),
    ),
  );

  Widget _section(String title, Widget child) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _sectionTitle(title),
      const SizedBox(height: AppSpacing.spaceXs),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
        child: child,
      ),
    ],
  );

  List<Widget> _menu(
    BuildContext context,
    OrderEntryState state,
    bool itemsLoaded,
  ) {
    Widget note(String text, {VoidCallback? onRetry}) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: AppSurfaceCard(
        child: Column(
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.inkMuted,
              ),
            ),
            if (onRetry != null)
              TextButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );

    if (state.itemsStatus == MenuItemsStatus.failure) {
      return [
        note(
          state.message ?? 'Could not load the menu.',
          onRetry: context.read<OrderEntryCubit>().loadItems,
        ),
      ];
    }
    if (!itemsLoaded) {
      return const [
        Padding(
          padding: EdgeInsets.all(AppSpacing.spaceLg),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }
    if (_menuItems.isEmpty) {
      return [note('Add dishes to your menu first: orders are built from it.')];
    }
    final categories = [
      'All',
      ..._menuItems
          .map((item) => item.category)
          .toSet()
          .where((name) => name != 'All'),
    ];
    final visible = _visibleMenuItems;
    return [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
        child: AppSearchField(
          key: const ValueKey('menu-search-field'),
          controller: _searchController,
          hintText: 'Search dishes',
          onChanged: (query) => setState(() => _searchQuery = query),
        ),
      ),
      if (categories.length > 2) ...[
        const SizedBox(height: AppSpacing.spaceSm),
        AppChoicePillRow<String>(
          options: categories,
          selected: _category,
          labelOf: (category) => category,
          onSelected: (category) => setState(() => _category = category),
          keyPrefix: 'category',
        ),
      ],
      const SizedBox(height: AppSpacing.spaceSm),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
        child: visible.isEmpty
            ? AppSurfaceCard(
                child: Text(
                  'No dishes match.',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
              )
            : OrderMenuGrid(
                items: visible,
                quantities: _quantities,
                onAdd: _increment,
              ),
      ),
    ];
  }

  void _increment(MenuItemSnapshot item) {
    setState(() => _quantities[item.id] = (_quantities[item.id] ?? 0) + 1);
  }

  void _decrement(MenuItemSnapshot item) {
    final current = _quantities[item.id] ?? 0;
    if (current <= 1) {
      _remove(item);
    } else {
      setState(() => _quantities[item.id] = current - 1);
    }
  }

  void _remove(MenuItemSnapshot item) {
    setState(() => _quantities.remove(item.id));
  }

  Future<void> _showDiscountSheet() async {
    final value = await showTextInputSheet(
      context,
      title: 'Add Discount',
      buttonLabel: 'Apply Discount',
      // Whole amounts without ".0", so the digits-only field can edit them.
      initialValue: _discount == 0
          ? ''
          : '${_discount % 1 == 0 ? _discount.toInt() : _discount}',
      labelText: 'Discount',
      prefixText: '${CurrencyScope.symbolOf(context)}  ',
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    );
    if (value == null || !mounted) return;
    setState(() => _discount = (int.tryParse(value) ?? 0).clamp(0, _subtotal));
  }

  Future<void> _showNoteSheet() async {
    final note = await showTextInputSheet(
      context,
      title: 'Order Note',
      buttonLabel: 'Save Note',
      initialValue: _notes,
      hintText: 'Add a useful note about this order',
      textCapitalization: TextCapitalization.sentences,
      minLines: 3,
      maxLines: 5,
    );
    if (note != null && mounted) setState(() => _notes = note);
  }

  Future<void> _saveOrder() async {
    if (_quantities.isEmpty) {
      showToast(
        context,
        message: 'Add at least one dish.',
        type: ToastType.warning,
      );
      return;
    }
    if (_discount > _subtotal) {
      showToast(
        context,
        message: 'Discount cannot exceed the subtotal.',
        type: ToastType.warning,
      );
      return;
    }

    final draft = (
      channel: _channel,
      quantities: Map<String, int>.of(_quantities),
      discount: _discount,
      notes: _notes,
    );

    final editing = widget.editing;
    if (editing != null) {
      await context.read<OrderEntryCubit>().updateOrder(editing.id, draft);
      return;
    }
    if (!widget.isBatchMode) {
      await context.read<OrderEntryCubit>().saveOrder(draft);
      return;
    }

    // Batch: collect locally; Finish Batch saves them all in one call.
    final summary = _BatchOrderSummary(
      draft: draft,
      total: _subtotal - _discount,
    );
    setState(() {
      final index = _editingSessionIndex;
      if (index == null) {
        _sessionOrders.add(summary);
      } else {
        _sessionOrders.insert(index, summary);
      }
      _editingSessionIndex = null;
      _quantities.clear();
      _discount = 0;
      _notes = null;
    });
    showToast(
      context,
      message: 'Order added to batch.',
      type: ToastType.success,
    );
  }

  Future<void> _finishBatch() => context.read<OrderEntryCubit>().saveBatch([
    for (final order in _sessionOrders) order.draft,
  ]);

  void _editSessionOrder(_BatchOrderSummary order) {
    setState(() {
      _editingSessionIndex = _sessionOrders.indexOf(order);
      _sessionOrders.remove(order);
      _channel = order.draft.channel;
      _quantities
        ..clear()
        ..addAll(order.draft.quantities);
      _discount = order.draft.discount;
      _notes = order.draft.notes;
    });
  }
}

/// Orders added this session, before Finish saves them. Tap one to edit it.
class _SessionOrdersCard extends StatelessWidget {
  const _SessionOrdersCard({required this.orders, required this.onOrderTap});

  final List<_BatchOrderSummary> orders;
  final ValueChanged<_BatchOrderSummary> onOrderTap;

  @override
  Widget build(BuildContext context) {
    final amount = NumberFormat.decimalPattern();
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'In this batch',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            'Tap an order to change it. Numbers are given when you finish.',
            style: AppTypography.bodySmall.copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: AppSpacing.space2xs),
          for (var index = 0; index < orders.length; index++) ...[
            if (index > 0) const Divider(height: 1, color: AppColors.border),
            InkWell(
              onTap: () => onOrderTap(orders[index]),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Order ${index + 1} · '
                        '${orders[index].draft.channel.label}',
                        style: AppTypography.titleSmall.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    Text(
                      context.money(amount.format(orders[index].total)),
                      style: AppTypography.metricSmall.copyWith(
                        color: AppColors.ink,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BatchOrderSummary {
  const _BatchOrderSummary({required this.draft, required this.total});

  final OrderDraft draft;
  final num total;
}
