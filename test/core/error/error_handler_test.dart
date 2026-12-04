import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:restropulse/src/core/error/error_handler.dart';
import 'package:restropulse/src/core/error/failure.dart';

void main() {
  group('AppErrorHandler.toFailure', () {
    test('passes an existing Failure through without re-wrapping', () {
      const original = NotFoundFailure('gone');

      expect(AppErrorHandler.toFailure(original), same(original));
    });

    group('Supabase', () {
      test('AuthException becomes AuthFailure keeping its message', () {
        final failure = AppErrorHandler.toFailure(
          const supabase.AuthException('Email not confirmed'),
        );

        expect(failure, isA<AuthFailure>());
        expect(failure.message, 'Email not confirmed');
      });

      test('a unique violation becomes ValidationFailure', () {
        final failure = AppErrorHandler.toFailure(
          const supabase.PostgrestException(
            message: 'duplicate key',
            code: '23505',
          ),
        );

        expect(failure, isA<ValidationFailure>());
      });

      test('an RLS rejection becomes AuthFailure', () {
        final failure = AppErrorHandler.toFailure(
          const supabase.PostgrestException(
            message: 'permission denied',
            code: '42501',
          ),
        );

        expect(failure, isA<AuthFailure>());
      });
    });

    group('platform errors', () {
      test('SocketException becomes NetworkFailure', () {
        expect(
          AppErrorHandler.toFailure(const SocketException('no route')),
          isA<NetworkFailure>(),
        );
      });

      test('TimeoutException becomes TimeoutFailure', () {
        expect(
          AppErrorHandler.toFailure(TimeoutException('slow')),
          isA<TimeoutFailure>(),
        );
      });

      test('anything else becomes UnknownFailure with a safe message', () {
        final failure = AppErrorHandler.toFailure(
          StateError('internal detail'),
        );

        expect(failure, isA<UnknownFailure>());
        expect(failure.message, isNot(contains('internal detail')));
        expect(
          failure.cause,
          isA<StateError>(),
          reason: 'the original is kept for logging',
        );
      });
    });
  });
}
