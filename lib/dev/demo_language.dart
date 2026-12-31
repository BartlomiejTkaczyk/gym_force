import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';

/// The language a link to the demo asks for with `lang`, as in
/// `…/gym_force/?lang=en`: one of the app's languages, or null when the
/// link names none of them. A region after the language is left out, so
/// `pt-BR` asks for Portuguese.
LanguageChoice? demoLanguageOf(Uri address) {
  final code = address.queryParameters['lang']
      ?.toLowerCase()
      .split(RegExp('[-_]'))
      .first;
  if (code == null) return null;
  for (final choice in LanguageChoice.values) {
    if (choice.languageCode == code) return choice;
  }
  return null;
}
