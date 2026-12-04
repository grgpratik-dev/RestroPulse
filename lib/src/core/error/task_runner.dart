import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/core/error/error_handler.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/logging/app_logger.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';

/// Runs [action] and converts anything it throws into a typed [Failure].
///
/// This is the exception/[Either] boundary. Below it (datasources, SDK calls)
/// code throws normally; above it (repositories and up) everything is an
/// `Either<Failure, T>`.
///
/// Pass [connection] when the action needs the network: connectivity is then
/// checked first and the action skipped entirely if the device is offline,
/// which distinguishes "no connection" from "the server rejected us".
///
/// It is a parameter rather than a lookup so this stays a pure function —
/// `core/` must not reach into the service locator, which lives in `app/`.
///
/// Note this reports; it does not present. Showing the user something is the
/// presentation layer's job, so that a caller which wants to handle a failure
/// inline is not overruled by a toast it never asked for.
Future<Either<Failure, T>> runTask<T>(
  Future<T> Function() action, {
  InternetConnectionService? connection,
}) async {
  if (connection != null) {
    final hasNetwork = await connection.hasConnection();

    if (!hasNetwork) {
      AppLogger.warning('Skipped task: device is offline');
      return left(
        const NetworkFailure(
          'No internet connection. Check your network and try again.',
        ),
      );
    }
  }

  try {
    return right(await action());
  } catch (error, stackTrace) {
    final failure = AppErrorHandler.toFailure(error, stackTrace);
    AppLogger.error('Task failed: $failure', error, stackTrace);
    return left(failure);
  }
}
