import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/// Reports whether the device currently has usable internet access.
///
/// Registered as a lazy singleton, so the underlying [InternetConnection]
/// client — and the connectivity probes it caches — is created once for the
/// life of the app rather than per call.
///
/// Every repository call asks this first, so a probe each time would put a
/// network round trip in front of every request. A "yes" is therefore
/// remembered for [_trustYesFor]; a "no" is never remembered, so the app
/// recovers the moment the connection is back.
class InternetConnectionService {
  InternetConnectionService({
    Future<bool> Function()? probe,
    DateTime Function()? now,
  }) : _probe = probe ?? (() => InternetConnection().hasInternetAccess),
       _now = now ?? DateTime.now;

  static const Duration _trustYesFor = Duration(seconds: 10);

  final Future<bool> Function() _probe;
  final DateTime Function() _now;

  DateTime? _lastYes;

  Future<bool> hasConnection() async {
    final lastYes = _lastYes;
    if (lastYes != null && _now().difference(lastYes) < _trustYesFor) {
      return true;
    }

    final connected = await _probe();
    _lastYes = connected ? _now() : null;
    return connected;
  }
}
