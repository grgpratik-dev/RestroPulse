import 'package:google_sign_in/google_sign_in.dart';
import 'package:restropulse/src/core/error/failure.dart';

/// Turns a Google sign-in error into a [Failure].
///
/// Called only by `AppErrorHandler`. A cancelled sheet becomes
/// [AuthCancelledFailure] so the screen can stay quiet instead of showing an
/// error the user caused on purpose.
Failure mapGoogleSignInFailure(
  GoogleSignInException error,
  StackTrace? stackTrace,
) {
  if (error.code == GoogleSignInExceptionCode.canceled) {
    return AuthCancelledFailure(cause: error, stackTrace: stackTrace);
  }

  final message = switch (error.code) {
    GoogleSignInExceptionCode.interrupted =>
      'Google sign-in was interrupted. Please try again.',
    GoogleSignInExceptionCode.clientConfigurationError ||
    GoogleSignInExceptionCode.providerConfigurationError =>
      'Google sign-in is currently unavailable.',
    GoogleSignInExceptionCode.uiUnavailable =>
      'Could not open Google sign-in. Please try again.',
    GoogleSignInExceptionCode.userMismatch =>
      'Please continue with the same Google account.',
    _ => 'Could not sign in with Google. Please try again.',
  };

  return AuthFailure(
    message,
    cause: error,
    stackTrace: stackTrace,
    code: error.code.name,
  );
}
