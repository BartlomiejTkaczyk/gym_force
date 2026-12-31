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
  String get settingProfileTitle => 'Profil';

  @override
  String get settingProfileSubtitle => 'Deine Ziele und Trainingspläne';

  @override
  String get settingProfileStartDate => 'Ich arbeite an meinen Zielen seit';

  @override
  String settingProfileStartNote(String status) {
    return 'Tage vor diesem Datum zählen nicht. Ihre Statusanzeigen zeigen „$status“.';
  }

  @override
  String get settingProfileGoalsTitle => 'Ziele und Einstellungen';

  @override
  String get settingProfileGoalsNote =>
      'Änderungen erscheinen sofort auf der Startseite und im Training.';

  @override
  String get settingTrainingPlansTitle => 'Trainingspläne';

  @override
  String get settingTrainingPlansNote =>
      'Übungen, Sätze, Wiederholungen, Anleitungen und Videos.';

  @override
  String commonTrainingPlanName(String letter) {
    return 'Training $letter';
  }

  @override
  String get settingImportPlans => 'Aus Datei importieren';

  @override
  String get settingImportPlansNote => 'ZIP-Archiv mit den Plänen A und B';

  @override
  String get settingImportOpenFailed =>
      'Die Datei konnte nicht geöffnet werden.';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pläne ersetzen?',
      one: 'Plan ersetzen?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first und $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return 'Aus der Datei: $names mit $exercises und $photos. Die bisherigen Übungen dieser Pläne werden mit ihren Fotos und gespeicherten Sätzen entfernt.';
  }

  @override
  String settingImportPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos',
      one: '$count Foto',
    );
    return '$_temp0';
  }

  @override
  String get settingImportReplace => 'Ersetzen';

  @override
  String settingImportSucceeded(String names) {
    return 'Importiert: $names.';
  }

  @override
  String get settingImportFailed =>
      'Die Pläne konnten nicht importiert werden.';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, Übung $exercise';
  }

  @override
  String get settingImportFileLocation => 'Datei plans.json';

  @override
  String get settingImportNotArchive => 'Diese Datei ist kein ZIP-Archiv.';

  @override
  String get settingImportNoPlans =>
      'Das Archiv enthält keine Datei plans.json.';

  @override
  String get settingImportUnknownFormat =>
      'Die Datei plans.json enthält keine Trainingspläne in einem Format, das diese App-Version unterstützt.';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location: „$field“ fehlt oder ist ungültig.';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location: Das Foto „$file“ fehlt im Archiv.';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location: „$file“ ist kein JPEG-, PNG- oder WebP-Bild oder ist größer als 5 MB.';
  }

  @override
  String get settingSleepGoal => 'Schlafziel';

  @override
  String get settingSleepLatency => 'Einschlafzeit';

  @override
  String commonDurationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String commonDurationHours(int hours) {
    return '$hours Std.';
  }

  @override
  String commonDurationHoursAndMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String settingSleepSummary(String goal, String latency) {
    return '$goal Schlaf · $latency zum Einschlafen';
  }

  @override
  String get settingFoodDailyGoals => 'Tagesziele';

  @override
  String get settingFoodGlassesPerDay => 'Gläser pro Tag';

  @override
  String get settingFoodGlassSize => 'Glasgröße';

  @override
  String get settingFoodDailyWater => 'Tägliche Trinkmenge';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    String _temp0 = intl.Intl.pluralLogic(
      glasses,
      locale: localeName,
      other: '$glasses Gläser Wasser',
      one: '$glasses Glas Wasser',
    );
    return '$calories kcal · $protein g Eiweiß · $_temp0';
  }

  @override
  String get settingSupplementLookNote =>
      'Tippe auf das Bild, um Form und Farbe zu wählen.';

  @override
  String get settingSupplementAdd => 'Supplement hinzufügen';

  @override
  String get settingSupplementNew => 'Neues Supplement';

  @override
  String get settingSupplementName => 'Name des Supplements';

  @override
  String get settingName => 'Name';

  @override
  String get settingSupplementDose => 'Dosis';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'Dosis: $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'Entfernen: $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'Aussehen: $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'Aussehen: $name, $shape, $color';
  }

  @override
  String get settingSupplementShape => 'Form';

  @override
  String get settingSupplementColor => 'Farbe';

  @override
  String get commonDone => 'Fertig';

  @override
  String get settingSupplementReminder => 'Erinnerung';

  @override
  String get settingSupplementReminderAdd => 'Erinnerung hinzufügen';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'Erinnerung hinzufügen: $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'Erinnerung: $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'Erinnerung entfernen: $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'Diese Woche, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'Die nächste Woche beginnt mit denselben Einstellungen.';

  @override
  String get settingTrainingCount => 'Anzahl der Trainings';

  @override
  String get settingTrainingCountHint =>
      'Mindestens so viele wie Trainings an Tagen';

  @override
  String get settingTrainingCountLabel => 'Anzahl der Trainings pro Woche';

  @override
  String get settingTrainingTimes => 'Startzeiten';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'Startzeit, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Trainings',
      one: '$count Training',
    );
    return '$_temp0';
  }

  @override
  String get settingTrainingNoDays => 'keine Trainingstage geplant';

  @override
  String get settingPlanFocus => 'Muskelgruppen';

  @override
  String get settingPlanFocusHint => 'z. B. Beine, Rücken';

  @override
  String get commonExercises => 'Übungen';

  @override
  String get settingPlanExerciseOrder =>
      'Die Übungen erscheinen in dieser Reihenfolge auf dem Trainingsbildschirm.';

  @override
  String get settingPlanExerciseAdd => 'Übung hinzufügen';

  @override
  String commonExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Übungen',
      one: '$count Übung',
    );
    return '$_temp0';
  }

  @override
  String get commonNoExercises => 'keine Übungen';

  @override
  String get settingPlanExerciseRemove => 'Übung löschen?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return '„$name“ löschen?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'Die Übung wird aus dem Plan $plan entfernt.';
  }

  @override
  String get commonPhotosLoadFailed =>
      'Die Fotos konnten nicht aus der Galerie geladen werden.';

  @override
  String get settingPlanNewExercise => 'Neue Übung';

  @override
  String get settingPlanExerciseUnnamed => 'Ohne Namen';

  @override
  String get settingPlanExerciseHasInstructions => 'mit Anleitung';

  @override
  String get settingPlanExerciseHasVideo => 'mit Video';

  @override
  String get settingPlanExerciseName => 'Übungsname';

  @override
  String get settingPlanSets => 'Sätze';

  @override
  String settingPlanSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätze',
      one: '$count Satz',
    );
    return '$_temp0 × $reps';
  }

  @override
  String get commonReps => 'Wiederholungen';

  @override
  String get settingPlanRepsPerSet => 'Wiederholungen pro Satz';

  @override
  String get settingPlanRepsHint => 'z. B. 8–10';

  @override
  String get settingPlanRest => 'Pause zwischen Sätzen';

  @override
  String get settingPlanInstructionsLabel =>
      'Ausführung – ein Schritt pro Zeile';

  @override
  String get commonExerciseInstructions => 'Ausführung';

  @override
  String get settingPlanInstructionsHint =>
      'Z. B. Setz dich tief in den Sitz und lehn den Rücken an.\nDrück mit der ganzen Fußsohle.';

  @override
  String get settingPlanVideo => 'Video (Link)';

  @override
  String get settingPlanVideoLink => 'Videolink';

  @override
  String get settingPlanMoveUp => 'Nach oben';

  @override
  String get settingPlanMoveDown => 'Nach unten';

  @override
  String settingPlanPhotoCount(int count, int max) {
    return 'Fotos ($count von $max)';
  }

  @override
  String commonPhotoNumber(int number) {
    return 'Foto $number';
  }

  @override
  String settingPlanPhotoWithCaption(int number, String caption) {
    return 'Foto $number: $caption';
  }

  @override
  String settingPlanPhotoReplaceLabel(String photo) {
    return 'Ersetzen: $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'Löschen: $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'Beschriftung für Foto $number';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'Fotos hinzufügen: $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'Beschriftung';

  @override
  String get settingKpiPlan => 'Plan';

  @override
  String get settingKpiPlanNote =>
      'Ab diesem Datum zählt die KPI-Ansicht 12 Planwochen mit Zusammenfassungen nach Woche 4, 8 und 12.';

  @override
  String get settingKpiPlanStart => 'Planbeginn';

  @override
  String get settingKpiPlanStartHint => 'Tag der ersten Messungen';

  @override
  String get commonWeight => 'Gewicht';

  @override
  String settingKpiWeightNote(int weeks, String steady, String loss) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks Wochen',
      one: '$weeks Woche',
    );
    return 'Ziel: Gewicht halten oder leicht abnehmen. Der Wochendurchschnitt wird mit dem Durchschnitt von vor $_temp0 verglichen. Eine Änderung bis ±$steady kg gilt als stabil. Eine Abnahme bis $loss kg ist leicht, darüber ist sie „zu schnell“. Eine Zunahme von mehr als $steady kg gilt als Anstieg.';
  }

  @override
  String get settingKpiSteadyWeight => 'Stabiles Gewicht';

  @override
  String get settingKpiSteadyWeightHint =>
      'Durchschnitt ändert sich um höchstens ±';

  @override
  String get settingKpiSlightLoss => 'Leichte Abnahme';

  @override
  String get settingKpiSlightLossHint => 'Durchschnitt sinkt um höchstens';

  @override
  String get settingKpiPeriod => 'Zeitraum';

  @override
  String get settingKpiWeightPeriod => 'Vergleichszeitraum für Gewicht';

  @override
  String get settingKpiWeighDays => 'Wiegetage';

  @override
  String get settingKpiWeighDaysNote =>
      'Wiege dich am besten 3–4 Mal pro Woche an festen Tagen. Die Kachel erinnert dich an diesen Tagen.';

  @override
  String get settingKpiWaist => 'Taillenumfang';

  @override
  String settingKpiWaistNote(
    String minimum,
    String maximum,
    int weeks,
    String threshold,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks Wochen',
      one: '$weeks Woche',
    );
    return 'Ziel: $minimum–$maximum cm weniger in $_temp0. Weniger ist „zu langsam“, mehr „zu schnell“. Ein Unterschied unter $threshold cm gilt als keine Änderung.';
  }

  @override
  String get settingKpiWaistPeriod => 'Vergleichszeitraum für die Taille';

  @override
  String get settingKpiLossMinimum => 'Mindestabnahme';

  @override
  String get settingKpiLossMaximum => 'Höchstabnahme';

  @override
  String get settingKpiMeasureEvery => 'Messen alle';

  @override
  String get settingKpiMeasurementReminder => 'die Kachel erinnert dich';

  @override
  String get settingKpiWaistEvery => 'Messintervall für die Taille';

  @override
  String get settingKpiCircumferences => 'Arm, Brust und Oberschenkel';

  @override
  String settingKpiCircumferencesNote(
    String minimum,
    String maximum,
    int weeks,
    String threshold,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks Wochen',
      one: '$weeks Woche',
    );
    return 'Ziel: kein Rückgang, möglichst $minimum–$maximum cm Zuwachs in $_temp0. Der letzte Messwert wird mit dem Wert vor dem gewählten Zeitraum verglichen, bei kürzerem Verlauf mit dem ersten Wert. Ein Unterschied unter $threshold cm gilt als keine Änderung.';
  }

  @override
  String get settingKpiGainMinimum => 'Bevorzugter Mindestzuwachs';

  @override
  String get settingKpiGainMaximum => 'Bevorzugter Höchstzuwachs';

  @override
  String get settingKpiCircumferencesPeriod =>
      'Vergleichszeitraum für Körperumfänge';

  @override
  String get settingKpiCircumferencesEvery => 'Messintervall für Körperumfänge';

  @override
  String get commonProgressPhotos => 'Fortschrittsfotos';

  @override
  String get settingKpiProgressPhotosNote =>
      'Standardmäßig aus. Fotos in der KPI-Detailansicht bleiben verdeckt, bis du sie einblendest.';

  @override
  String get settingKpiShowPhotos => 'Frühere Fotos anzeigen';

  @override
  String get settingKpiPhotosEvery => 'Fotos aufnehmen alle';

  @override
  String settingKpiWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '$count Woche',
    );
    return '$_temp0';
  }

  @override
  String settingKpiDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '$count Tag',
    );
    return '$_temp0';
  }

  @override
  String settingKpiSummary(
    String loss,
    String steady,
    String weightPeriod,
    String waistMin,
    String waistMax,
    String waistPeriod,
  ) {
    return 'Gewicht −$loss bis +$steady kg / $weightPeriod · Taille minus $waistMin–$waistMax cm / $waistPeriod · übrige Umfänge halten';
  }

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
  String get settingAccountTitle => 'Konto';

  @override
  String get settingAccountNote =>
      'Eine Kopie deiner Daten auf dem Server und dieselben Daten auf jedem deiner Geräte.';

  @override
  String get settingAccountSignInRow => 'Anmelden';

  @override
  String get settingAccountSignedOut => 'Nicht angemeldet';

  @override
  String get settingAccountSignedIn => 'Angemeldet';

  @override
  String get settingAccountSignOutNote =>
      'Nach dem Abmelden bleiben deine Daten auf diesem Handy.';

  @override
  String get settingAccountSignOut => 'Abmelden';

  @override
  String get settingAccountSignOutFailed => 'Abmelden hat nicht geklappt.';

  @override
  String get settingAccountEmailNote =>
      'An diese Adresse kommt ein Code zum Anmelden, ohne Passwort. Die erste Anmeldung legt das Konto an. Das Konto bewahrt eine Kopie deiner Daten und überträgt sie zwischen Geräten.';

  @override
  String get settingAccountEmail => 'E-Mail';

  @override
  String get settingAccountEmailField => 'E-Mail-Adresse';

  @override
  String get settingAccountEmailPlaceholder => 'du@example.com';

  @override
  String get settingAccountSending => 'Wird gesendet…';

  @override
  String get settingAccountSendCode => 'Code senden';

  @override
  String get settingAccountEnterEmail => 'Gib deine E-Mail-Adresse ein.';

  @override
  String settingAccountCodeSent(String email) {
    return 'Wir haben den Code an $email gesendet.';
  }

  @override
  String get settingAccountCode => 'Code aus der E-Mail';

  @override
  String get settingAccountEnterCode => 'Gib den Code aus der E-Mail ein.';

  @override
  String get settingAccountSigningIn => 'Anmeldung…';

  @override
  String get settingAccountSignIn => 'Anmelden';

  @override
  String get settingAccountChangeEmail => 'Adresse ändern';

  @override
  String get settingSignInCodeInvalid => 'Der Code ist falsch oder abgelaufen.';

  @override
  String get settingSignInEmailInvalid =>
      'Diese E-Mail-Adresse sieht nicht richtig aus.';

  @override
  String get settingSignInTooManyAttempts =>
      'Zu viele Versuche. Versuch es in ein paar Minuten noch einmal.';

  @override
  String get settingSignInOffline => 'Keine Internetverbindung.';

  @override
  String get settingSignInFailed =>
      'Hat nicht geklappt. Versuch es noch einmal.';

  @override
  String get settingSyncTitle => 'Synchronisierung';

  @override
  String get settingSyncNote =>
      'Deine Daten sind auf dem Handy gespeichert. Mit Internet gehen sie ins Konto und von dort auf deine anderen Geräte. Fotos bleiben vorerst nur auf dem Handy.';

  @override
  String get settingSyncState => 'Status';

  @override
  String get settingSyncNow => 'Jetzt synchronisieren';

  @override
  String get settingSyncRunning => 'Wird synchronisiert…';

  @override
  String get settingSyncNever => 'Noch nicht synchronisiert';

  @override
  String settingSyncDone(String moment) {
    return 'Synchronisiert $moment';
  }

  @override
  String settingSyncLast(String moment) {
    return 'Zuletzt $moment';
  }

  @override
  String get settingSyncOffline => 'Keine Verbindung, Änderungen warten';

  @override
  String get settingSyncSessionExpired =>
      'Sitzung abgelaufen. Melde dich erneut an';

  @override
  String get settingSyncFailed => 'Synchronisierung fehlgeschlagen';

  @override
  String settingSyncProblemWithLast(String problem, String last) {
    return '$problem. $last';
  }

  @override
  String settingSyncTodayAt(String time) {
    return 'heute um $time';
  }

  @override
  String settingSyncYesterdayAt(String time) {
    return 'gestern um $time';
  }

  @override
  String settingSyncDateAt(String date, String time) {
    return '$date um $time';
  }

  @override
  String get settingDeveloperTitle => 'Entwicklermodus';

  @override
  String get settingDeveloperRow => 'Entwickler';

  @override
  String get settingDeveloperRowValue => 'Werkzeuge zum Prüfen der App';

  @override
  String get settingDeveloperDialogTitle => 'Entwicklermodus einschalten?';

  @override
  String get settingDeveloperDialogBody =>
      'Im Profil erscheint „Entwickler“: Werkzeuge zum Prüfen der App. Der Modus endet beim nächsten Start der App.';

  @override
  String get settingDeveloperDialogConfirm => 'Einschalten';

  @override
  String get developerTitle => 'Entwickler';

  @override
  String get developerActionFailed =>
      'Hat nicht geklappt. Details stehen im Log.';

  @override
  String get developerIslandTitle => 'Dynamic Island';

  @override
  String get developerIslandNote =>
      'Der Pausen-Countdown auf dem Sperrbildschirm und in der Dynamic Island, ohne Training, mit Ton am Ende. Funktioniert auf einem iPhone mit iOS 16.2 oder neuer.';

  @override
  String get developerShowRest => 'Pause zeigen';

  @override
  String developerShowRestValue(String time) {
    return 'Countdown ab $time';
  }

  @override
  String developerRestStarted(String time) {
    return 'Eine Pause von $time läuft. Verlass die App, um sie zu sehen.';
  }

  @override
  String get developerEndRest => 'Pause beenden';

  @override
  String get developerEndRestValue => 'Entfernt Countdown und Mitteilung';

  @override
  String get developerRestEnded => 'Countdown beendet.';

  @override
  String get developerSampleExercise => 'Beinpresse';

  @override
  String get trainingStartTitle => 'Krafttraining';

  @override
  String get trainingWorkoutLoadFailed =>
      'Das Training konnte nicht geladen werden.';

  @override
  String get trainingStartResume => 'Training fortsetzen';

  @override
  String get trainingStartBegin => 'Training starten';

  @override
  String get trainingStartNothingPlanned =>
      'Für heute ist kein Training geplant.';

  @override
  String trainingStartStartedAt(String time) {
    return 'Begonnen um $time';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return 'Beendet um $time';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return 'Beendet um $time · $duration';
  }

  @override
  String get trainingStartFinished => 'Abgeschlossen';

  @override
  String trainingStartPlannedAt(String time) {
    return 'Heute um $time geplant';
  }

  @override
  String get trainingStartPlanned => 'Für heute geplant';

  @override
  String get trainingWeekTitle => 'Plan für diese Woche';

  @override
  String get trainingWeekLoadFailed =>
      'Der Wochenplan konnte nicht geladen werden.';

  @override
  String get trainingWeekRackLabel => 'Trainings dieser Woche';

  @override
  String get trainingWeekMoveToDay => 'Zieh die Kugelhantel über einen Tag.';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'Zieh die Kugelhantel über einen Tag oder zurück auf die Matte.';

  @override
  String get trainingWeekDropOnMat =>
      'Lass los, um das Training zurück auf die Matte zu legen.';

  @override
  String get trainingWeekDayActive =>
      'An diesem Tag läuft gerade ein Training.';

  @override
  String get trainingWeekDayOccupied =>
      'Für diesen Tag ist schon ein Training eingetragen.';

  @override
  String get trainingWeekSwapDays => 'Lass los, um die Trainings zu tauschen.';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    return 'Lass los, um das Training für $day einzuplanen.';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day: Wähle den Trainingsstatus.';
  }

  @override
  String get trainingWeekScheduleHint =>
      'Zieh eine Kugelhantel von der Matte auf deinen Trainingstag. Tippe auf eine eingeplante Hantel, um ihren Status zu ändern.';

  @override
  String get trainingWeekRescheduleHint =>
      'Zieh eine Kugelhantel auf einen anderen Trainingstag. Tippe darauf, um den Status zu ändern.';

  @override
  String get trainingWeekAllScheduled => 'Alle Trainings eingeplant';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, heute, $status';
  }

  @override
  String get trainingWeekBellSpare => 'Training zum Einplanen';

  @override
  String get trainingWeekBellPlanned => 'Training eingeplant';

  @override
  String get trainingWeekBellTodo => 'Training steht an';

  @override
  String get trainingWeekBellActive => 'Training läuft';

  @override
  String get trainingWeekBellDone => 'Training abgeschlossen';

  @override
  String get trainingWeekBellMissed => 'Training verpasst';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'Trainingsstatus, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'Geplant';

  @override
  String get trainingWeekStatusDone => 'Erledigt';

  @override
  String get trainingWeekStatusMissed => 'Verpasst';

  @override
  String get trainingChoiceTitle => 'Welches Training machst du heute?';

  @override
  String get trainingChoiceLastWorkout => 'Letztes Training';

  @override
  String get trainingChoiceToday => 'heute';

  @override
  String get trainingChoiceYesterday => 'gestern';

  @override
  String trainingChoiceDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor $count Tag',
    );
    return '$_temp0';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'zuletzt am $date';
  }

  @override
  String get trainingSessionFinish => 'Training beenden';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return 'Übung $number von $count';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätze',
      one: '$count Satz',
    );
    return '$_temp0 × $reps Wdh.';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'Dieser Plan hat noch keine Übungen. Füge sie unter Profil → $plan hinzu.';
  }

  @override
  String get trainingGalleryMachinePhoto => 'Foto des Geräts';

  @override
  String trainingGalleryPhotos(String name) {
    return 'Fotos: $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'Fotos und Video: $name';
  }

  @override
  String trainingGalleryPhotoLabel(String name, String caption) {
    return '$name: $caption';
  }

  @override
  String trainingGalleryShowPhoto(int number, String caption) {
    return 'Foto $number anzeigen: $caption';
  }

  @override
  String get trainingGalleryShowVideo => 'Video anzeigen';

  @override
  String get trainingGalleryOpenFailed =>
      'Das Video konnte nicht geöffnet werden.';

  @override
  String get trainingGalleryOpenVideo => 'Video zur Ausführung öffnen';

  @override
  String get trainingGalleryVideoTitle => 'Video zur Ausführung';

  @override
  String get trainingGalleryYouTube => 'Auf YouTube öffnen';

  @override
  String trainingSessionExerciseName(int number, String name) {
    return '$number. $name';
  }

  @override
  String trainingSessionExerciseProgress(int done, int count) {
    return '$done/$count Sätze';
  }

  @override
  String trainingSessionSetsCompleted(int done, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätzen',
      one: '$count Satz',
    );
    return '$done von $_temp0';
  }

  @override
  String get trainingSessionCompletedLabel => 'erledigt';

  @override
  String get trainingFinishTitle => 'Training beenden?';

  @override
  String trainingFinishMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hast noch $count Sätze vor dir.',
      one: 'Du hast noch $count Satz vor dir.',
    );
    return '$_temp0 Deine gespeicherten Ergebnisse bleiben erhalten.';
  }

  @override
  String get trainingFinishContinue => 'Weitertrainieren';

  @override
  String get trainingFinishConfirm => 'Beenden';

  @override
  String get trainingHistoryTitle => 'Frühere Trainings';

  @override
  String get trainingHistoryUnits => 'kg × Wiederholungen';

  @override
  String get trainingHistoryDate => 'Datum';

  @override
  String trainingSessionSet(int number) {
    return 'Satz $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$set von $count';
  }

  @override
  String trainingManualTitle(int number) {
    return 'Satz $number – manuelle Eingabe';
  }

  @override
  String get trainingManualWeight => 'Gewicht';

  @override
  String get trainingSessionRepsUnit => 'Wdh.';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'Letztes Mal: $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'Manuell eingeben';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'zuletzt $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set: Wie hat es sich angefühlt?';
  }

  @override
  String get trainingRatingEasy => 'Leicht';

  @override
  String get trainingRatingRight => 'Genau richtig';

  @override
  String get trainingRatingHard => 'Zu schwer';

  @override
  String get trainingRestTitle => 'Pause';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return '$rest vor Satz $number';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return 'Noch $time';
  }

  @override
  String trainingRestShorten(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Um $seconds Sekunden kürzen',
      one: 'Um $seconds Sekunde kürzen',
    );
    return '$_temp0';
  }

  @override
  String trainingRestExtend(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Um $seconds Sekunden verlängern',
      one: 'Um $seconds Sekunde verlängern',
    );
    return '$_temp0';
  }

  @override
  String get trainingRestSkip => 'Überspringen';

  @override
  String get trainingRestCompleted => 'Pause beendet';

  @override
  String trainingWheelWeight(int number) {
    return 'Satz $number: Gewicht';
  }

  @override
  String trainingWheelReps(int number) {
    return 'Satz $number: Wiederholungen';
  }

  @override
  String get trainingSessionProgress => 'Übungsfortschritt';

  @override
  String get trainingSessionAllExercisesDone => 'Alle Übungen abgeschlossen';

  @override
  String get trainingSessionExerciseDone => 'Übung abgeschlossen';

  @override
  String trainingSessionNextExercise(String name) {
    return 'Als Nächstes: $name';
  }

  @override
  String get trainingSessionNext => 'Weiter';

  @override
  String get trainingSessionNow => 'Jetzt';

  @override
  String get trainingSessionToday => 'Heute';

  @override
  String get kpiMeasurementsTitle => 'Nächste Messungen';

  @override
  String get kpiMeasurementsChoice => 'Was misst du?';

  @override
  String get kpiMeasurementsWaist => 'Taillenumfang';

  @override
  String get kpiMeasurementsCircumferences => 'Arm, Brust, Oberschenkel';

  @override
  String get kpiMeasurementsSummary => 'Übersicht';

  @override
  String get kpiMeasurementsWeightToday => 'Gewicht heute';

  @override
  String get kpiMeasurementsWaistToday => 'Taillenumfang heute';

  @override
  String get kpiMeasurementsCircumferencesToday =>
      'Arm, Brust und Oberschenkel heute';

  @override
  String kpiMeasurementsPrevious(String amount, String date) {
    return 'Zuletzt: $amount ($date)';
  }

  @override
  String get kpiMeasurementsOptional =>
      'Trag ein, was du heute misst. Leere Felder werden übersprungen.';

  @override
  String get kpiMeasurementsPreviousHint =>
      'Die grauen Zahlen sind deine letzten Messwerte.';

  @override
  String get kpiMeasurementsLoadFailed =>
      'Die Messwerte konnten nicht geladen werden.';

  @override
  String get kpiMeasurementsSaveFailed =>
      'Der Messwert konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get kpiMeasurementsOverdue => 'überfällig';

  @override
  String get kpiMeasurementsToday => 'heute';

  @override
  String kpiMeasurementsDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'in $days Tagen',
      one: 'in $days Tag',
    );
    return '$_temp0';
  }

  @override
  String get kpiMeasurementsNoneScheduled => 'Nichts geplant.';

  @override
  String get kpiMeasurementsAdd => 'Messwert hinzufügen';

  @override
  String kpiMeasurementFieldLabel(String name, String unit) {
    return '$name, $unit';
  }

  @override
  String get kpiBodyTitle => 'Körper';

  @override
  String get kpiBodyNow => 'jetzt';

  @override
  String get kpiBodyFirstMeasurement => 'erste Messung';

  @override
  String kpiBodyStartDate(String date) {
    return 'Beginn $date';
  }

  @override
  String get kpiBodyAtStart => 'zu Beginn';

  @override
  String get kpiBodyWeight => 'Körpergewicht';

  @override
  String get kpiBodyNoMeasurement => 'kein Messwert';

  @override
  String kpiBodyBaseline(String label, String amount) {
    return '$label: $amount';
  }

  @override
  String get kpiBodyWaist => 'Taille';

  @override
  String get kpiBodyArm => 'Arm';

  @override
  String get kpiBodyChest => 'Brust';

  @override
  String get kpiBodyThigh => 'Oberschenkel';

  @override
  String get kpiOverviewTitle => 'KPI-Detailansicht';

  @override
  String get kpiOverviewSubtitle => 'Alle Kennzahlen auf einer Seite';

  @override
  String get kpiOverviewSetStart =>
      'Lege den Planbeginn im Profil unter KPI fest';

  @override
  String kpiOverviewStartsOn(String date) {
    return 'Der Plan beginnt am $date';
  }

  @override
  String kpiOverviewPlanComplete(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks Planwochen abgeschlossen',
      one: '$weeks Planwoche abgeschlossen',
    );
    return '$_temp0';
  }

  @override
  String kpiOverviewPlanWeek(int week, int total) {
    return 'Woche $week von $total';
  }

  @override
  String get kpiOverviewMeasurement => 'Messung';

  @override
  String get kpiOverviewLoadFailed =>
      'Die KPI-Daten konnten nicht geladen werden.';

  @override
  String get kpiTrainingProgressTitle => 'Trainingsfortschritt';

  @override
  String kpiTrainingProgressLegend(int percent) {
    return 'Grün: bei mindestens $percent % der Übungen besser als zuletzt';
  }

  @override
  String get kpiTrainingProgressLoadFailed =>
      'Die Trainings konnten nicht geladen werden.';

  @override
  String get kpiTrainingSkipped => 'Training verpasst';

  @override
  String get kpiTrainingFirst => 'Erstes Training – ein guter Start';

  @override
  String kpiTrainingImproved(int better, int total) {
    return 'Fortschritt – in $better von $total Übungen verbessert';
  }

  @override
  String kpiTrainingNotImproved(int better, int total) {
    return 'kein Fortschritt – in $better von $total Übungen verbessert';
  }

  @override
  String kpiTrainingProgressEntry(String date, String status) {
    return '$date: $status';
  }

  @override
  String kpiTrainingProgressEntryPlan(String date, String plan, String status) {
    return '$date, $plan: $status';
  }

  @override
  String get kpiTrainingExtra => 'Extratraining';

  @override
  String kpiTrainingExtraPlan(String plan) {
    return '$plan, extra';
  }

  @override
  String get kpiTrainingProgressEmpty =>
      'Nach deinem ersten Training erscheint hier sein Symbol.';

  @override
  String kpiChartSemanticLabel(String name) {
    return '$name: Diagramm';
  }

  @override
  String get kpiChartAwaitingMeasurement =>
      'Nach deiner ersten Messung erscheint hier das Diagramm.';

  @override
  String get kpiNoMeasurements => 'Keine Messwerte';

  @override
  String kpiWeightLatest(String amount, String date) {
    return 'Letzte Messung: $amount, $date';
  }

  @override
  String get kpiReferenceMeasurement => 'Referenzmessung';

  @override
  String kpiWeightChangeSince(String amount, String date) {
    return '$amount seit $date';
  }

  @override
  String kpiWeightPoint(String date, String amount) {
    return '$date: $amount';
  }

  @override
  String get kpiCircumferencesTitle => 'Körperumfänge';

  @override
  String kpiCircumferencesLatest(String date) {
    return 'Änderung seit Referenzmessung · zuletzt gemessen am $date';
  }

  @override
  String get kpiCircumferencesReference => 'Referenz';

  @override
  String get kpiCircumferencesChart => 'Änderung der Körperumfänge';

  @override
  String kpiCircumferencesReading(String part, String amount, String change) {
    return '$part $amount, $change';
  }

  @override
  String get kpiCircumferencesWaistLimits => 'Grenzwerte für die Taille';

  @override
  String get kpiCircumferencesOtherLimits =>
      'Grenzwerte für Arm, Brust und Oberschenkel';

  @override
  String get kpiPhotosAddFailed =>
      'Die Fotos konnten nicht hinzugefügt werden.';

  @override
  String get kpiPhotosDeleteFailed => 'Das Foto konnte nicht gelöscht werden.';

  @override
  String get kpiPhotosDeleteTitle => 'Foto löschen?';

  @override
  String get kpiPhotosDeleteMessage =>
      'Das Foto lässt sich danach nicht wiederherstellen.';

  @override
  String get commonClose => 'Schließen';

  @override
  String get kpiPhotosTab => 'Fotos';

  @override
  String get kpiPhotosDaily => 'Täglich';

  @override
  String kpiPhotosEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Alle $days Tage',
      one: 'Alle $days Tag',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Alle $weeks Wochen',
      one: 'Wöchentlich',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosCount(int photos, int sessions) {
    String _temp0 = intl.Intl.pluralLogic(
      photos,
      locale: localeName,
      other: '$photos Fotos',
      one: '$photos Foto',
    );
    String _temp1 = intl.Intl.pluralLogic(
      sessions,
      locale: localeName,
      other: '$sessions Terminen',
      one: '$sessions Termin',
    );
    return '$_temp0 aus $_temp1';
  }

  @override
  String kpiPhotosFromDate(String date) {
    return 'Foto vom $date';
  }

  @override
  String kpiPhotosLast(String date) {
    return 'zuletzt am $date';
  }

  @override
  String get kpiPhotosEmpty =>
      'Nach den ersten Fotos erscheint hier die Galerie.';

  @override
  String get kpiPhotosStart => 'Beginn';

  @override
  String get kpiPhotosNow => 'Jetzt';

  @override
  String get kpiPhotosAllSessions => 'Alle Termine';

  @override
  String get kpiPhotosHide => 'Ausblenden';

  @override
  String kpiPhotosComparisonLabel(String side, int number, String date) {
    return '$side: Foto $number vom $date';
  }

  @override
  String get kpiPhotosBeforePlan => 'vor dem Plan';

  @override
  String kpiPhotosPlanWeek(int week) {
    return 'Woche $week';
  }

  @override
  String get kpiPhotosOlder => 'Ältere Fotos';

  @override
  String get kpiPhotosNewer => 'Neuere Fotos';

  @override
  String kpiPhotosDateLabel(int number, String date) {
    return 'Foto $number vom $date';
  }

  @override
  String kpiPhotosHiddenLabel(String note) {
    return 'Die Fotos sind ausgeblendet ($note). Zieh nach links, um sie zu zeigen.';
  }

  @override
  String get kpiPhotosRelease => 'Loslassen';

  @override
  String get kpiPhotosKeepSliding => 'Weiterziehen';

  @override
  String get kpiPhotosSlideLeft => 'Zum Anzeigen nach links ziehen';

  @override
  String get kpiStrengthTitle => 'Kraft';

  @override
  String get kpiStrengthTable => 'Tabelle';

  @override
  String get kpiStrengthChart => 'Diagramm';

  @override
  String get kpiStrengthTableNote => 'Alle Sätze, neuestes Training zuerst';

  @override
  String get kpiStrengthChartNote =>
      'Höchstgewicht pro Training und Wiederholungen damit';

  @override
  String get kpiStrengthEmpty =>
      'Nach deinem ersten Training erscheinen hier die Ergebnisse.';

  @override
  String get kpiStrengthView => 'Ansicht';

  @override
  String get kpiStrengthBothPlans => 'Beide';

  @override
  String get kpiStrengthChartHint =>
      'Tippe auf eine Übung, um die Linie hervorzuheben und Wiederholungen zu sehen. Streiche über das Diagramm, um ein Training abzulesen.';

  @override
  String get kpiStrengthChartLabel => 'Höchstgewicht pro Training';

  @override
  String kpiStrengthChartReading(String date, String plans, String results) {
    return '$date, $plans: $results';
  }

  @override
  String get kpiStrengthHigherWeight =>
      'höheres Gewicht als beim letzten Training';

  @override
  String get kpiStrengthExercise => 'Übung';

  @override
  String get kpiStrengthMissingResult => 'kein Ergebnis';

  @override
  String kpiStrengthImprovedResult(String results) {
    return 'mehr als beim letzten Mal: $results';
  }

  @override
  String get commonHourUnit => 'Std.';

  @override
  String get commonMinuteUnit => 'Min.';

  @override
  String homeAreaState(String name, String status) {
    return '$name: $status';
  }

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

  @override
  String trainingCountdownTitle(String exercise) {
    return 'Pause · $exercise';
  }

  @override
  String get trainingCountdownOver => 'Pause vorbei';

  @override
  String get trainingCountdownNow => 'Jetzt';

  @override
  String get trainingCountdownNext => 'Als Nächstes';

  @override
  String trainingCountdownSet(int number) {
    return 'Satz $number';
  }

  @override
  String trainingCountdownSetNow(int number) {
    return 'Zeit für Satz $number';
  }

  @override
  String trainingCountdownTrackLabel(int number, int count) {
    return 'Pause vor Satz $number von $count';
  }

  @override
  String trainingCountdownTrackOverLabel(int number, int count) {
    return 'Zeit für Satz $number von $count';
  }

  @override
  String get demoFrameAbout =>
      'Eine App fürs Telefon, die dir hilft, im Fitnessstudio Ergebnisse zu erreichen. Tag für Tag begleitet sie Training, Schlaf, Ernährung und Körpermaße.';

  @override
  String get demoFrameNote =>
      'Das ist eine Demo mit Beispieldaten. Alles, was du änderst, bleibt nur in diesem Browser.';

  @override
  String get demoFramePhoneTitle => 'Telefon';

  @override
  String get demoFrameLanguageTitle => 'Sprache';

  @override
  String get demoFrameCodeLink => 'Code auf GitHub';
}
