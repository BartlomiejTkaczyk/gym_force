import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/shared/account/domain/errors/sign_in_errors.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// What to tell the user when asking for a sign-in code or signing in
/// failed with [error].
String signInMessage(AppError error, AppLocalizations l10n) => switch (error) {
  InvalidSignInCodeError() => l10n.settingSignInCodeInvalid,
  InvalidEmailError() => l10n.settingSignInEmailInvalid,
  TooManySignInAttemptsError() => l10n.settingSignInTooManyAttempts,
  NetworkError() || TimeoutError() => l10n.settingSignInOffline,
  _ => l10n.settingSignInFailed,
};
