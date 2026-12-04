import 'package:equatable/equatable.dart';

/// A domain-level description of something going wrong.
///
/// Sealed so the presentation layer can switch over the cases exhaustively and
/// the compiler will flag any new failure type that a screen forgot to handle:
///
/// ```dart
/// final text = switch (failure) {
///   NetworkFailure() => 'You appear to be offline.',
///   AuthFailure() => failure.message,
///   _ => 'Something went wrong.',
/// };
/// ```
sealed class Failure extends Equatable {
  const Failure(this.message, {this.cause, this.stackTrace, this.code});

  /// Human-readable description, safe to show to a user.
  final String message;

  /// The original error, kept for logging. Never shown to users.
  final Object? cause;

  final StackTrace? stackTrace;

  /// Backend-supplied identifier, where there is one (HTTP status, Supabase
  /// error code, Postgres SQLSTATE).
  final String? code;

  /// [cause] is deliberately excluded: two failures describing the same problem
  /// should compare equal even when they wrap different exception instances.
  @override
  List<Object?> get props => [message, code];

  @override
  String toString() =>
      '$runtimeType($message${code == null ? '' : ', code: $code'})';
}

/// The device has no usable connection.
class NetworkFailure extends Failure {
  const NetworkFailure(
    super.message, {
    super.cause,
    super.stackTrace,
    super.code,
  });
}

/// The request was sent but took too long.
class TimeoutFailure extends Failure {
  const TimeoutFailure(
    super.message, {
    super.cause,
    super.stackTrace,
    super.code,
  });
}

/// The backend was reached and reported a problem on its side.
class ServerFailure extends Failure {
  const ServerFailure(
    super.message, {
    super.cause,
    super.stackTrace,
    super.code,
  });
}

/// Credentials, session or permission problem.
class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.cause, super.stackTrace, super.code});
}

/// The requested resource does not exist.
class NotFoundFailure extends Failure {
  const NotFoundFailure(
    super.message, {
    super.cause,
    super.stackTrace,
    super.code,
  });
}

/// The request was rejected as invalid.
///
/// [fieldErrors] lets a form show the problem next to the offending input
/// instead of only as a toast.
class ValidationFailure extends Failure {
  const ValidationFailure(
    super.message, {
    this.fieldErrors = const {},
    super.cause,
    super.stackTrace,
    super.code,
  });

  final Map<String, String> fieldErrors;

  @override
  List<Object?> get props => [message, code, fieldErrors];
}

/// The backend is throttling us.
///
/// Distinct from [ServerFailure] because the right response is "wait and retry",
/// not "something broke" — and the UI usually wants to say so.
class RateLimitFailure extends Failure {
  const RateLimitFailure(
    super.message, {
    this.retryAfter,
    super.cause,
    super.stackTrace,
    super.code,
  });

  /// How long to wait, when the backend says.
  final Duration? retryAfter;

  @override
  List<Object?> get props => [message, code, retryAfter];
}

/// Local storage could not be read or written.
class CacheFailure extends Failure {
  const CacheFailure(
    super.message, {
    super.cause,
    super.stackTrace,
    super.code,
  });
}

/// Nothing matched — the fallback.
class UnknownFailure extends Failure {
  const UnknownFailure(
    super.message, {
    super.cause,
    super.stackTrace,
    super.code,
  });
}

/// The user backed out of a sign-in flow (closed the Google sheet).
///
/// Not an error to show: the screen goes back to idle quietly.
class AuthCancelledFailure extends Failure {
  const AuthCancelledFailure({super.cause, super.stackTrace})
    : super('Sign-in was cancelled.');
}
