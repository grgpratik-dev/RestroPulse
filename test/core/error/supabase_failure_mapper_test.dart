import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import 'package:restropulse/src/core/error/error_handler.dart';
import 'package:restropulse/src/core/error/failure.dart';

Failure map(Object error) => AppErrorHandler.toFailure(error);

void main() {
  group('Supabase auth errors', () {
    test(
      'invalid_credentials is recognised even though the SDK enum omits it',
      () {
        // ErrorCode.fromCode('invalid_credentials') returns null — the single
        // most common auth error would otherwise fall through to the default.
        expect(sb.ErrorCode.fromCode('invalid_credentials'), isNull);

        final failure = map(
          const sb.AuthApiException(
            'Invalid login credentials',
            code: 'invalid_credentials',
          ),
        );

        expect(failure, isA<AuthFailure>());
        expect(failure.message, 'The email or password is incorrect.');
        expect(failure.code, 'invalid_credentials');
      },
    );

    test('email_not_confirmed tells the user what to do next', () {
      final failure = map(
        const sb.AuthApiException(
          'Email not confirmed',
          code: 'email_not_confirmed',
        ),
      );

      expect(failure, isA<AuthFailure>());
      expect(failure.message, contains('confirm your email'));
    });

    test('an existing account becomes a field error on email', () {
      final failure = map(
        const sb.AuthApiException(
          'User already registered',
          code: 'email_exists',
        ),
      );

      expect(failure, isA<ValidationFailure>());
      expect(
        (failure as ValidationFailure).fieldErrors['email'],
        contains('already exists'),
      );
    });

    test('a weak password carries its reasons onto the password field', () {
      final failure = map(
        sb.AuthWeakPasswordException(
          message: 'Password is too weak',
          statusCode: '422',
          reasons: const ['length', 'pwned'],
        ),
      );

      expect(failure, isA<ValidationFailure>());
      final message = (failure as ValidationFailure).fieldErrors['password']!;
      expect(message, contains('make it longer'));
      expect(message, contains('data breach'));
    });

    test('rate limiting is its own type, not a generic server error', () {
      final failure = map(
        const sb.AuthApiException(
          'Too many requests',
          code: 'over_email_send_rate_limit',
        ),
      );

      expect(failure, isA<RateLimitFailure>());
    });

    test('a missing session asks the user to sign in again', () {
      final failure = map(sb.AuthSessionMissingException());

      expect(failure, isA<AuthFailure>());
      expect(failure.message, contains('sign in again'));
    });

    test('a retryable fetch failure is a network problem', () {
      final failure = map(
        sb.AuthRetryableFetchException(message: 'connection closed'),
      );

      expect(failure, isA<NetworkFailure>());
    });

    test('session_expired maps to AuthFailure', () {
      final failure = map(
        const sb.AuthApiException('Session expired', code: 'session_expired'),
      );

      expect(failure, isA<AuthFailure>());
    });

    test('signup_disabled is a configuration problem, not a user one', () {
      final failure = map(
        const sb.AuthApiException(
          'Signups not allowed',
          code: 'signup_disabled',
        ),
      );

      expect(failure, isA<ServerFailure>());
    });

    test('an unknown code falls back to the status code', () {
      final failure = map(
        const sb.AuthApiException('Teapot', statusCode: '429'),
      );

      expect(failure, isA<RateLimitFailure>());
    });

    test('an unmapped code keeps Supabase\'s own message', () {
      final failure = map(
        const sb.AuthApiException(
          'Something specific happened',
          code: 'mfa_challenge_expired',
        ),
      );

      expect(failure, isA<AuthFailure>());
      expect(failure.message, 'Something specific happened');
    });
  });

  group('Postgrest errors', () {
    test('constraint violations become field-level validation failures', () {
      for (final code in const ['23505', '23503', '23502', '23514', '22P02']) {
        expect(
          map(sb.PostgrestException(message: 'x', code: code)),
          isA<ValidationFailure>(),
          reason: 'code $code',
        );
      }
    });

    test('an RLS rejection becomes AuthFailure', () {
      expect(
        map(const sb.PostgrestException(message: 'denied', code: '42501')),
        isA<AuthFailure>(),
      );
    });

    test('an expired JWT asks for a fresh sign-in', () {
      expect(
        map(const sb.PostgrestException(message: 'jwt', code: 'PGRST301')),
        isA<AuthFailure>(),
      );
    });

    test('no matching row becomes NotFoundFailure', () {
      expect(
        map(const sb.PostgrestException(message: 'none', code: 'PGRST116')),
        isA<NotFoundFailure>(),
      );
    });

    test('a cancelled query becomes TimeoutFailure', () {
      expect(
        map(const sb.PostgrestException(message: 'cancelled', code: '57014')),
        isA<TimeoutFailure>(),
      );
    });

    test('anything else hides the backend message', () {
      final failure = map(
        const sb.PostgrestException(message: 'boom', code: 'XX000'),
      );

      expect(failure, isA<ServerFailure>());
      expect(failure.message, isNot(contains('boom')));
    });

    test('a known raised message is reworded for the screen', () {
      final failure = map(
        const sb.PostgrestException(
          message: 'Invalid or inactive restaurant join code',
          code: 'P0001',
        ),
      );

      expect(failure, isA<ValidationFailure>());
      expect(failure.message, contains('no longer active'));
    });

    test('an unlisted raised message is not shown as is', () {
      final failure = map(
        const sb.PostgrestException(
          message: 'Start must be before end',
          code: 'P0001',
        ),
      );

      expect(failure, isA<ServerFailure>());
      expect(failure.message, isNot(contains('Start must')));
    });

    test('a function missing from the server is a support problem', () {
      for (final code in const ['PGRST202', '42703', '42883']) {
        final failure = map(sb.PostgrestException(message: 'x', code: code));
        expect(failure, isA<ServerFailure>(), reason: 'code $code');
        expect(failure.message, contains('contact support'));
      }
    });
  });

  group('Storage errors', () {
    test('status codes map to distinct failure types', () {
      Failure at(String status) =>
          map(sb.StorageException('x', statusCode: status));

      expect(at('403'), isA<AuthFailure>());
      expect(at('404'), isA<NotFoundFailure>());
      expect(at('409'), isA<ValidationFailure>());
      expect(at('413'), isA<ValidationFailure>());
      expect(at('429'), isA<RateLimitFailure>());
      expect(at('500'), isA<ServerFailure>());
    });
  });
}
