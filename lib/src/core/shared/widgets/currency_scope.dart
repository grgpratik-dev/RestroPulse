import 'package:flutter/widgets.dart';

/// Makes the restaurant's currency symbol available to every screen.
///
/// `App` places one above the navigator, fed by the restaurant context, so
/// pushed routes see it too. Widgets format money with [BuildContext.money]
/// instead of writing a symbol themselves.
class CurrencyScope extends InheritedWidget {
  const CurrencyScope({required this.symbol, required super.child, super.key});

  final String symbol;

  /// The nearest symbol, or an empty string when no scope is present
  /// (isolated widget tests).
  static String symbolOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CurrencyScope>()?.symbol ?? '';

  @override
  bool updateShouldNotify(CurrencyScope oldWidget) =>
      oldWidget.symbol != symbol;
}

extension CurrencyFormatting on BuildContext {
  /// Prefixes an already formatted amount with the restaurant's symbol:
  /// `context.money('1,250')` → "Rs 1,250".
  String money(String formattedAmount) {
    final symbol = CurrencyScope.symbolOf(this);
    return symbol.isEmpty ? formattedAmount : '$symbol $formattedAmount';
  }
}
