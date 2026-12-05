// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/sales/data/models/sales_response_models.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';

part 'order_request_model.freezed.dart';
part 'order_request_model.g.dart';

/// One order as `create_order` / `create_orders_batch` expect it. Prices are
/// not sent: the database snapshots them from the menu.
@freezed
abstract class OrderRequestModel with _$OrderRequestModel {
  // explicitToJson: the nested lines must become JSON maps, not objects.
  @JsonSerializable(explicitToJson: true)
  const factory OrderRequestModel({
    required String channel,
    required List<OrderLineRequestModel> items,
    @JsonKey(name: 'discount_amount') required num discountAmount,
    String? notes,
  }) = _OrderRequestModel;

  factory OrderRequestModel.fromDraft(OrderDraft draft) => OrderRequestModel(
    channel: orderChannelToDb(draft.channel),
    items: [
      for (final entry in draft.quantities.entries)
        OrderLineRequestModel(menuItemId: entry.key, quantity: entry.value),
    ],
    discountAmount: draft.discount,
    notes: draft.notes == null || draft.notes!.trim().isEmpty
        ? null
        : draft.notes!.trim(),
  );

  factory OrderRequestModel.fromJson(Map<String, dynamic> json) =>
      _$OrderRequestModelFromJson(json);
}

@freezed
abstract class OrderLineRequestModel with _$OrderLineRequestModel {
  const factory OrderLineRequestModel({
    @JsonKey(name: 'menu_item_id') required String menuItemId,
    required int quantity,
  }) = _OrderLineRequestModel;

  factory OrderLineRequestModel.fromJson(Map<String, dynamic> json) =>
      _$OrderLineRequestModelFromJson(json);
}
