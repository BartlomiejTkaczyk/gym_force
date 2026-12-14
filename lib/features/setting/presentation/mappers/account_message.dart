import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/shared/account/domain/errors/sign_in_errors.dart';

/// What to tell the user when asking for a sign-in code or signing in
/// failed with [error].
String signInMessage(AppError error) => switch (error) {
  InvalidSignInCodeError() => 'Kod jest błędny albo już wygasł.',
  InvalidEmailError() => 'Ten adres e-mail nie wygląda na poprawny.',
  TooManySignInAttemptsError() =>
    'Za dużo prób. Spróbuj ponownie za kilka minut.',
  NetworkError() || TimeoutError() => 'Brak połączenia z internetem.',
  _ => 'Nie udało się. Spróbuj ponownie.',
};
