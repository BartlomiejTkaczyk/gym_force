/// The language the user chose for the app.
enum LanguageChoice {
  /// The phone's language, or English when the app does not have it.
  system(null),
  // The languages in the order they are listed to choose from: by their
  // own names, those in the Latin alphabet first.
  german('de'),
  english('en'),
  spanish('es'),
  french('fr'),
  polish('pl'),
  portuguese('pt'),
  hindi('hi');

  const LanguageChoice(this.languageCode);

  /// The ISO 639-1 code of the language; null for [system].
  final String? languageCode;

  /// The codes of the languages the app has.
  static final languageCodes = {
    for (final choice in values) ?choice.languageCode,
  };

  /// The code of the language the app is shown in: the chosen one, or for
  /// [system] the first of [phoneLanguageCodes], in the phone's order of
  /// preference, that the app has; English when it has none of them.
  String resolve(List<String> phoneLanguageCodes) =>
      languageCode ??
      phoneLanguageCodes.firstWhere(
        languageCodes.contains,
        orElse: () => english.languageCode!,
      );
}
