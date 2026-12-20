import 'package:flutter/widgets.dart';
import 'package:gym_force/shared/l10n/di/chosen_language_provider.dart';
import 'package:gym_force/shared/l10n/di/phone_locales_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale_provider.g.dart';

/// The locale the app is shown in: the language the user chose, or the
/// phone's when they left it to the phone. See `LanguageChoice.resolve`.
@Riverpod(keepAlive: true)
Locale appLocale(Ref ref) {
  final phoneLanguageCodes = [
    for (final locale in ref.watch(phoneLocalesProvider)) locale.languageCode,
  ];
  return Locale(ref.watch(chosenLanguageProvider).resolve(phoneLanguageCodes));
}
