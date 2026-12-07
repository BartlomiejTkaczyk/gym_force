import 'dart:async';

import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/shared/database/drift_error_mapper.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';

/// Runs a database [operation] and returns its value as [Ok], or the error
/// mapped to an [AppError] as [Err].
Future<Result<T>> runDrift<T>(Future<T> Function() operation) async {
  try {
    return Ok(await operation());
  } on Object catch (error, stackTrace) {
    return Err(_toAppError(error, stackTrace));
  }
}

/// Turns database errors in a watched query into [AppError]s.
extension DriftStreamErrors<T> on Stream<T> {
  /// Maps each error to an [AppError] and logs it once, here, where it is
  /// caught.
  Stream<T> mapDriftErrors() => transform(
    StreamTransformer.fromHandlers(
      handleError: (error, stackTrace, sink) =>
          sink.addError(_toAppError(error, stackTrace), stackTrace),
    ),
  );
}

/// Maps a caught exception to an [AppError] and logs it. An [AppError] passes
/// through unchanged and is not logged again.
AppError _toAppError(Object error, StackTrace stackTrace) {
  if (error is AppError) return error;
  final appError =
      mapDriftError(error, stackTrace) ??
      UnexpectedError(cause: error, stackTrace: stackTrace);
  // The type only: the message may contain stored data.
  appLog.error(
    'Database call failed: ${error.runtimeType} → ${appError.runtimeType}',
    null,
    stackTrace,
  );
  return appError;
}
