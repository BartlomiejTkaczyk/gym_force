import 'package:gym_force/core/errors/app_error.dart';

/// The sign-in code is wrong or too old.
final class InvalidSignInCodeError extends AppError {
  const InvalidSignInCodeError({super.cause, super.stackTrace});
}

/// The server does not take the e-mail address, e.g. it is misspelt.
final class InvalidEmailError extends AppError {
  const InvalidEmailError({super.cause, super.stackTrace});
}

/// Too many codes were asked for or tried in a short time.
final class TooManySignInAttemptsError extends AppError {
  const TooManySignInAttemptsError({super.cause, super.stackTrace});
}
