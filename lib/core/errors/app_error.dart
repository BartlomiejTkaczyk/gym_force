/// Base type for failures that cross an application boundary.
///
/// Describes the problem and keeps diagnostic data. It holds no UI text:
/// presentation maps errors to user messages.
abstract class AppError implements Exception {
  const AppError({this.cause, this.stackTrace});

  /// Original exception, for diagnostics only.
  final Object? cause;

  final StackTrace? stackTrace;
}

/// The connection to a service failed.
final class NetworkError extends AppError {
  const NetworkError({super.cause, super.stackTrace});
}

/// An operation did not finish in time.
final class TimeoutError extends AppError {
  const TimeoutError({super.cause, super.stackTrace});
}

/// The operation requires authorization that is missing or has expired.
final class UnauthorizedError extends AppError {
  const UnauthorizedError({super.cause, super.stackTrace});
}

/// Reading or writing stored data failed.
final class StorageError extends AppError {
  const StorageError({super.cause, super.stackTrace});
}

/// There is no space left to store the data.
final class StorageFullError extends AppError {
  const StorageFullError({super.cause, super.stackTrace});
}

/// The data broke a rule of the data store, e.g. it duplicates an existing
/// record or points to one that does not exist.
final class ConstraintViolationError extends AppError {
  const ConstraintViolationError({super.cause, super.stackTrace});
}

/// The data changed since it was read.
final class ConflictError extends AppError {
  const ConflictError({super.cause, super.stackTrace});
}

/// A failure that no mapper recognized.
final class UnexpectedError extends AppError {
  const UnexpectedError({super.cause, super.stackTrace});
}
