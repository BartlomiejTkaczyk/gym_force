import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:gym_force/shared/supabase/supabase_error_mapper.dart';

/// Runs a call to Supabase and returns its value as [Ok], or the error
/// mapped to an [AppError] as [Err].
///
/// [recognize] is asked first: it gives the error of the caller's own domain
/// for an exception it knows, e.g. a wrong sign-in code, or null.
Future<Result<T>> runSupabase<T>(
  Future<T> Function() operation, {
  AppError? Function(Object error, StackTrace stackTrace)? recognize,
}) async {
  try {
    return Ok(await operation());
  } on Object catch (error, stackTrace) {
    if (error is AppError) return Err(error);
    final appError =
        recognize?.call(error, stackTrace) ??
        mapSupabaseError(error, stackTrace) ??
        UnexpectedError(cause: error, stackTrace: stackTrace);
    // Logged once, here, where it is caught.
    appLog.error(
      'Supabase call failed: ${describeSupabaseError(error)} → '
      '${appError.runtimeType}',
      null,
      stackTrace,
    );
    return Err(appError);
  }
}
