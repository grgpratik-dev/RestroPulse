import 'package:flutter_test/flutter_test.dart';
import 'package:restropulse/src/core/logging/app_logger.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';

void main() {
  late List<LogRecord> captured;

  setUp(() {
    captured = [];
    AppLogger.printToConsole = false;
    AppLogger.minimumLevel = LogLevel.debug;
    AppLogger.onRecord = captured.add;
  });

  tearDown(() {
    AppLogger.onRecord = null;
    AppLogger.printToConsole = true;
    AppLogger.minimumLevel = LogLevel.debug;
  });

  test('records below the minimum level are dropped', () {
    AppLogger.minimumLevel = LogLevel.warning;

    AppLogger.debug('noise');
    AppLogger.info('noise');
    AppLogger.warning('kept');
    AppLogger.error('kept');

    expect(captured.map((r) => r.message), ['kept', 'kept']);
  });

  test('error and stack trace travel with the record', () {
    final cause = StateError('boom');
    final trace = StackTrace.current;

    AppLogger.error('failed', cause, trace);

    expect(captured.single.error, same(cause));
    expect(captured.single.stackTrace, same(trace));
  });

  test('a throwing reporter cannot break the caller', () {
    AppLogger.onRecord = (_) => throw StateError('reporter is down');

    expect(() => AppLogger.error('still fine'), returnsNormally);
  });
}
