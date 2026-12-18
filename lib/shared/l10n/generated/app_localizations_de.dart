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
  String get commonSave => 'Speichern';

  @override
  String get commonUndo => 'Rückgängig';

  @override
  String get commonAdd => 'Hinzufügen';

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
  String get commonChangeSaveFailed =>
      'Die Änderung konnte nicht gespeichert werden.';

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
  String get sleepNightsLoadFailed =>
      'Die Nächte konnten nicht geladen werden.';

  @override
  String sleepNightTitle(String days) {
    return 'Nacht $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return 'Aufwachen am $date';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return 'Aufwachen am $date, aktuelle Nacht';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'Einschlafen';

  @override
  String get sleepNightEntryWokeLabel => 'Aufwachen';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'geplant $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'Ohne Aufwachzeit läuft die Nacht weiter. Du beendest sie mit der Taste „$button“.';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return 'Insgesamt $duration, $percent % des Ziels.';
  }

  @override
  String get sleepNightEntryWakeMissing => 'Gib die Aufwachzeit ein.';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'Das Aufwachen muss nach dem Einschlafen liegen.';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'Das ergibt über $duration Schlaf. Prüfe beide Zeiten.';
  }

  @override
  String get sleepNightEntryWakeAhead =>
      'Das Aufwachen kann nicht später als jetzt sein.';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'Einschlafen um $time gespeichert';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'Nacht $days gespeichert: $duration';
  }

  @override
  String get sleepNoTime => 'nicht festgelegt';

  @override
  String get sleepNoEntry => 'kein Eintrag';

  @override
  String get sleepTypeInHint => 'Von Hand eintragen.';

  @override
  String sleepNightTileGoal(String duration) {
    return 'Ziel: $duration Schlaf';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'Die Schlafzeit zählt ab $time.';
  }

  @override
  String get sleepNightTileSleepingCaption => 'So lange schläfst du schon.';

  @override
  String sleepNightTileGoalReached(String duration) {
    return 'Ziel von $duration erreicht.';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'Wenn du jetzt schlafen gehst, bist du um $time ausgeschlafen.';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'Diese Nacht hat noch keinen Eintrag. Tippe auf eine Uhrzeit, um sie einzutragen.';

  @override
  String get sleepNightTileBedButton => 'Ich gehe schlafen';

  @override
  String get sleepNightTileWakeButton => 'Ich stehe auf';

  @override
  String get sleepNightTileRatingQuestion => 'Wie hast du geschlafen?';

  @override
  String get sleepRatingBad => 'Schlecht';

  @override
  String get sleepRatingNormal => 'Normal';

  @override
  String get sleepRatingGood => 'Gut';

  @override
  String get sleepNightTileAsleepLabel => 'Einschlafen';

  @override
  String get sleepNightTileWokeLabel => 'Aufwachen';

  @override
  String get sleepNightTilePlannedLabel => 'geplant';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'Einschlafzeit: $time.';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'Aufwachzeit: $time.';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'Geplante Aufwachzeit: $time.';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'Schlaf zuerst ein.';

  @override
  String sleepNightTileCountdown(String time) {
    return 'du schläfst in $time';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'Du schläfst in $minutes min ein';
  }

  @override
  String get sleepNightTileSoonerButton =>
      'Ich schlafe früher ein: 10 Minuten weniger';

  @override
  String get sleepNightTileLaterButton =>
      'Ich schlafe später ein: 10 Minuten mehr';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Letzte $count Nächte',
      one: 'Letzte Nacht',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'Ø $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'Ziel $duration';
  }

  @override
  String get sleepRecentNightsChartLabel => 'Schlafzeiten der letzten Nächte';

  @override
  String get sleepRecentNightsHint =>
      'Tippe auf eine Säule, um eine Nacht einzutragen oder zu korrigieren.';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night: $value.';
  }

  @override
  String foodGoalOf(String amount) {
    return 'von $amount';
  }

  @override
  String get foodNutritionTileTitle => 'Kalorien und Makros';

  @override
  String get foodNutritionLoadFailed =>
      'Kalorien und Makronährstoffe konnten nicht geladen werden.';

  @override
  String get foodCalories => 'Kalorien';

  @override
  String get foodCaloriesEatenLabel => 'Gegessene Kalorien';

  @override
  String foodCaloriesEaten(String amount) {
    return 'Gegessene Kalorien: $amount';
  }

  @override
  String get foodMacroProtein => 'Eiweiß';

  @override
  String get foodMacroFat => 'Fett';

  @override
  String get foodMacroCarbs => 'Kohlenhydrate';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, gegessene Gramm';
  }

  @override
  String get foodNutritionMetButton => 'Ziele erreicht';

  @override
  String get foodNutritionGoalSet =>
      'Kalorien und Makros auf das Ziel gesetzt.';

  @override
  String get foodNutritionEditButton => 'Manuell bearbeiten';

  @override
  String get foodNutritionEditSubtitle => 'Heute bisher gegessen';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'Ziel $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, Ziel $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return 'Gib eine ganze Zahl bis $max ein';
  }

  @override
  String get foodSupplementsTileTitle => 'Supplemente';

  @override
  String get foodSupplementsEmpty =>
      'Du hast keine Supplemente. Du fügst sie im Profil hinzu.';

  @override
  String get foodSupplementsLoadFailed =>
      'Die Supplemente konnten nicht geladen werden.';

  @override
  String foodSupplementsTakenOf(int count) {
    return 'von $count genommen';
  }

  @override
  String foodSupplementsTaken(int done, int count) {
    return '$done von $count genommen';
  }

  @override
  String get foodSupplementTaken => 'genommen';

  @override
  String foodSupplementReminder(String time) {
    return 'Erinnerung um $time';
  }

  @override
  String get foodWaterTileTitle => 'Wasser';

  @override
  String get foodWaterLoadFailed => 'Das Wasser konnte nicht geladen werden.';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return '$drunk von $goal getrunken';
  }

  @override
  String get foodWaterGlassesLabel => 'Getrunkene Gläser';

  @override
  String foodWaterGlass(int number) {
    return 'Glas $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal Gläsern',
      one: '$goal Glas',
    );
    return '$drunk von $_temp0';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return 'je $amount';
  }

  @override
  String get foodWaterAddLabel => 'Wie viel Wasser hinzufügen';

  @override
  String get foodWaterLiters => 'Liter';

  @override
  String get foodWaterMilliliters => 'Milliliter';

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
