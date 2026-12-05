import 'package:intl/intl.dart';

/// Display symbol for an ISO 4217 code: NPR → "Rs", USD → "$", EUR → "€".
///
/// Falls back to the code itself for currencies intl has no symbol for.
String currencySymbolFor(String currencyCode) {
  try {
    return NumberFormat.simpleCurrency(name: currencyCode).currencySymbol;
  } on Object {
    return currencyCode;
  }
}
