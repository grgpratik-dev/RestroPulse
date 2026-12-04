import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:restropulse/src/core/error/error_handler.dart';
import 'package:restropulse/src/core/error/failure.dart';

void main() {
  test('a closed Google sheet is a cancellation, not an error', () {
    const exception = GoogleSignInException(
      code: GoogleSignInExceptionCode.canceled,
    );

    expect(AppErrorHandler.toFailure(exception), isA<AuthCancelledFailure>());
  });

  test('configuration errors hide the provider detail', () {
    const exception = GoogleSignInException(
      code: GoogleSignInExceptionCode.providerConfigurationError,
      description: 'Sensitive provider details',
    );

    final failure = AppErrorHandler.toFailure(exception);

    expect(failure, isA<AuthFailure>());
    expect(failure.message, 'Google sign-in is currently unavailable.');
    expect(failure.code, 'providerConfigurationError');
  });
}
