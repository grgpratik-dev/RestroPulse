import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';

void main() {
  // Every repository call asks this first, so a "yes" must not cost a network
  // probe each time — and a "no" must never stick.
  group('InternetConnectionService', () {
    late DateTime clock;
    late int probes;
    late bool online;
    late InternetConnectionService service;

    setUp(() {
      clock = DateTime(2026, 1, 1);
      probes = 0;
      online = true;
      service = InternetConnectionService(
        probe: () async {
          probes++;
          return online;
        },
        now: () => clock,
      );
    });

    test('a recent yes is trusted without probing again', () async {
      expect(await service.hasConnection(), isTrue);
      clock = clock.add(const Duration(seconds: 5));
      expect(await service.hasConnection(), isTrue);

      expect(probes, 1);
    });

    test('an old yes is checked again', () async {
      await service.hasConnection();
      clock = clock.add(const Duration(seconds: 11));
      await service.hasConnection();

      expect(probes, 2);
    });

    test('a no is never remembered, so recovery is immediate', () async {
      online = false;
      expect(await service.hasConnection(), isFalse);

      online = true;
      expect(await service.hasConnection(), isTrue);
      expect(probes, 2);
    });
  });
}
