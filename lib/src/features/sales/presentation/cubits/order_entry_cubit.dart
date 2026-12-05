import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sellable_items_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/save_order_batch_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/save_order_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/update_order_usecase.dart';

part 'order_entry_cubit.freezed.dart';

enum MenuItemsStatus { loading, loaded, failure }

/// What the last save did; the screen reacts in a BlocListener.
enum OrderSubmitStatus { idle, saving, savedOrder, savedBatch, failure }

@freezed
abstract class OrderEntryState with _$OrderEntryState {
  const factory OrderEntryState({
    @Default(MenuItemsStatus.loading) MenuItemsStatus itemsStatus,
    @Default(<MenuItemSnapshot>[]) List<MenuItemSnapshot> items,
    @Default(OrderSubmitStatus.idle) OrderSubmitStatus submitStatus,
    String? message,
  }) = _OrderEntryState;
}

/// Loads the sellable menu and saves new orders, a whole batch, or changes
/// to a saved order. The order being composed (quantities, discount, note)
/// is form state and stays in the screen.
final class OrderEntryCubit extends Cubit<OrderEntryState> {
  OrderEntryCubit(
    this._getItems,
    this._saveOrder,
    this._saveBatch,
    this._updateOrder,
  ) : super(const OrderEntryState());

  final GetSellableItemsUsecase _getItems;
  final SaveOrderUsecase _saveOrder;
  final SaveOrderBatchUsecase _saveBatch;
  final UpdateOrderUsecase _updateOrder;

  /// With [editing], the dishes already on that order are listed at the
  /// price they were sold at (that is what the server keeps), and ones no
  /// longer on the menu are added so they can still be changed.
  Future<void> loadItems({SalesOrder? editing}) async {
    emit(state.copyWith(itemsStatus: MenuItemsStatus.loading, message: null));
    final result = await _getItems(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          itemsStatus: MenuItemsStatus.failure,
          message: failure.message,
        ),
        (items) => state.copyWith(
          itemsStatus: MenuItemsStatus.loaded,
          items: editing == null ? items : withSoldPrices(items, editing),
        ),
      ),
    );
  }

  /// [menu] with [order]'s dishes at their sold price and name.
  static List<MenuItemSnapshot> withSoldPrices(
    List<MenuItemSnapshot> menu,
    SalesOrder order,
  ) {
    final sold = {
      for (final line in order.items)
        if (line.menuItemId.isNotEmpty) line.menuItemId: line,
    };
    MenuItemSnapshot asSold(SalesOrderItem line, String category) =>
        MenuItemSnapshot(
          id: line.menuItemId,
          name: line.name,
          category: category,
          sellingPrice: line.unitPrice,
          estimatedCost: line.unitCost,
        );
    final onMenu = {for (final item in menu) item.id};
    return [
      for (final item in menu)
        sold.containsKey(item.id)
            ? asSold(sold[item.id]!, item.category)
            : item,
      for (final line in sold.values)
        if (!onMenu.contains(line.menuItemId)) asSold(line, 'On this order'),
    ];
  }

  Future<void> updateOrder(String id, OrderDraft draft) async {
    if (state.submitStatus == OrderSubmitStatus.saving) return;
    emit(state.copyWith(submitStatus: OrderSubmitStatus.saving, message: null));
    final result = await _updateOrder((id: id, draft: draft));
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          submitStatus: OrderSubmitStatus.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(submitStatus: OrderSubmitStatus.savedOrder),
      ),
    );
  }

  Future<void> saveOrder(OrderDraft draft) async {
    if (state.submitStatus == OrderSubmitStatus.saving) return;
    emit(state.copyWith(submitStatus: OrderSubmitStatus.saving, message: null));
    final result = await _saveOrder(draft);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          submitStatus: OrderSubmitStatus.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(submitStatus: OrderSubmitStatus.savedOrder),
      ),
    );
  }

  Future<void> saveBatch(List<OrderDraft> drafts) async {
    if (state.submitStatus == OrderSubmitStatus.saving || drafts.isEmpty) {
      return;
    }
    emit(state.copyWith(submitStatus: OrderSubmitStatus.saving, message: null));
    final result = await _saveBatch(drafts);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          submitStatus: OrderSubmitStatus.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(submitStatus: OrderSubmitStatus.savedBatch),
      ),
    );
  }
}
