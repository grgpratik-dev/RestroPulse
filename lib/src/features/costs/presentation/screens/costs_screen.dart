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
import 'package:restropulse/src/core/shared/widgets/app_entrance.dart';
import 'package:restropulse/src/core/shared/widgets/app_period_control.dart';
import 'package:restropulse/src/core/shared/widgets/app_screen_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_section_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_skeleton.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/presentation/costs_details_result.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expenses_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_day_list.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_empty_card.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_segment_switch.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_summary_card.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/expense_tile.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/wastage_tile.dart';

/// The Costs tab (spec §51): where the money goes, as Expenses | Wastage
/// over one period (1M by default). Expects an [ExpensesCubit] and a
/// [WastageCubit] above it, created with the restaurant's local date.
class CostsScreen extends StatefulWidget {
  const CostsScreen({
    this.canManage = true,
    this.initialSegment = CostsSegment.expenses,
    super.key,
  });

  /// Owners record costs; Viewers only read.
  final bool canManage;
  final CostsSegment initialSegment;

  @override
  State<CostsScreen> createState() => _CostsScreenState();
}

class _CostsScreenState extends State<CostsScreen> {
  late CostsSegment _segment = widget.initialSegment;

  bool get _onExpenses => _segment == CostsSegment.expenses;

  @override
  void didUpdateWidget(CostsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSegment != widget.initialSegment) {
      _segment = widget.initialSegment;
    }
  }

  @override
  Widget build(BuildContext context) {
    final expenses = context.watch<ExpensesCubit>().state;
    final wastage = context.watch<WastageCubit>().state;
    final period = _onExpenses ? expenses.period : wastage.period;

    return Column(
      children: [
        AppScreenHeader(
          title: 'Costs',
          actionLabel: widget.canManage
              ? (_onExpenses ? 'Expense' : 'Wastage')
              : null,
          onAction: widget.canManage ? _record : null,
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification.metrics.extentAfter < 400) {
                  _onExpenses
                      ? context.read<ExpensesCubit>().loadMore()
                      : context.read<WastageCubit>().loadMore();
                }
                return false;
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                  top: AppSpacing.spaceXs,
                  bottom: AppBottomNavBar.totalHeight + AppSpacing.spaceMd,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceMd,
                    ),
                    child: CostsSegmentSwitch(
                      selected: _segment,
                      onSelected: (segment) =>
                          setState(() => _segment = segment),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceSm),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceMd,
                    ),
                    child: AppPeriodControl(
                      selected: period,
                      onSelected: _selectPeriod,
                      onCustom: _pickRange,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  ...(_onExpenses ? _expenses(expenses) : _wastage(wastage)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _expenses(ExpensesState state) {
    if (state.status == ExpensesStatus.failure) {
      return [_failure('Could not load expenses', state.message)];
    }
    final summary = state.summary;
    if (summary == null) {
      return const [_CostsSkeleton()];
    }
    final money = NumberFormat.decimalPattern();
    return [
      if (!state.hasExpenses)
        _padded(
          CostsEmptyCard(
            icon: AppIcons.receipt_long_outlined,
            title: 'No expenses in this period',
            message: widget.canManage
                ? 'Add bills, wages and stock as you pay them to see where '
                      'your money goes.'
                : 'Expenses will appear here once the owner records them.',
            actionLabel: widget.canManage ? 'Add an expense' : null,
            onAction: widget.canManage ? _record : null,
          ),
        )
      else ...[
        AppEntrance(
          child: _padded(
            CostsSummaryCard(
              rangeLabel: _rangeLabel(state.range, state.period),
              total: summary.total,
              changePercent: summary.changePercent,
              comparisonLabel: _comparisonLabel(state.days, state.period),
              slices: costsSlicesOf(
                state.categories,
                label: (row) => row.categoryName,
                value: (row) => row.total,
              ),
              figures: [
                for (final type in ExpenseType.values)
                  (
                    label: type.label,
                    value: context.money(
                      money.format(state.totalFor(type).round()),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.spaceLg),
      ],
      if (!state.hasExpenses)
        Center(
          child: TextButton(
            key: const ValueKey('costs-categories-link'),
            onPressed: _openCategories,
            style: TextButton.styleFrom(foregroundColor: AppColors.brand),
            child: const Text('Manage expense categories'),
          ),
        )
      else
        AppEntrance(
          order: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSectionHeader(
                title: 'Expenses',
                actionLabel: 'Categories',
                onAction: _openCategories,
              ),
              if (state.hasExpenses) ...[
                const SizedBox(height: AppSpacing.spaceXs),
                _padded(
                  CostsDayList<Expense>(
                    items: state.expenses,
                    dayOf: (expense) => expense.expenseAt,
                    showDays: state.days > 1,
                    loadingMore: state.loadingMore,
                    tileOf: (expense) => ExpenseTile(
                      expense: expense,
                      onTap: () => _openExpense(expense),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
    ];
  }

  List<Widget> _wastage(WastageState state) {
    if (state.status == WastageStatus.failure) {
      return [_failure('Could not load wastage', state.message)];
    }
    final summary = state.summary;
    if (summary == null) {
      return const [_CostsSkeleton()];
    }
    if (!state.hasWastage) {
      return [
        _padded(
          CostsEmptyCard(
            icon: AppIcons.wastage,
            title: 'No wastage in this period',
            message: widget.canManage
                ? 'Note food you throw away and what it cost. Small losses '
                      'add up.'
                : 'Wastage will appear here once the owner records it.',
            actionLabel: widget.canManage ? 'Record wastage' : null,
            onAction: widget.canManage ? _record : null,
          ),
        ),
      ];
    }
    final top = [...state.reasons]..sort((a, b) => b.loss.compareTo(a.loss));
    return [
      AppEntrance(
        child: _padded(
          CostsSummaryCard(
            rangeLabel: _rangeLabel(state.range, state.period),
            total: summary.loss,
            changePercent: summary.changePercent,
            comparisonLabel: _comparisonLabel(state.days, state.period),
            slices: costsSlicesOf(
              state.reasons.where((row) => row.loss > 0).toList(),
              label: (row) => row.reason.label,
              value: (row) => row.loss,
            ),
            figures: [
              (label: 'Entries', value: '${summary.count}'),
              (
                label: 'Top reason',
                value: top.isEmpty ? '—' : top.first.reason.label,
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.spaceLg),
      AppEntrance(
        order: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSectionHeader(
              title: 'Wastage',
              trailingText: '${summary.count}',
            ),
            const SizedBox(height: AppSpacing.spaceXs),
            _padded(
              CostsDayList<WastageEntry>(
                items: state.entries,
                dayOf: (entry) => entry.date,
                showDays: true,
                loadingMore: state.loadingMore,
                tileOf: (entry) =>
                    WastageTile(entry: entry, onTap: () => _openWastage(entry)),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  Widget _padded(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
    child: child,
  );

  Widget _failure(String title, String? message) => AppStateMessage(
    icon: AppIcons.cloud_off_rounded,
    title: title,
    message: message ?? 'Check your connection and try again.',
    actions: [
      FilledButton(onPressed: _refresh, child: const Text('Try again')),
    ],
  );

  /// Both sides share the period.
  Future<void> _selectPeriod(AppPeriod period) => Future.wait([
    context.read<ExpensesCubit>().selectPeriod(period),
    context.read<WastageCubit>().selectPeriod(period),
  ]);

  Future<void> _pickRange() async {
    final expenses = context.read<ExpensesCubit>();
    final wastage = context.read<WastageCubit>();
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: expenses.state.range,
      firstDate: DateTime(2025),
      lastDate: expenses.state.today,
    );
    if (picked == null) return;
    await Future.wait([
      expenses.selectCustomRange(picked),
      wastage.selectCustomRange(picked),
    ]);
  }

  /// Reloads the restaurant's date first so the period follows its midnight.
  Future<void> _refresh() async {
    final restaurant = context.read<RestaurantContextCubit>();
    final expenses = context.read<ExpensesCubit>();
    final wastage = context.read<WastageCubit>();
    await restaurant.load();
    final today = restaurant.state.context?.localDate;
    await Future.wait([
      expenses.load(today: today),
      wastage.load(today: today),
    ]);
  }

  Future<void> _record() async {
    final saved = await context.pushNamed<bool>(
      _onExpenses ? AppRoute.addExpense.name : AppRoute.addWastage.name,
    );
    if (!mounted || saved != true) return;
    _onExpenses
        ? await context.read<ExpensesCubit>().load()
        : await context.read<WastageCubit>().load();
  }

  Future<void> _openCategories() async {
    await context.pushNamed(AppRoute.expenseCategories.name);
    if (mounted) await context.read<ExpensesCubit>().load();
  }

  Future<void> _openExpense(Expense expense) async {
    final cubit = context.read<ExpensesCubit>();
    final result = await context.pushNamed<CostsDetailsResult>(
      AppRoute.expenseDetails.name,
      extra: expense,
    );
    if (!mounted || result == null) return;
    if (result == CostsDetailsResult.edited) {
      await cubit.load();
      return;
    }
    final failure = await cubit.delete(expense.id);
    if (!mounted) return;
    showToast(
      context,
      message: failure?.message ?? 'Expense deleted',
      type: failure == null ? ToastType.success : ToastType.error,
    );
  }

  Future<void> _openWastage(WastageEntry entry) async {
    final cubit = context.read<WastageCubit>();
    final result = await context.pushNamed<CostsDetailsResult>(
      AppRoute.wastageDetails.name,
      extra: entry,
    );
    if (!mounted || result == null) return;
    if (result == CostsDetailsResult.edited) {
      await cubit.load();
      return;
    }
    final failure = await cubit.delete(entry.id);
    if (!mounted) return;
    showToast(
      context,
      message: failure?.message ?? 'Wastage deleted',
      type: failure == null ? ToastType.success : ToastType.error,
    );
  }

  String _rangeLabel(DateTimeRange range, AppPeriod period) {
    final day = DateFormat('EEE d MMM');
    if (range.start == range.end) {
      return period == AppPeriod.today
          ? 'Today · ${day.format(range.start)}'
          : day.format(range.start);
    }
    final sameYear = range.start.year == range.end.year;
    final start = DateFormat(
      sameYear ? 'd MMM' : 'd MMM y',
    ).format(range.start);
    return '$start – ${DateFormat('d MMM y').format(range.end)}';
  }

  String _comparisonLabel(int days, AppPeriod period) => switch (days) {
    1 when period == AppPeriod.today => 'yesterday',
    1 => 'the day before',
    final days => 'the previous $days days',
  };
}

class _CostsSkeleton extends StatelessWidget {
  const _CostsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: Column(
        children: [
          AppSkeleton(height: 300, borderRadius: AppRadius.xl),
          SizedBox(height: AppSpacing.spaceMd),
          AppSkeleton(height: 200, borderRadius: AppRadius.xl),
        ],
      ),
    );
  }
}
