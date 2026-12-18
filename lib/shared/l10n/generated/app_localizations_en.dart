// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonBack => 'Back';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRemove => 'Delete';

  @override
  String get commonChoose => 'Choose';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonSettingsLoadFailed => 'The settings could not be loaded.';

  @override
  String commonStepperLess(String label) {
    return '$label: decrease';
  }

  @override
  String commonStepperMore(String label) {
    return '$label: increase';
  }

  @override
  String get commonWeekdayShortMonday => 'Mo';

  @override
  String get commonWeekdayShortTuesday => 'Tu';

  @override
  String get commonWeekdayShortWednesday => 'We';

  @override
  String get commonWeekdayShortThursday => 'Th';

  @override
  String get commonWeekdayShortFriday => 'Fr';

  @override
  String get commonWeekdayShortSaturday => 'Sa';

  @override
  String get commonWeekdayShortSunday => 'Su';

  @override
  String get sleepAreaName => 'Sleep';

  @override
  String get foodAreaName => 'Food';

  @override
  String get trainingAreaName => 'Training';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'Violet';

  @override
  String get supplementColorFuchsia => 'Purple';

  @override
  String get supplementColorRose => 'Red';

  @override
  String get supplementColorOrange => 'Orange';

  @override
  String get supplementColorAmber => 'Yellow';

  @override
  String get supplementColorGreen => 'Green';

  @override
  String get supplementColorTeal => 'Teal';

  @override
  String get supplementColorSky => 'Blue';

  @override
  String get supplementShapeCapsule => 'Capsule';

  @override
  String get supplementShapeSoftgel => 'Softgel';

  @override
  String get supplementShapeTablet => 'Tablet';

  @override
  String get supplementShapeCaplet => 'Caplet';

  @override
  String get supplementShapeGummy => 'Gummy';

  @override
  String get supplementShapeScoop => 'Powder';

  @override
  String get supplementShapeDrop => 'Drops';
}
