import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_entrance.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_page_header.dart';
import 'package:restropulse/src/core/shared/widgets/app_surface_card.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_details_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_bill_card.dart';
import 'package:restropulse/src/features/sales/presentation/widgets/order_total_card.dart';

/// A saved order. Owners can edit it (order entry, prices kept as sold) or
/// delete it; either pops `true` so Sales reloads its numbers. Expects an
/// [OrderDetailsCubit] above it.
class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({
    required this.order,
    this.canManage = false,
    super.key,
  });

  final SalesOrder order;

  /// Owners edit and delete; viewers only read.
  final bool canManage;

  @override
  Widget build(BuildContext context) {
    final when =
        '${DateFormat('EEE d MMM y').format(order.orderedAt)} · '
        '${DateFormat.jm().format(order.orderedAt)}';
    final notes = order.notes?.trim() ?? '';

    return BlocListener<OrderDetailsCubit, OrderDetailsState>(
      listenWhen: (previous, current) =>
          previous.deleteStatus != current.deleteStatus,
      listener: (context, state) {
        switch (state.deleteStatus) {
          case OrderDeleteStatus.deleted:
            showToast(
              context,
              message: 'Order ${order.orderNumber} deleted',
              type: ToastType.success,
            );
            context.pop(true);
          case OrderDeleteStatus.failure:
            showToast(
              context,
              message: state.message ?? 'Could not delete this order.',
              type: ToastType.error,
            );
          case OrderDeleteStatus.idle:
          case OrderDeleteStatus.deleting:
            break;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.page,
        body: Column(
          children: [
            AppPageHeader(
              title: 'Order ${order.orderNumber}',
              subtitle: when,
              trailing: canManage
                  ? TextButton(
                      key: const ValueKey('edit-order-button'),
                      onPressed: () => _edit(context),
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
                  AppEntrance(child: OrderTotalCard(order: order)),
                  const SizedBox(height: AppSpacing.spaceMd),
                  AppEntrance(order: 1, child: OrderBillCard(order: order)),
                  if (notes.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.spaceMd),
                    AppEntrance(
                      order: 2,
                      child: AppSurfaceCard(
                        color: AppColors.saffronSoft,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AppIcon(
                              AppIcons.navNote,
                              size: 20,
                              color: AppColors.saffronInk,
                            ),
                            const SizedBox(width: AppSpacing.spaceSm),
                            Expanded(
                              child: Text(
                                notes,
                                style: AppTypography.bodyMedium.copyWith(
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (canManage) ...[
                    const SizedBox(height: AppSpacing.spaceLg),
                    Center(
                      child: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
                        builder: (context, state) => TextButton.icon(
                          key: const ValueKey('delete-order-button'),
                          onPressed:
                              state.deleteStatus == OrderDeleteStatus.deleting
                              ? null
                              : () => _confirmDelete(context),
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
                            'Delete order',
                            style: AppTypography.labelLarge.copyWith(
                              color: AppColors.chilliInk,
                            ),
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
      ),
    );
  }

  /// Edits in order entry; once saved, this screen closes too, so Sales
  /// shows the corrected order and totals.
  Future<void> _edit(BuildContext context) async {
    final saved = await context.pushNamed<bool>(
      AppRoute.editOrder.name,
      extra: order,
    );
    if (saved == true && context.mounted) context.pop(true);
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<OrderDetailsCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AppConfirmationDialog(
        key: const ValueKey('delete-order-dialog'),
        title: 'Delete order ${order.orderNumber}?',
        message:
            'It is removed from your sales, profit and insights. This can’t '
            'be undone.',
        confirmLabel: 'Delete order',
        cancelLabel: 'Keep it',
        icon: AppIcons.delete_outline_rounded,
        isDestructive: true,
      ),
    );
    if (confirmed == true) await cubit.delete(order.id);
  }
}
