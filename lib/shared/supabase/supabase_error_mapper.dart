import 'dart:async';

import 'package:gym_force/core/errors/app_error.dart';
import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

/// Maps an exception caught around a call to Supabase to an [AppError].
///
/// Returns null when no error type describes the exception, so the caller can
/// fall back to [UnexpectedError].
AppError? mapSupabaseError(Object error, StackTrace stackTrace) =>
    switch (error) {
      AppError() => error,
      // The request did not get through, or the service is down.
      AuthRetryableFetchException() ||
      ClientException() => NetworkError(cause: error, stackTrace: stackTrace),
      TimeoutException() => TimeoutError(cause: error, stackTrace: stackTrace),
      AuthSessionMissingException() ||
      AuthException(
        statusCode: '401' || '403',
      ) => UnauthorizedError(cause: error, stackTrace: stackTrace),
      PostgrestException(:final code) when _unauthorizedCodes.contains(code) =>
        UnauthorizedError(cause: error, stackTrace: stackTrace),
      _ => null,
    };

/// What the database API answers to a request without a valid session: its
/// own codes for a bad or missing token, the HTTP statuses, and PostgreSQL's
/// "insufficient privilege".
const _unauthorizedCodes = {
  'PGRST301',
  'PGRST302',
  'PGRST303',
  '401',
  '403',
  '42501',
};

/// What to log of [error]: its type and, when it has one, the service's
/// code. The message stays out, as it may quote stored data.
String describeSupabaseError(Object error) => switch (error) {
  PostgrestException(:final code?) => '${error.runtimeType}($code)',
  AuthException(:final code?) => '${error.runtimeType}($code)',
  AuthException(:final statusCode?) => '${error.runtimeType}($statusCode)',
  _ => '${error.runtimeType}',
};
