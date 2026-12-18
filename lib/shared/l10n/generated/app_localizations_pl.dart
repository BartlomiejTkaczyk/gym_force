// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get commonBack => 'Wróć';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonRemove => 'Usuń';

  @override
  String get commonChoose => 'Wybierz';

  @override
  String get commonRetry => 'Spróbuj ponownie';

  @override
  String get commonSettingsLoadFailed => 'Nie udało się wczytać ustawień.';

  @override
  String commonStepperLess(String label) {
    return '$label: mniej';
  }

  @override
  String commonStepperMore(String label) {
    return '$label: więcej';
  }

  @override
  String get commonWeekdayShortMonday => 'Pn';

  @override
  String get commonWeekdayShortTuesday => 'Wt';

  @override
  String get commonWeekdayShortWednesday => 'Śr';

  @override
  String get commonWeekdayShortThursday => 'Cz';

  @override
  String get commonWeekdayShortFriday => 'Pt';

  @override
  String get commonWeekdayShortSaturday => 'Sb';

  @override
  String get commonWeekdayShortSunday => 'Nd';

  @override
  String get sleepAreaName => 'Sen';

  @override
  String get foodAreaName => 'Jedzenie';

  @override
  String get trainingAreaName => 'Trening';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'Fioletowy';

  @override
  String get supplementColorFuchsia => 'Purpurowy';

  @override
  String get supplementColorRose => 'Czerwony';

  @override
  String get supplementColorOrange => 'Pomarańczowy';

  @override
  String get supplementColorAmber => 'Żółty';

  @override
  String get supplementColorGreen => 'Zielony';

  @override
  String get supplementColorTeal => 'Morski';

  @override
  String get supplementColorSky => 'Niebieski';

  @override
  String get supplementShapeCapsule => 'Kapsułka';

  @override
  String get supplementShapeSoftgel => 'Kapsułka miękka';

  @override
  String get supplementShapeTablet => 'Tabletka';

  @override
  String get supplementShapeCaplet => 'Tabletka podłużna';

  @override
  String get supplementShapeGummy => 'Żelek';

  @override
  String get supplementShapeScoop => 'Proszek';

  @override
  String get supplementShapeDrop => 'Krople';
}
