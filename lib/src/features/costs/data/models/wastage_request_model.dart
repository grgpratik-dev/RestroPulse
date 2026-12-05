// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/costs/data/models/costs_dates.dart';
import 'package:restropulse/src/features/costs/data/models/wastage_response_models.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';

part 'wastage_request_model.freezed.dart';
part 'wastage_request_model.g.dart';

/// The `wastage_entries` columns the owner sets.
@freezed
abstract class WastageRequestModel with _$WastageRequestModel {
  const factory WastageRequestModel({
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'estimated_loss') required num estimatedLoss,
    required String reason,
    num? quantity,
    String? unit,
    @JsonKey(name: 'wastage_date') required String wastageDate,
    String? notes,
  }) = _WastageRequestModel;

  /// Quantity and unit go together (a database rule): one without the other
  /// is sent as neither.
  factory WastageRequestModel.fromDraft(WastageDraft draft) {
    final hasQuantity = draft.quantity != null && draft.unit != null;
    return WastageRequestModel(
      itemName: draft.itemName.trim(),
      estimatedLoss: draft.loss,
      reason: wastageReasonToDb(draft.reason),
      quantity: hasQuantity ? draft.quantity : null,
      unit: hasQuantity ? draft.unit!.name : null,
      wastageDate: dbDate(draft.date),
      notes: draft.notes,
    );
  }

  factory WastageRequestModel.fromJson(Map<String, dynamic> json) =>
      _$WastageRequestModelFromJson(json);
}
