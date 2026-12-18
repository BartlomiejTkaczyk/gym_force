// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonRemove => 'Löschen';

  @override
  String get commonChoose => 'Auswählen';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonSettingsLoadFailed =>
      'Die Einstellungen konnten nicht geladen werden.';

  @override
  String commonStepperLess(String label) {
    return '$label: weniger';
  }

  @override
  String commonStepperMore(String label) {
    return '$label: mehr';
  }

  @override
  String get commonWeekdayShortMonday => 'Mo';

  @override
  String get commonWeekdayShortTuesday => 'Di';

  @override
  String get commonWeekdayShortWednesday => 'Mi';

  @override
  String get commonWeekdayShortThursday => 'Do';

  @override
  String get commonWeekdayShortFriday => 'Fr';

  @override
  String get commonWeekdayShortSaturday => 'Sa';

  @override
  String get commonWeekdayShortSunday => 'So';

  @override
  String get sleepAreaName => 'Schlaf';

  @override
  String get foodAreaName => 'Ernährung';

  @override
  String get trainingAreaName => 'Training';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'Violett';

  @override
  String get supplementColorFuchsia => 'Fuchsia';

  @override
  String get supplementColorRose => 'Rot';

  @override
  String get supplementColorOrange => 'Orange';

  @override
  String get supplementColorAmber => 'Gelb';

  @override
  String get supplementColorGreen => 'Grün';

  @override
  String get supplementColorTeal => 'Türkis';

  @override
  String get supplementColorSky => 'Blau';

  @override
  String get supplementShapeCapsule => 'Kapsel';

  @override
  String get supplementShapeSoftgel => 'Weichkapsel';

  @override
  String get supplementShapeTablet => 'Tablette';

  @override
  String get supplementShapeCaplet => 'Längliche Tablette';

  @override
  String get supplementShapeGummy => 'Fruchtgummi';

  @override
  String get supplementShapeScoop => 'Pulver';

  @override
  String get supplementShapeDrop => 'Tropfen';

  @override
  String get homeGreeting => 'Hallo';

  @override
  String get homeProfileButton => 'Dein Profil';

  @override
  String get homeAreasLabel => 'Bereiche des Tages';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed Zielen',
      one: '$needed Ziel',
    );
    return '$day: $met von $_temp0';
  }

  @override
  String get homeDayEnded => 'Dieser Tag ist vorbei, sein Ergebnis steht fest.';

  @override
  String get homeBackToToday => 'Zurück zu heute';

  @override
  String get homePebbleNothingNeeded => 'Nichts nötig';

  @override
  String get homePebbleNothingToDo => 'Nichts zu tun';

  @override
  String get homePebbleNeedsAction => 'Aktion erforderlich';

  @override
  String get homePebbleInProgress => 'Läuft';

  @override
  String get homePebbleJustDone => 'Gerade erledigt';

  @override
  String get homePebbleDone => 'Erledigt';

  @override
  String get homePebblePostponed => 'Verschoben';

  @override
  String get homePebbleMissed => 'Nicht erledigt';

  @override
  String get settingLanguageTitle => 'Sprache';

  @override
  String get settingLanguageSystem => 'Systemsprache';

  @override
  String get settingLanguageGerman => 'Deutsch';

  @override
  String get settingLanguageEnglish => 'English';

  @override
  String get settingLanguageSpanish => 'Español';

  @override
  String get settingLanguageFrench => 'Français';

  @override
  String get settingLanguagePolish => 'Polski';

  @override
  String get settingLanguagePortuguese => 'Português';

  @override
  String get settingLanguageHindi => 'हिन्दी';

  @override
  String get settingLanguageNote =>
      'Wenn die App die Sprache des Telefons nicht anbietet, wird sie auf Englisch angezeigt.';

  @override
  String get trainingRestChannelName => 'Pausenende';

  @override
  String get trainingRestChannelDescription =>
      'Wenn eine Pause zwischen Sätzen endet, während die App im Hintergrund ist.';

  @override
  String get trainingRestNotificationTitle => 'Pause vorbei';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'Zeit für Satz $set: $exercise.';
  }
}
