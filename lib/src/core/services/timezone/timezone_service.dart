import 'package:flutter_timezone/flutter_timezone.dart';

/// Reads the device's timezone settings (IANA names, e.g. `Asia/Kathmandu`).
///
/// A plain service so callers can be tested with a fake instead of the
/// platform channel.
class TimezoneService {
  /// The timezone the device is set to.
  Future<String> deviceTimezone() async {
    final timezone = await FlutterTimezone.getLocalTimezone();
    return timezone.identifier;
  }

  /// Every timezone the device knows, sorted and without duplicates.
  Future<List<String>> availableTimezones() async {
    final timezones = await FlutterTimezone.getAvailableTimezones();
    return (timezones.map((timezone) => timezone.identifier).toSet().toList()
      ..sort());
  }
}
