import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

void main() {
  group('resolve', () {
    test('a chosen language wins over the phone', () {
      expect(LanguageChoice.english.resolve(['pl']), 'en');
      expect(LanguageChoice.polish.resolve(['en']), 'pl');
    });

    test("the phone's first language the app has", () {
      expect(LanguageChoice.system.resolve(['de', 'pl', 'en']), 'pl');
      expect(LanguageChoice.system.resolve(['en', 'pl']), 'en');
    });

    test('English when the app has none of the phone languages', () {
      expect(LanguageChoice.system.resolve(['de', 'fr']), 'en');
      expect(LanguageChoice.system.resolve([]), 'en');
    });
  });

  test('every language to choose has its ARB file, and the other way', () {
    expect(LanguageChoice.languageCodes, {
      for (final locale in AppLocalizations.supportedLocales)
        locale.languageCode,
    });
  });
}
