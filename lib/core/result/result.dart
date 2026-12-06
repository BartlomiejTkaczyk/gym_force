import 'package:health_force_mockup/core/errors/app_error.dart';

/// Outcome of an operation that can fail in an expected way.
sealed class Result<T> {
  const Result();
}

/// Success with its value.
final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;
}

/// Failure with its [AppError].
final class Err<T> extends Result<T> {
  const Err(this.error);

  final AppError error;
}
