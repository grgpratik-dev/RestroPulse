import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import 'package:restropulse/src/core/error/failure.dart';

/// Turns a Supabase SDK exception into a specific [Failure].
///
/// Called only by `AppErrorHandler`; everything above the repository sees the
/// [Failure], never the SDK type.
///
/// Ordering matters: exception *subtypes* are checked before error codes,
/// because they carry structured detail the code alone does not — a weak
/// password comes with the list of reasons it was rejected.
Failure mapSupabaseFailure(Object error, StackTrace? stackTrace) {
  if (error is sb.AuthException) return _fromAuth(error, stackTrace);
  if (error is sb.PostgrestException) return _fromPostgrest(error, stackTrace);
  if (error is sb.StorageException) return _fromStorage(error, stackTrace);

  return UnknownFailure(
    'Something went wrong. Please try again.',
    cause: error,
    stackTrace: stackTrace,
  );
}

// --- Auth ---

Failure _fromAuth(sb.AuthException error, StackTrace? stackTrace) {
  // Subtypes first — they carry more than the code does.
  if (error is sb.AuthRetryableFetchException) {
    return NetworkFailure(
      'Could not reach the server. Check your connection and try again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    );
  }

  if (error is sb.AuthWeakPasswordException) {
    return ValidationFailure(
      'That password is not strong enough.',
      fieldErrors: {'password': _weakPasswordReason(error.reasons)},
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    );
  }

  if (error is sb.AuthSessionMissingException) {
    return AuthFailure(
      'Your session has ended. Please sign in again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    );
  }

  return _fromAuthCode(error, stackTrace);
}

Failure _fromAuthCode(sb.AuthException error, StackTrace? stackTrace) {
  final raw = error.code;

  AuthFailure auth(String message) =>
      AuthFailure(message, cause: error, stackTrace: stackTrace, code: raw);

  ValidationFailure invalid(
    String message, [
    Map<String, String> fields = const {},
  ]) => ValidationFailure(
    message,
    fieldErrors: fields,
    cause: error,
    stackTrace: stackTrace,
    code: raw,
  );

  // Codes the SDK's enum does not cover. `invalid_credentials` is the most
  // common auth error there is, and `ErrorCode.fromCode` returns null for it.
  switch (raw) {
    case 'invalid_credentials':
    case 'invalid_grant':
      return auth('The email or password is incorrect.');
  }

  final known = raw == null ? null : sb.ErrorCode.fromCode(raw);
  if (known == null) return _fromAuthStatus(error, stackTrace);

  return switch (known) {
    // Sign-in
    sb.ErrorCode.emailNotConfirmed => auth(
      'Please confirm your email address first — check your inbox for the link.',
    ),
    sb.ErrorCode.phoneNotConfirmed => auth(
      'Please confirm your phone number first.',
    ),
    sb.ErrorCode.userNotFound => auth('No account matches those details.'),
    sb.ErrorCode.userBanned => auth('This account has been suspended.'),

    // Session
    sb.ErrorCode.sessionExpired ||
    sb.ErrorCode.sessionNotFound ||
    sb.ErrorCode.sessionMissing ||
    sb.ErrorCode.badJwt => auth(
      'Your session has ended. Please sign in again.',
    ),
    sb.ErrorCode.reauthenticationNeeded => auth(
      'Please confirm your password to continue.',
    ),
    sb.ErrorCode.reauthenticationNotValid => auth(
      'That confirmation was not valid. Please try again.',
    ),

    // Permission
    sb.ErrorCode.noAuthorization ||
    sb.ErrorCode.notAdmin => auth('You do not have permission to do that.'),

    // Sign-up / form problems — these want to land on a field.
    sb.ErrorCode.emailExists ||
    sb.ErrorCode.userAlreadyExists ||
    sb.ErrorCode.identityAlreadyExists => invalid(
      'An account with this email already exists.',
      {'email': 'An account with this email already exists.'},
    ),
    sb.ErrorCode.phoneExists => invalid(
      'An account with this phone number already exists.',
      {'phone': 'An account with this phone number already exists.'},
    ),
    sb.ErrorCode.weakPassword => invalid(
      'That password is not strong enough.',
      {'password': 'Choose a longer, less predictable password.'},
    ),
    sb.ErrorCode.samePassword => invalid(
      'That is already your current password.',
      {'password': 'Choose a password you have not used before.'},
    ),
    sb.ErrorCode.validationFailed || sb.ErrorCode.badJson => invalid(
      'Some of the details you entered are not valid.',
    ),
    sb.ErrorCode.captchaFailed => invalid(
      'The captcha check failed. Please try again.',
    ),

    // One-time codes
    sb.ErrorCode.otpExpired => invalid(
      'That code has expired. Request a new one.',
      {'token': 'This code has expired.'},
    ),
    sb.ErrorCode.otpDisabled => ServerFailure(
      'One-time codes are not enabled for this project.',
      cause: error,
      stackTrace: stackTrace,
      code: raw,
    ),

    // Throttling
    sb.ErrorCode.overRequestRateLimit ||
    sb.ErrorCode.overEmailSendRateLimit ||
    sb.ErrorCode.overSmsSendRateLimit => RateLimitFailure(
      'Too many attempts. Please wait a moment and try again.',
      cause: error,
      stackTrace: stackTrace,
      code: raw,
    ),

    // Project configuration — a developer problem, not a user one.
    sb.ErrorCode.signupDisabled ||
    sb.ErrorCode.emailProviderDisabled ||
    sb.ErrorCode.phoneProviderDisabled ||
    sb.ErrorCode.providerDisabled ||
    sb.ErrorCode.anonymousProviderDisabled ||
    sb.ErrorCode.oauthProviderNotSupported ||
    sb.ErrorCode.samlProviderDisabled => ServerFailure(
      'That sign-in method is not available.',
      cause: error,
      stackTrace: stackTrace,
      code: raw,
    ),

    // Timeouts
    sb.ErrorCode.requestTimeout ||
    sb.ErrorCode.hookTimeout ||
    sb.ErrorCode.hookTimeoutAfterRetry => TimeoutFailure(
      'That took too long. Please try again.',
      cause: error,
      stackTrace: stackTrace,
      code: raw,
    ),

    // Missing records
    sb.ErrorCode.flowStateNotFound ||
    sb.ErrorCode.flowStateExpired ||
    sb.ErrorCode.inviteNotFound ||
    sb.ErrorCode.identityNotFound ||
    sb.ErrorCode.ssoProviderNotFound => NotFoundFailure(
      'That link is no longer valid. Please start again.',
      cause: error,
      stackTrace: stackTrace,
      code: raw,
    ),

    // Anything else: Supabase's own message is written for end users.
    _ => auth(error.message),
  };
}

/// Falls back to the HTTP status when there is no usable error code.
Failure _fromAuthStatus(sb.AuthException error, StackTrace? stackTrace) {
  final status = int.tryParse(error.statusCode ?? '');

  return switch (status) {
    400 || 422 => ValidationFailure(
      error.message,
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    401 || 403 => AuthFailure(
      error.message,
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    404 => NotFoundFailure(
      error.message,
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    429 => RateLimitFailure(
      'Too many attempts. Please wait and try again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    _ when status != null && status >= 500 => ServerFailure(
      'The server had a problem. Please try again shortly.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    _ => AuthFailure(
      error.message,
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
  };
}

String _weakPasswordReason(List<String> reasons) {
  if (reasons.isEmpty) return 'Choose a longer, less predictable password.';

  // Supabase returns machine-ish tokens: length, characters, pwned.
  final readable = reasons.map(
    (reason) => switch (reason) {
      'length' => 'make it longer',
      'characters' => 'mix in letters, numbers and symbols',
      'pwned' => 'this password has appeared in a data breach',
      _ => reason,
    },
  );

  return 'Password needs work: ${readable.join('; ')}.';
}

// --- Database ---

/// Messages the backend's own functions raise (`raise exception '...'`,
/// SQLSTATE P0001) that a user can act on, reworded for the screen.
///
/// Matched on the exact text because these functions raise with the default
/// code. Anything raised that is not listed here is a developer problem
/// (a missing period boundary, say) and gets the generic message.
const _raisedMessages = <String, String>{
  'Invalid or inactive restaurant join code':
      'This code is no longer active. Ask the owner for a new code.',
  'Restaurant does not have a join code':
      'This restaurant has no active join code yet.',
  'User already belongs to a restaurant':
      'You already have restaurant access. Refresh your access to continue.',
  'Requester already belongs to a restaurant':
      'This person has already joined a restaurant. Decline this request.',
  'Join request has already been processed':
      'This request has changed. Refresh the list to see its current status.',
  'Join request not found':
      'This request has changed. Refresh the list to see its current status.',
  'Viewer not found in this restaurant':
      'This person no longer has access. Refresh the list.',
  'User does not belong to a restaurant':
      'You do not have access to a restaurant yet.',
  'Restaurant name is required': 'Enter your restaurant name.',
  'Invalid country code': 'Choose a supported country.',
  'Invalid currency code': 'Choose a supported currency.',
  'Invalid timezone':
      'Your device timezone is not supported. Check your device settings.',
  'Unable to generate unique restaurant join code':
      'Could not create a join code. Please try again.',
  'Only the owner can record expenses': 'Only the owner can record expenses.',
  'Expense category not found':
      'That category is no longer available. Choose another one.',
  'Expense not found': 'This expense was removed. Refresh the list.',
  'Order not found': 'This order was removed. Refresh the list.',
  'Only a restaurant owner can edit orders':
      'Only the owner can change orders.',
  'Only a restaurant owner can delete orders':
      'Only the owner can delete orders.',
  'Discount cannot exceed order subtotal':
      'The discount is more than the order. Lower it and try again.',
  'One or more menu items are invalid or unavailable':
      'A dish on this order is no longer on the menu. Remove it and try again.',
  'Expense date cannot be in the future': 'Choose today or an earlier date.',
  'Expense description is required': 'Describe what the expense was for.',
  'Expense amount must be greater than zero': 'Enter an amount above 0.',
  'Only the restaurant owner can remove receipts':
      'Only the owner can remove receipts.',
};

Failure _fromRaised(sb.PostgrestException error, StackTrace? stackTrace) {
  final message = _raisedMessages[error.message];
  if (message == null) {
    return ServerFailure(
      'Something went wrong. Please try again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    );
  }
  return ValidationFailure(
    message,
    cause: error,
    stackTrace: stackTrace,
    code: error.code,
  );
}

Failure _fromPostgrest(sb.PostgrestException error, StackTrace? stackTrace) {
  return switch (error.code) {
    // 23xxx — integrity constraint violations, i.e. bad input.
    '23505' => ValidationFailure(
      'That value is already taken.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    '23503' => ValidationFailure(
      'That refers to something that no longer exists.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    '23502' => ValidationFailure(
      'A required field was left empty.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    '23514' => ValidationFailure(
      'Some of the details you entered are not valid.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    '22P02' => ValidationFailure(
      'One of the values had the wrong format.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),

    // Row Level Security rejected it.
    '42501' => AuthFailure(
      'You do not have permission to do that.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    'PGRST301' => AuthFailure(
      'Your session has ended. Please sign in again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),

    // PostgREST: a single-row request matched nothing.
    'PGRST116' => NotFoundFailure(
      'We could not find what you were looking for.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    '57014' => TimeoutFailure(
      'The query took too long. Please try again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),

    // A backend function raised a business-rule error.
    'P0001' => _fromRaised(error, stackTrace),

    // The function or column the app called is not deployed: a release or
    // migration is out of step. Not the user's fault, and the raw message
    // names schema objects, so it is not shown.
    'PGRST202' || '42703' || '42883' => ServerFailure(
      'This feature is temporarily unavailable. Please contact support.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
    _ => ServerFailure(
      'Something went wrong. Please try again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.code,
    ),
  };
}

// --- Storage ---

Failure _fromStorage(sb.StorageException error, StackTrace? stackTrace) {
  return switch (int.tryParse(error.statusCode ?? '')) {
    400 || 422 => ValidationFailure(
      error.message,
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    401 || 403 => AuthFailure(
      'You do not have permission to do that.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    404 => NotFoundFailure(
      'That file could not be found.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    409 => ValidationFailure(
      'A file with that name already exists.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    413 => ValidationFailure(
      'That file is too large.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    429 => RateLimitFailure(
      'Too many uploads. Please wait and try again.',
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
    _ => ServerFailure(
      error.message,
      cause: error,
      stackTrace: stackTrace,
      code: error.statusCode,
    ),
  };
}
