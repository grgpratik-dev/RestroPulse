import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/sales/domain/usecases/delete_order_usecase.dart';

part 'order_details_cubit.freezed.dart';

enum OrderDeleteStatus { idle, deleting, deleted, failure }

@freezed
abstract class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState({
    @Default(OrderDeleteStatus.idle) OrderDeleteStatus deleteStatus,
    String? message,
  }) = _OrderDetailsState;
}

/// Deletes the order on the details screen. Editing opens order entry, so
/// it needs nothing here.
final class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(this._deleteOrder) : super(const OrderDetailsState());

  final DeleteOrderUsecase _deleteOrder;

  Future<void> delete(String orderId) async {
    if (state.deleteStatus == OrderDeleteStatus.deleting) return;
    emit(const OrderDetailsState(deleteStatus: OrderDeleteStatus.deleting));
    final result = await _deleteOrder(orderId);
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => OrderDetailsState(
          deleteStatus: OrderDeleteStatus.failure,
          message: failure.message,
        ),
        (_) => const OrderDetailsState(deleteStatus: OrderDeleteStatus.deleted),
      ),
    );
  }
}
