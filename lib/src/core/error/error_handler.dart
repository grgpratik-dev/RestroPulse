import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/error/google_sign_in_failure_mapper.dart';
import 'package:restropulse/src/core/error/supabase_failure_mapper.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

/// Converts anything thrown anywhere in the app into a typed [Failure].
///
/// This is the single place that knows about SDK exception types. Above it
/// nothing imports Supabase to interpret an error.
///
/// The app talks only to Supabase today. When a custom backend is added, the
/// HTTP-status mapping belongs here as another branch — not at call sites.
abstract final class AppErrorHandler {
  const AppErrorHandler._();

  static Failure toFailure(Object error, [StackTrace? stackTrace]) {
    // Already mapped — don't re-wrap and lose the specific type.
    if (error is Failure) return error;

    if (error is supabase.AuthException ||
        error is supabase.PostgrestException ||
        error is supabase.StorageException) {
      return mapSupabaseFailure(error, stackTrace);
    }

    if (error is GoogleSignInException) {
      return mapGoogleSignInFailure(error, stackTrace);
    }

    // A native plugin is missing (hot reload after adding one) or failed.
    if (error is MissingPluginException || error is PlatformException) {
      return UnknownFailure(
        'This device could not complete that. Restart the app and try again.',
        cause: error,
        stackTrace: stackTrace,
      );
    }

    if (error is SocketException) {
      return NetworkFailure(
        'No internet connection. Check your network and try again.',
        cause: error,
        stackTrace: stackTrace,
      );
    }
    if (error is TimeoutException) {
      return TimeoutFailure(
        'That took too long. Please try again.',
        cause: error,
        stackTrace: stackTrace,
      );
    }
    if (error is FormatException) {
      return ServerFailure(
        'The server sent something unexpected.',
        cause: error,
        stackTrace: stackTrace,
      );
    }

    return UnknownFailure(
      'Something went wrong. Please try again.',
      cause: error,
      stackTrace: stackTrace,
    );
  }

  /// Legacy string form, kept for callers that only want text.
  static String format(Object error) => toFailure(error).message;
}
