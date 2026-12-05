enum WastageReason {
  overproduction('Overproduction'),
  expired('Expired'),
  preparationMistake('Prep mistake'),
  customerReturn('Customer return'),
  damaged('Damaged'),
  other('Other');

  const WastageReason(this.label);

  final String label;
}

enum WastageUnit {
  kg('kg'),
  g('g'),
  pcs('pcs'),
  portions('portions'),
  litres('litres'),
  other('other');

  const WastageUnit(this.label);

  final String label;
}

/// Food or stock thrown away, with what it cost. [date] is a
/// restaurant-local day.
final class WastageEntry {
  const WastageEntry({
    required this.id,
    required this.itemName,
    required this.loss,
    required this.reason,
    required this.date,
    this.quantity,
    this.unit,
    this.notes,
  });

  final String id;
  final String itemName;
  final num loss;
  final WastageReason reason;
  final DateTime date;

  /// Set together with [unit], or both null.
  final num? quantity;
  final WastageUnit? unit;
  final String? notes;
}

/// What the owner fills in to record or change wastage.
typedef WastageDraft = ({
  String? id,
  String itemName,
  num loss,
  WastageReason reason,
  DateTime date,
  num? quantity,
  WastageUnit? unit,
  String? notes,
});

/// Wastage totals for a period (`get_wastage_summary`).
final class WastageSummary {
  const WastageSummary({
    required this.loss,
    required this.count,
    required this.previousLoss,
    required this.changePercent,
  });

  final num loss;
  final int count;
  final num previousLoss;

  /// Null when the previous period had no wastage.
  final double? changePercent;
}

/// One reason's share of a period (`get_wastage_by_reason`).
final class WastageReasonTotal {
  const WastageReasonTotal({
    required this.reason,
    required this.loss,
    required this.count,
    required this.sharePercent,
  });

  final WastageReason reason;
  final num loss;
  final int count;
  final double sharePercent;
}
