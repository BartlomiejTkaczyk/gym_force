import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:intl/date_symbol_data_local.dart';

WeekdayNames _names(String languageCode) =>
    WeekdayNames(lookupAppLocalizations(Locale(languageCode)));

void main() {
  setUpAll(() async {
    await initializeDateFormatting('pl');
    await initializeDateFormatting('en');
  });

  test('Polish', () {
    final names = _names('pl');

    expect(names.short(DateTime.monday), 'Pn');
    expect(names.abbreviated(DateTime.wednesday), 'śr.');
    expect(names.full(DateTime.sunday), 'niedziela');
  });

  test('English', () {
    final names = _names('en');

    expect(names.short(DateTime.monday), 'Mo');
    expect(names.abbreviated(DateTime.wednesday), 'Wed');
    expect(names.full(DateTime.sunday), 'Sunday');
  });

  test('every day of the week has its two letters', () {
    final names = _names('pl');

    expect(
      [
        for (var day = DateTime.monday; day <= DateTime.sunday; day++)
          names.short(day),
      ],
      ['Pn', 'Wt', 'Śr', 'Cz', 'Pt', 'Sb', 'Nd'],
    );
    expect(() => names.short(0), throwsRangeError);
  });

  test('in every language the short names tell the days apart', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final names = WeekdayNames(lookupAppLocalizations(locale));

      expect(
        {
          for (var day = DateTime.monday; day <= DateTime.sunday; day++)
            names.short(day),
        },
        hasLength(DateTime.daysPerWeek),
        reason: locale.languageCode,
      );
    }
  });
}
