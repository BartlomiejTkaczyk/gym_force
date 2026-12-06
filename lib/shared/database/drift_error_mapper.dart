import 'package:drift/drift.dart' show CouldNotRollBackException;
// The library is marked experimental, but it is the only web-safe one that
// exports DriftRemoteException.
// ignore: experimental_member_use
import 'package:drift/remote.dart' show DriftRemoteException;
import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:sqlite3/common.dart' show SqlError, SqliteException;

/// Maps an exception caught around a database call to an [AppError].
///
/// Returns null when no error type describes the exception, so the caller can
/// try another mapper or fall back to [UnexpectedError].
AppError? mapDriftError(Object error, StackTrace stackTrace) {
  // A query that ran in a background isolate or a web worker reports its
  // error wrapped; the actual database error is inside.
  final cause = error is DriftRemoteException ? error.remoteCause : error;

  return switch (cause) {
    AppError() => cause,
    SqliteException(:final resultCode) => switch (resultCode) {
      SqlError.SQLITE_FULL => StorageFullError(
        cause: cause,
        stackTrace: stackTrace,
      ),
      SqlError.SQLITE_CONSTRAINT => ConstraintViolationError(
        cause: cause,
        stackTrace: stackTrace,
      ),
      // A bug in our SQL or in how we call the database, not a storage
      // failure.
      SqlError.SQLITE_ERROR ||
      SqlError.SQLITE_MISUSE ||
      SqlError.SQLITE_RANGE ||
      SqlError.SQLITE_MISMATCH => null,
      _ => StorageError(cause: cause, stackTrace: stackTrace),
    },
    CouldNotRollBackException() => StorageError(
      cause: cause,
      stackTrace: stackTrace,
    ),
    _ => null,
  };
}
