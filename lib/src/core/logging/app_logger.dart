import 'package:logger/logger.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';

/// One log record, as handed to [AppLogger.onRecord].
class LogRecord {
  const LogRecord(this.level, this.message, [this.error, this.stackTrace]);

  final LogLevel level;
  final String message;
  final Object? error;
  final StackTrace? stackTrace;
}

/// The app's logging facade.
///
/// Call sites use this and never `print()` or a logging package directly, so
/// the console backend can change without a codebase-wide edit.
///
/// Two knobs, both set in `bootstrap()`:
///
/// * [minimumLevel] — anything below it is dropped. This is what keeps release
///   builds quiet, rather than a `kDebugMode` check buried in here.
/// * [onRecord] — an optional hook. Attach a crash reporter to it in
///   production; tests use it to assert what was logged.
abstract final class AppLogger {
  const AppLogger._();

  static final Logger _console = Logger(
    // Build mode decides nothing here — [minimumLevel] does.
    filter: ProductionFilter(),
    printer: PrettyPrinter(
      // Call frames are noise on ordinary messages; errors get a real trace.
      methodCount: 0,
      errorMethodCount: 8,
      lineLength: 100,
      // IDE debug consoles (VS Code, Windsurf, Android Studio) do not
      // interpret ANSI escapes, so colours render as literal `^[[38;5;12m`
      // noise around every line. Off by default; flip on when running in a
      // real terminal.
      colors: false,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  /// Records below this are discarded. Set once during startup.
  static LogLevel minimumLevel = LogLevel.debug;

  /// Whether to print. Turn off in release, where nobody reads the console.
  static bool printToConsole = true;

  /// Called for every record that passes [minimumLevel].
  ///
  /// This is the crash-reporting seam. In `bootstrap()` for the prod flavor:
  ///
  /// ```dart
  /// AppLogger.onRecord = (record) {
  ///   if (record.level != LogLevel.error) return;
  ///   Sentry.captureException(
  ///     record.error ?? record.message,
  ///     stackTrace: record.stackTrace,
  ///   );
  /// };
  /// ```
  ///
  /// Scrub first: emails, tokens and user content must not leave the device.
  static void Function(LogRecord record)? onRecord;

  static void debug(String message) => _write(LogLevel.debug, message);

  static void info(String message) => _write(LogLevel.info, message);

  static void warning(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) => _write(LogLevel.warning, message, error, stackTrace);

  static void error(String message, [Object? error, StackTrace? stackTrace]) =>
      _write(LogLevel.error, message, error, stackTrace);

  static void _write(
    LogLevel level,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    if (level.index < minimumLevel.index) return;

    if (printToConsole) {
      switch (level) {
        case LogLevel.debug:
          _console.d(message, error: error, stackTrace: stackTrace);
        case LogLevel.info:
          _console.i(message, error: error, stackTrace: stackTrace);
        case LogLevel.warning:
          _console.w(message, error: error, stackTrace: stackTrace);
        case LogLevel.error:
          _console.e(message, error: error, stackTrace: stackTrace);
      }
    }

    try {
      onRecord?.call(LogRecord(level, message, error, stackTrace));
    } catch (_) {
      // Swallowed on purpose: a failing reporter must not take down the app,
      // and it cannot report its own failure without recursing.
    }
  }
}
