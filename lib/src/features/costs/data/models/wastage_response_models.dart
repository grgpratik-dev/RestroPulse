// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/costs/data/models/costs_dates.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';

part 'wastage_response_models.freezed.dart';
part 'wastage_response_models.g.dart';

/// `wastage_reason` enum values in the database.
WastageReason wastageReasonFromDb(String value) => switch (value) {
  'overproduction' => WastageReason.overproduction,
  'expired' => WastageReason.expired,
  'preparation_mistake' => WastageReason.preparationMistake,
  'customer_return' => WastageReason.customerReturn,
  'damaged' => WastageReason.damaged,
  'other' => WastageReason.other,
  _ => throw FormatException('Unknown wastage reason: $value'),
};

String wastageReasonToDb(WastageReason reason) => switch (reason) {
  WastageReason.overproduction => 'overproduction',
  WastageReason.expired => 'expired',
  WastageReason.preparationMistake => 'preparation_mistake',
  WastageReason.customerReturn => 'customer_return',
  WastageReason.damaged => 'damaged',
  WastageReason.other => 'other',
};

/// One row of `get_wastage_summary`.
@freezed
abstract class WastageSummaryResponseModel with _$WastageSummaryResponseModel {
  const WastageSummaryResponseModel._();

  const factory WastageSummaryResponseModel({
    @JsonKey(name: 'estimated_loss') required num estimatedLoss,
    @JsonKey(name: 'total_entries') required int totalEntries,
    @JsonKey(name: 'previous_loss') @Default(0) num previousLoss,
    @JsonKey(name: 'loss_change_percent') num? lossChangePercent,
  }) = _WastageSummaryResponseModel;

  factory WastageSummaryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$WastageSummaryResponseModelFromJson(json);

  WastageSummary toEntity() => WastageSummary(
    loss: estimatedLoss,
    count: totalEntries,
    previousLoss: previousLoss,
    changePercent: lossChangePercent?.toDouble(),
  );
}

/// One row of `get_wastage_by_reason`.
@freezed
abstract class WastageReasonTotalResponseModel
    with _$WastageReasonTotalResponseModel {
  const WastageReasonTotalResponseModel._();

  const factory WastageReasonTotalResponseModel({
    required String reason,
    @JsonKey(name: 'estimated_loss') required num estimatedLoss,
    @JsonKey(name: 'total_entries') required int totalEntries,
    @JsonKey(name: 'loss_share_percent') required num lossSharePercent,
  }) = _WastageReasonTotalResponseModel;

  factory WastageReasonTotalResponseModel.fromJson(Map<String, dynamic> json) =>
      _$WastageReasonTotalResponseModelFromJson(json);

  WastageReasonTotal toEntity() => WastageReasonTotal(
    reason: wastageReasonFromDb(reason),
    loss: estimatedLoss,
    count: totalEntries,
    sharePercent: lossSharePercent.toDouble(),
  );
}

/// One row of `wastage_entries`.
@freezed
abstract class WastageEntryResponseModel with _$WastageEntryResponseModel {
  const WastageEntryResponseModel._();

  const factory WastageEntryResponseModel({
    required String id,
    @JsonKey(name: 'item_name') required String itemName,
    @JsonKey(name: 'estimated_loss') required num estimatedLoss,
    required String reason,
    num? quantity,
    String? unit,
    @JsonKey(name: 'wastage_date') required String wastageDate,
    String? notes,
  }) = _WastageEntryResponseModel;

  factory WastageEntryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$WastageEntryResponseModelFromJson(json);

  WastageEntry toEntity() => WastageEntry(
    id: id,
    itemName: itemName,
    loss: estimatedLoss,
    reason: wastageReasonFromDb(reason),
    date: localDateTime(wastageDate),
    quantity: quantity,
    unit: unit == null ? null : WastageUnit.values.byName(unit!),
    notes: notes,
  );
}
