import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

void main() {
  test('every language counts the goals of a day, one and many', () {
    const goals = {
      'de': ['Mo 3: 1 von 1 Ziel', 'Mo 3: 4 von 5 Zielen'],
      'en': ['Mo 3: 1 of 1 goal', 'Mo 3: 4 of 5 goals'],
      'es': ['Mo 3: 1 de 1 objetivo', 'Mo 3: 4 de 5 objetivos'],
      'fr': ['Mo 3\u00a0: 1 sur 1 objectif', 'Mo 3\u00a0: 4 sur 5 objectifs'],
      'hi': ['Mo 3: 1 लक्ष्य में से 1', 'Mo 3: 5 लक्ष्यों में से 4'],
      'pl': ['Mo 3: 1 z 1 celu', 'Mo 3: 4 z 5 celów'],
      'pt': ['Mo 3: 1 de 1 meta', 'Mo 3: 4 de 5 metas'],
    };

    expect(goals.keys, {
      for (final locale in AppLocalizations.supportedLocales)
        locale.languageCode,
    });
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);

      expect([
        l10n.homeWeekDayGoals('Mo 3', 1, 1),
        l10n.homeWeekDayGoals('Mo 3', 4, 5),
      ], goals[locale.languageCode]);
    }
  });

  test('Polish counts the glasses of water in the genitive', () {
    final l10n = lookupAppLocalizations(const Locale('pl'));

    expect(l10n.foodWaterGlassesOf('0,5', 1), '0,5 z 1 szklanki');
    expect(l10n.foodWaterGlassesOf('2', 3), '2 z 3 szklanek');
    expect(l10n.foodWaterGlassesOf('4,5', 8), '4,5 z 8 szklanek');
  });

  test('Polish counts the last nights', () {
    final l10n = lookupAppLocalizations(const Locale('pl'));

    expect(l10n.sleepRecentNightsTitle(1), 'Ostatnia noc');
    expect(l10n.sleepRecentNightsTitle(3), 'Ostatnie 3 noce');
    expect(l10n.sleepRecentNightsTitle(7), 'Ostatnie 7 nocy');
  });
}
