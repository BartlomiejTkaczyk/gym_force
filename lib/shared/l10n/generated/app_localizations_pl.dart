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
  String get commonSave => 'Zapisz';

  @override
  String get commonUndo => 'Cofnij';

  @override
  String get commonAdd => 'Dodaj';

  @override
  String get commonRemove => 'Usuń';

  @override
  String get commonChoose => 'Wybierz';

  @override
  String get commonRetry => 'Spróbuj ponownie';

  @override
  String get commonSettingsLoadFailed => 'Nie udało się wczytać ustawień.';

  @override
  String get commonChangeSaveFailed => 'Nie udało się zapisać zmiany.';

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

  @override
  String get homeGreeting => 'Dzień dobry';

  @override
  String get homeProfileButton => 'Twój profil';

  @override
  String get homeAreasLabel => 'Obszary dnia';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed celów',
      one: '$needed celu',
    );
    return '$day: $met z $_temp0';
  }

  @override
  String get homeDayEnded =>
      'Ten dzień się skończył, jego wynik jest już ustalony.';

  @override
  String get homeBackToToday => 'Wróć do dziś';

  @override
  String get homePebbleNothingNeeded => 'Nic nie trzeba robić';

  @override
  String get homePebbleNothingToDo => 'Nic do zrobienia';

  @override
  String get homePebbleNeedsAction => 'Wymaga akcji';

  @override
  String get homePebbleInProgress => 'W trakcie';

  @override
  String get homePebbleJustDone => 'Właśnie zrobione';

  @override
  String get homePebbleDone => 'Zrobione';

  @override
  String get homePebblePostponed => 'Odłożone';

  @override
  String get homePebbleMissed => 'Niewykonane';

  @override
  String get sleepNightsLoadFailed => 'Nie udało się wczytać nocy.';

  @override
  String sleepNightTitle(String days) {
    return 'Noc $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return 'pobudka $date';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return 'pobudka $date, bieżąca noc';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'Zaśnięcie';

  @override
  String get sleepNightEntryWokeLabel => 'Pobudka';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'planowana $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'Bez pobudki noc trwa dalej. Zakończysz ją przyciskiem „$button”.';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return 'Razem $duration, $percent% celu.';
  }

  @override
  String get sleepNightEntryWakeMissing => 'Podaj godzinę pobudki.';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'Pobudka musi być po zaśnięciu.';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'Wychodzi ponad $duration snu. Sprawdź obie godziny.';
  }

  @override
  String get sleepNightEntryWakeAhead =>
      'Pobudka nie może być później niż teraz.';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'Zapisano zaśnięcie o $time';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'Zapisano noc $days: $duration';
  }

  @override
  String get sleepNoTime => 'brak';

  @override
  String get sleepNoEntry => 'brak wpisu';

  @override
  String get sleepTypeInHint => 'Wpisz ręcznie.';

  @override
  String sleepNightTileGoal(String duration) {
    return 'cel: $duration snu';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'Czas snu zacznie się liczyć o $time.';
  }

  @override
  String get sleepNightTileSleepingCaption => 'Tyle już śpisz.';

  @override
  String sleepNightTileGoalReached(String duration) {
    return 'Cel $duration osiągnięty.';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'Idąc spać teraz, wyśpisz się do $time.';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'Ta noc nie ma jeszcze wpisu. Dotknij godziny, żeby ją wpisać.';

  @override
  String get sleepNightTileBedButton => 'Idę spać';

  @override
  String get sleepNightTileWakeButton => 'Wstaję';

  @override
  String get sleepNightTileRatingQuestion => 'Jak się spało?';

  @override
  String get sleepRatingBad => 'Źle';

  @override
  String get sleepRatingNormal => 'Normalnie';

  @override
  String get sleepRatingGood => 'Dobrze';

  @override
  String get sleepNightTileAsleepLabel => 'zaśnięcie';

  @override
  String get sleepNightTileWokeLabel => 'pobudka';

  @override
  String get sleepNightTilePlannedLabel => 'planowana';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'Godzina zaśnięcia: $time.';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'Godzina pobudki: $time.';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'Planowana godzina pobudki: $time.';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'Najpierw zaśnij.';

  @override
  String sleepNightTileCountdown(String time) {
    return 'zaśniesz za $time';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'Zaśniesz za $minutes min';
  }

  @override
  String get sleepNightTileSoonerButton => 'Zasnę szybciej: 10 minut mniej';

  @override
  String get sleepNightTileLaterButton => 'Zasnę później: 10 minut więcej';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostatnie $count nocy',
      many: 'Ostatnie $count nocy',
      few: 'Ostatnie $count noce',
      one: 'Ostatnia noc',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'średnio $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'cel $duration';
  }

  @override
  String get sleepRecentNightsChartLabel => 'Godziny snu w ostatnich nocach';

  @override
  String get sleepRecentNightsHint =>
      'Dotknij słupka, żeby wpisać albo poprawić noc.';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night: $value.';
  }

  @override
  String foodGoalOf(String amount) {
    return 'z $amount';
  }

  @override
  String get foodNutritionTileTitle => 'Kalorie i makro';

  @override
  String get foodNutritionLoadFailed =>
      'Nie udało się wczytać kalorii i makroskładników.';

  @override
  String get foodCalories => 'Kalorie';

  @override
  String get foodCaloriesEatenLabel => 'Zjedzone kalorie';

  @override
  String foodCaloriesEaten(String amount) {
    return 'Zjedzone kalorie: $amount';
  }

  @override
  String get foodMacroProtein => 'Białko';

  @override
  String get foodMacroFat => 'Tłuszcze';

  @override
  String get foodMacroCarbs => 'Węglowodany';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, zjedzone gramy';
  }

  @override
  String get foodNutritionMetButton => 'Warunki spełnione';

  @override
  String get foodNutritionGoalSet => 'Kalorie i makro ustawione na cel.';

  @override
  String get foodNutritionEditButton => 'Edytuj ręcznie';

  @override
  String get foodNutritionEditSubtitle => 'Zjedzone dziś do tej pory';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'cel $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, cel $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return 'Wpisz liczbę całkowitą do $max';
  }

  @override
  String get foodSupplementsTileTitle => 'Suplementy';

  @override
  String get foodSupplementsEmpty =>
      'Nie masz suplementów – dodasz je w Profilu.';

  @override
  String get foodSupplementsLoadFailed => 'Nie udało się wczytać suplementów.';

  @override
  String foodSupplementsTakenOf(int count) {
    return 'z $count wzięte';
  }

  @override
  String foodSupplementsTaken(int done, int count) {
    return '$done z $count wzięte';
  }

  @override
  String get foodSupplementTaken => 'wzięte';

  @override
  String foodSupplementReminder(String time) {
    return 'przypomnienie o $time';
  }

  @override
  String get foodWaterTileTitle => 'Woda';

  @override
  String get foodWaterLoadFailed => 'Nie udało się wczytać wody.';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return 'Wypite $drunk z $goal';
  }

  @override
  String get foodWaterGlassesLabel => 'Wypite szklanki';

  @override
  String foodWaterGlass(int number) {
    return 'Szklanka $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal szklanek',
      many: '$goal szklanek',
      few: '$goal szklanek',
      one: '$goal szklanki',
    );
    return '$drunk z $_temp0';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return 'jedna to $amount';
  }

  @override
  String get foodWaterAddLabel => 'Ile wody dodać';

  @override
  String get foodWaterLiters => 'Litry';

  @override
  String get foodWaterMilliliters => 'Mililitry';

  @override
  String get settingProfileTitle => 'Profil';

  @override
  String get settingProfileSubtitle => 'Twoje cele i plany treningowe';

  @override
  String get settingProfileStartDate => 'Pracuję nad sobą od';

  @override
  String settingProfileStartNote(String status) {
    return 'Dni przed tą datą nie są liczone: ich kropki pokazują „$status”.';
  }

  @override
  String get settingProfileGoalsTitle => 'Cele i ustawienia';

  @override
  String get settingProfileGoalsNote =>
      'Zmiany od razu widać na ekranie Start i w treningu.';

  @override
  String get settingTrainingPlansTitle => 'Plany treningowe';

  @override
  String get settingTrainingPlansNote =>
      'Ćwiczenia, serie, powtórzenia, opisy i filmy.';

  @override
  String commonTrainingPlanName(String letter) {
    return 'Trening $letter';
  }

  @override
  String get settingImportPlans => 'Importuj z pliku';

  @override
  String get settingImportPlansNote => 'Archiwum ZIP z planami A i B';

  @override
  String get settingImportOpenFailed => 'Nie udało się otworzyć pliku.';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zastąpić plany?',
      one: 'Zastąpić plan?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first i $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return '$names z pliku: $exercises, $photos. Obecne ćwiczenia tych planów znikną razem ze zdjęciami i zapisanymi seriami.';
  }

  @override
  String settingImportPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zdjęć',
      few: '$count zdjęcia',
      one: '$count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String get settingImportReplace => 'Zastąp';

  @override
  String settingImportSucceeded(String names) {
    return 'Zaimportowano: $names.';
  }

  @override
  String get settingImportFailed => 'Nie udało się zaimportować planów.';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, ćwiczenie $exercise';
  }

  @override
  String get settingImportFileLocation => 'Plik plans.json';

  @override
  String get settingImportNotArchive => 'Ten plik nie jest archiwum ZIP.';

  @override
  String get settingImportNoPlans =>
      'W archiwum nie ma pliku plans.json z planami.';

  @override
  String get settingImportUnknownFormat =>
      'Plik plans.json nie zawiera planów treningowych w formacie, który ta wersja aplikacji zna.';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location: brak albo błędna wartość „$field”.';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location: w archiwum nie ma zdjęcia „$file”.';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location: „$file” nie jest zdjęciem JPEG, PNG ani WebP albo ma ponad 5 MB.';
  }

  @override
  String get settingSleepGoal => 'Cel snu';

  @override
  String get settingSleepLatency => 'Czas zasypiania';

  @override
  String commonDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String commonDurationHours(int hours) {
    return '$hours h';
  }

  @override
  String commonDurationHoursAndMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String settingSleepSummary(String goal, String latency) {
    return '$goal snu · zasypianie $latency';
  }

  @override
  String get settingFoodDailyGoals => 'Cele na dzień';

  @override
  String get settingFoodGlassesPerDay => 'Szklanki dziennie';

  @override
  String get settingFoodGlassSize => 'Jedna szklanka';

  @override
  String get settingFoodDailyWater => 'Wypijesz dziennie';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    String _temp0 = intl.Intl.pluralLogic(
      glasses,
      locale: localeName,
      other: '$glasses szklanek wody',
      few: '$glasses szklanki wody',
      one: '$glasses szklanka wody',
    );
    return '$calories kcal · $protein g białka · $_temp0';
  }

  @override
  String get settingSupplementLookNote =>
      'Stuknij rysunek, żeby wybrać kształt i kolor.';

  @override
  String get settingSupplementAdd => 'Dodaj suplement';

  @override
  String get settingSupplementNew => 'Nowy suplement';

  @override
  String get settingSupplementName => 'Nazwa suplementu';

  @override
  String get settingName => 'Nazwa';

  @override
  String get settingSupplementDose => 'Dawka';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'Dawka: $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'Usuń: $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'Wygląd: $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'Wygląd: $name – $shape, $color';
  }

  @override
  String get settingSupplementShape => 'Kształt';

  @override
  String get settingSupplementColor => 'Kolor';

  @override
  String get commonDone => 'Gotowe';

  @override
  String get settingSupplementReminder => 'Przypomnienie';

  @override
  String get settingSupplementReminderAdd => 'Dodaj przypomnienie';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'Dodaj przypomnienie: $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'Przypomnienie: $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'Usuń przypomnienie: $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'Ten tydzień, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'Następny tydzień zacznie się od tych samych ustawień.';

  @override
  String get settingTrainingCount => 'Liczba treningów';

  @override
  String get settingTrainingCountHint =>
      'Nie mniej niż treningów ustawionych na dni';

  @override
  String get settingTrainingCountLabel => 'Liczba treningów w tygodniu';

  @override
  String get settingTrainingTimes => 'Godziny';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'Godzina, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treningów',
      few: '$count treningi',
      one: '$count trening',
    );
    return '$_temp0';
  }

  @override
  String get settingTrainingNoDays => 'bez dni treningowych';

  @override
  String get settingPlanFocus => 'Partie mięśni';

  @override
  String get settingPlanFocusHint => 'np. Nogi, plecy';

  @override
  String get commonExercises => 'Ćwiczenia';

  @override
  String get settingPlanExerciseOrder =>
      'Kolejność tutaj to kolejność na ekranie treningu.';

  @override
  String get settingPlanExerciseAdd => 'Dodaj ćwiczenie';

  @override
  String commonExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ćwiczeń',
      few: '$count ćwiczenia',
      one: '$count ćwiczenie',
    );
    return '$_temp0';
  }

  @override
  String get commonNoExercises => 'bez ćwiczeń';

  @override
  String get settingPlanExerciseRemove => 'Usunąć ćwiczenie?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'Ćwiczenie zniknie z planu $plan.';
  }

  @override
  String get commonPhotosLoadFailed => 'Nie udało się wczytać zdjęć z galerii.';

  @override
  String get settingPlanNewExercise => 'Nowe ćwiczenie';

  @override
  String get settingPlanExerciseUnnamed => 'Bez nazwy';

  @override
  String get settingPlanExerciseHasInstructions => 'ma opis';

  @override
  String get settingPlanExerciseHasVideo => 'ma film';

  @override
  String get settingPlanExerciseName => 'Nazwa ćwiczenia';

  @override
  String get settingPlanSets => 'Serie';

  @override
  String settingPlanSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serii',
      few: '$count serie',
      one: '$count seria',
    );
    return '$_temp0 × $reps';
  }

  @override
  String get commonReps => 'Powtórzenia';

  @override
  String get settingPlanRepsPerSet => 'Powtórzenia w serii';

  @override
  String get settingPlanRepsHint => 'np. 8–10';

  @override
  String get settingPlanRest => 'Przerwa między seriami';

  @override
  String get settingPlanInstructionsLabel =>
      'Jak wykonać – każdy krok w osobnej linii';

  @override
  String get commonExerciseInstructions => 'Jak wykonać';

  @override
  String get settingPlanInstructionsHint =>
      'Np. Usiądź głęboko, plecy przy oparciu.\nWypychaj całymi stopami.';

  @override
  String get settingPlanVideo => 'Film (link)';

  @override
  String get settingPlanVideoLink => 'Link do filmu';

  @override
  String get settingPlanMoveUp => 'Wyżej';

  @override
  String get settingPlanMoveDown => 'Niżej';

  @override
  String settingPlanPhotoCount(int count, int max) {
    return 'Zdjęcia ($count z $max)';
  }

  @override
  String commonPhotoNumber(int number) {
    return 'Zdjęcie $number';
  }

  @override
  String settingPlanPhotoWithCaption(int number, String caption) {
    return 'Zdjęcie $number: $caption';
  }

  @override
  String settingPlanPhotoReplaceLabel(String photo) {
    return 'Zmień $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'Usuń $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'Podpis zdjęcia $number';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'Dodaj zdjęcia: $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'Podpis';

  @override
  String get settingKpiPlan => 'Plan';

  @override
  String get settingKpiPlanNote =>
      'Od tego dnia strona KPI liczy 12 tygodni planu i podsumowania po tygodniu 4, 8 i 12.';

  @override
  String get settingKpiPlanStart => 'Start planu';

  @override
  String get settingKpiPlanStartHint => 'dzień pierwszych pomiarów';

  @override
  String get commonWeight => 'Waga';

  @override
  String settingKpiWeightNote(int weeks, String steady, String loss) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks tygodni',
      one: 'tygodnia',
    );
    return 'Cel: stała waga albo lekki spadek. Średnią z tygodnia porównuje się ze średnią sprzed $_temp0. Zmiana do ± $steady kg to waga stała, spadek do $loss kg – lekki spadek, większy – „za szybko”, wzrost o ponad $steady kg – „wzrost”.';
  }

  @override
  String get settingKpiSteadyWeight => 'Stała waga';

  @override
  String get settingKpiSteadyWeightHint => 'średnia zmienia się najwyżej o ±';

  @override
  String get settingKpiSlightLoss => 'Lekki spadek';

  @override
  String get settingKpiSlightLossHint => 'średnia spada najwyżej o';

  @override
  String get settingKpiPeriod => 'Okres';

  @override
  String get settingKpiWeightPeriod => 'Okres porównania wagi';

  @override
  String get settingKpiWeighDays => 'Dni ważenia';

  @override
  String get settingKpiWeighDaysNote =>
      'Przewodnik: 3–4 razy w tygodniu, w stałe dni. Kafelek przypomina w te dni.';

  @override
  String get settingKpiWaist => 'Obwód w pasie';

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
      other: '$weeks tygodni',
      few: '$weeks tygodnie',
      one: '$weeks tydzień',
    );
    return 'Cel: spadek o $minimum–$maximum cm w $_temp0. Mniej to „za wolno”, więcej – „za szybko”. Zmiana mniejsza niż $threshold cm to brak zmiany.';
  }

  @override
  String get settingKpiWaistPeriod => 'Okres porównania talii';

  @override
  String get settingKpiLossMinimum => 'Spadek co najmniej';

  @override
  String get settingKpiLossMaximum => 'Spadek co najwyżej';

  @override
  String get settingKpiMeasureEvery => 'Pomiar co';

  @override
  String get settingKpiMeasurementReminder => 'kafelek przypomni o kolejnym';

  @override
  String get settingKpiWaistEvery => 'Pomiar talii co';

  @override
  String get settingKpiCircumferences => 'Ramię, klatka i udo';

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
      other: '$weeks tygodni',
      few: '$weeks tygodnie',
      one: '$weeks tydzień',
    );
    return 'Cel: bez spadku, najlepiej +$minimum–$maximum cm w $_temp0. Ostatni pomiar porównuje się z tym sprzed wybranego okresu (dopóki historia jest krótsza – z pierwszym). Zmiana mniejsza niż $threshold cm to brak zmiany.';
  }

  @override
  String get settingKpiGainMinimum => 'Wzrost najlepiej od';

  @override
  String get settingKpiGainMaximum => 'Wzrost najlepiej do';

  @override
  String get settingKpiCircumferencesPeriod => 'Okres porównania obwodów';

  @override
  String get settingKpiCircumferencesEvery => 'Pomiar obwodów co';

  @override
  String get commonProgressPhotos => 'Zdjęcia sylwetki';

  @override
  String get settingKpiProgressPhotosNote =>
      'Domyślnie wyłączone: zdjęcia w pełnym widoku KPI są zasłonięte, dopóki ich nie odsłonisz.';

  @override
  String get settingKpiShowPhotos => 'Pokazuj poprzednie zdjęcia';

  @override
  String get settingKpiPhotosEvery => 'Zdjęcia co';

  @override
  String settingKpiWeeks(int count) {
    return '$count tyg.';
  }

  @override
  String settingKpiDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni',
      one: '$count dzień',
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
    return 'Waga od −$loss do +$steady kg / $weightPeriod · talia −$waistMin–$waistMax cm / $waistPeriod · obwody bez spadku';
  }

  @override
  String get settingLanguageTitle => 'Język';

  @override
  String get settingLanguageSystem => 'Język systemu';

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
      'Gdy aplikacja nie ma języka telefonu, jest po angielsku.';

  @override
  String get settingAccountTitle => 'Konto';

  @override
  String get settingAccountNote =>
      'Kopia danych na serwerze i te same dane na każdym Twoim urządzeniu.';

  @override
  String get settingAccountSignInRow => 'Zaloguj się';

  @override
  String get settingAccountSignedOut => 'Nie zalogowano';

  @override
  String get settingAccountSignedIn => 'Zalogowano';

  @override
  String get settingAccountSignOutNote =>
      'Po wylogowaniu dane zostają na tym telefonie.';

  @override
  String get settingAccountSignOut => 'Wyloguj';

  @override
  String get settingAccountSignOutFailed => 'Nie udało się wylogować.';

  @override
  String get settingAccountEmailNote =>
      'Na ten adres przyjdzie kod do logowania, bez hasła. Pierwsze logowanie zakłada konto. Konto trzyma kopię Twoich danych i przenosi je między urządzeniami.';

  @override
  String get settingAccountEmail => 'E-mail';

  @override
  String get settingAccountEmailField => 'Adres e-mail';

  @override
  String get settingAccountEmailPlaceholder => 'ty@example.com';

  @override
  String get settingAccountSending => 'Wysyłam…';

  @override
  String get settingAccountSendCode => 'Wyślij kod';

  @override
  String get settingAccountEnterEmail => 'Wpisz swój adres e-mail.';

  @override
  String settingAccountCodeSent(String email) {
    return 'Kod wysłaliśmy na adres $email.';
  }

  @override
  String get settingAccountCode => 'Kod z e-maila';

  @override
  String get settingAccountEnterCode => 'Wpisz kod z e-maila.';

  @override
  String get settingAccountSigningIn => 'Loguję…';

  @override
  String get settingAccountSignIn => 'Zaloguj';

  @override
  String get settingAccountChangeEmail => 'Zmień adres';

  @override
  String get settingSignInCodeInvalid => 'Kod jest błędny albo już wygasł.';

  @override
  String get settingSignInEmailInvalid =>
      'Ten adres e-mail nie wygląda na poprawny.';

  @override
  String get settingSignInTooManyAttempts =>
      'Za dużo prób. Spróbuj ponownie za kilka minut.';

  @override
  String get settingSignInOffline => 'Brak połączenia z internetem.';

  @override
  String get settingSignInFailed => 'Nie udało się. Spróbuj ponownie.';

  @override
  String get settingSyncTitle => 'Synchronizacja';

  @override
  String get settingSyncNote =>
      'Dane są zapisane na telefonie. Na konto trafiają, gdy jest internet, i stamtąd na inne Twoje urządzenia. Zdjęcia zostają na razie tylko na telefonie.';

  @override
  String get settingSyncState => 'Stan';

  @override
  String get settingSyncNow => 'Synchronizuj teraz';

  @override
  String get settingSyncRunning => 'Synchronizuję…';

  @override
  String get settingSyncNever => 'Jeszcze nie zsynchronizowano';

  @override
  String settingSyncDone(String moment) {
    return 'Zsynchronizowano $moment';
  }

  @override
  String settingSyncLast(String moment) {
    return 'Ostatnio $moment';
  }

  @override
  String get settingSyncOffline => 'Brak połączenia, zmiany czekają';

  @override
  String get settingSyncSessionExpired => 'Sesja wygasła. Zaloguj się ponownie';

  @override
  String get settingSyncFailed => 'Nie udało się zsynchronizować';

  @override
  String settingSyncProblemWithLast(String problem, String last) {
    return '$problem. $last';
  }

  @override
  String settingSyncTodayAt(String time) {
    return 'dziś o $time';
  }

  @override
  String settingSyncYesterdayAt(String time) {
    return 'wczoraj o $time';
  }

  @override
  String settingSyncDateAt(String date, String time) {
    return '$date o $time';
  }

  @override
  String get settingDeveloperTitle => 'Tryb deweloperski';

  @override
  String get settingDeveloperRow => 'Deweloper';

  @override
  String get settingDeveloperRowValue => 'Narzędzia do sprawdzania aplikacji';

  @override
  String get settingDeveloperDialogTitle =>
      'Czy chcesz uruchomić tryb deweloperski?';

  @override
  String get settingDeveloperDialogBody =>
      'W Profilu pojawi się „Deweloper”: narzędzia do sprawdzania aplikacji. Tryb wyłączy się po jej ponownym uruchomieniu.';

  @override
  String get settingDeveloperDialogConfirm => 'Uruchom';

  @override
  String get developerTitle => 'Deweloper';

  @override
  String get developerActionFailed => 'Nie udało się. Szczegóły w logach.';

  @override
  String get developerIslandTitle => 'Dynamic Island';

  @override
  String get developerIslandNote =>
      'Odliczanie przerwy na ekranie blokady i w Dynamic Island, bez treningu, z dźwiękiem na koniec. Działa na iPhonie z iOS 16.2 lub nowszym.';

  @override
  String get developerShowRest => 'Pokaż przerwę';

  @override
  String developerShowRestValue(String time) {
    return 'Odliczanie od $time';
  }

  @override
  String developerRestStarted(String time) {
    return 'Przerwa $time ruszyła. Wyjdź z aplikacji, by ją zobaczyć.';
  }

  @override
  String get developerEndRest => 'Zakończ przerwę';

  @override
  String get developerEndRestValue => 'Zdejmuje odliczanie i powiadomienie';

  @override
  String get developerRestEnded => 'Odliczanie zakończone.';

  @override
  String get developerSampleExercise => 'Suwnica';

  @override
  String get trainingStartTitle => 'Trening siłowy';

  @override
  String get trainingWorkoutLoadFailed => 'Nie udało się wczytać treningu.';

  @override
  String get trainingStartResume => 'Wznów trening';

  @override
  String get trainingStartBegin => 'Rozpocznij trening';

  @override
  String get trainingStartNothingPlanned =>
      'Dziś nie masz zaplanowanego treningu.';

  @override
  String trainingStartStartedAt(String time) {
    return 'Rozpoczęty o $time';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return 'Ukończony o $time';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return 'Ukończony o $time · $duration';
  }

  @override
  String get trainingStartFinished => 'Ukończony';

  @override
  String trainingStartPlannedAt(String time) {
    return 'Zaplanowany na dziś o $time';
  }

  @override
  String get trainingStartPlanned => 'Zaplanowany na dziś';

  @override
  String get trainingWeekTitle => 'Plan na ten tydzień';

  @override
  String get trainingWeekLoadFailed => 'Nie udało się wczytać planu tygodnia.';

  @override
  String get trainingWeekRackLabel => 'Treningi w tym tygodniu';

  @override
  String get trainingWeekMoveToDay => 'Przenieś odważnik nad wybrany dzień.';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'Przenieś odważnik nad wybrany dzień albo odstaw go na matę.';

  @override
  String get trainingWeekDropOnMat => 'Upuść, żeby odstawić trening na matę.';

  @override
  String get trainingWeekDayActive => 'Tego dnia trwa trening.';

  @override
  String get trainingWeekDayOccupied => 'W tym dniu już jest trening.';

  @override
  String get trainingWeekSwapDays => 'Upuść, żeby zamienić treningi miejscami.';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    String _temp0 = intl.Intl.selectLogic(weekday, {
      'weekday3': 'środę',
      'weekday6': 'sobotę',
      'weekday7': 'niedzielę',
      'other': '$day',
    });
    return 'Upuść, żeby ustawić trening na $_temp0.';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day: wybierz status treningu.';
  }

  @override
  String get trainingWeekScheduleHint =>
      'Przenieś odważnik z maty na dzień, w którym chcesz trenować. Stuknij ustawiony, żeby zmienić jego status.';

  @override
  String get trainingWeekRescheduleHint =>
      'Przeciągnij odważnik, żeby zmienić dzień treningu. Stuknij go, żeby zmienić status.';

  @override
  String get trainingWeekAllScheduled => 'Wszystkie treningi są ustawione';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, dziś, $status';
  }

  @override
  String get trainingWeekBellSpare => 'trening do ustawienia';

  @override
  String get trainingWeekBellPlanned => 'trening w planie';

  @override
  String get trainingWeekBellTodo => 'trening do zrobienia';

  @override
  String get trainingWeekBellActive => 'trening trwa';

  @override
  String get trainingWeekBellDone => 'trening zrobiony';

  @override
  String get trainingWeekBellMissed => 'trening opuszczony';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'Status treningu, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'W planie';

  @override
  String get trainingWeekStatusDone => 'Zrobiony';

  @override
  String get trainingWeekStatusMissed => 'Opuszczony';

  @override
  String get trainingChoiceTitle => 'Który trening dziś robisz?';

  @override
  String get trainingChoiceLastWorkout => 'Ostatni trening';

  @override
  String get trainingChoiceToday => 'dziś';

  @override
  String get trainingChoiceYesterday => 'wczoraj';

  @override
  String trainingChoiceDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni temu',
      one: '$count dzień temu',
    );
    return '$_temp0';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'ostatnio $date';
  }

  @override
  String get trainingSessionFinish => 'Zakończ trening';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return 'Ćwiczenie $number z $count';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serii',
      few: '$count serie',
      one: '$count seria',
    );
    return '$_temp0 × $reps powt.';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'Ten plan nie ma jeszcze ćwiczeń. Dodasz je w Profilu → $plan.';
  }

  @override
  String get trainingGalleryMachinePhoto => 'Zdjęcie maszyny';

  @override
  String trainingGalleryPhotos(String name) {
    return 'Zdjęcia: $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'Zdjęcia i film: $name';
  }

  @override
  String trainingGalleryPhotoLabel(String name, String caption) {
    return '$name: $caption';
  }

  @override
  String trainingGalleryShowPhoto(int number, String caption) {
    return 'Pokaż zdjęcie $number: $caption';
  }

  @override
  String get trainingGalleryShowVideo => 'Pokaż film';

  @override
  String get trainingGalleryOpenFailed => 'Nie udało się otworzyć filmu.';

  @override
  String get trainingGalleryOpenVideo => 'Otwórz film: jak wykonać';

  @override
  String get trainingGalleryVideoTitle => 'Film: jak wykonać';

  @override
  String get trainingGalleryYouTube => 'Otwórz na YouTube';

  @override
  String trainingSessionExerciseName(int number, String name) {
    return '$number. $name';
  }

  @override
  String trainingSessionExerciseProgress(int done, int count) {
    return '$done/$count serii';
  }

  @override
  String trainingSessionSetsCompleted(int done, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serii',
      one: '$count serii',
    );
    return '$done z $_temp0';
  }

  @override
  String get trainingSessionCompletedLabel => 'zrobione';

  @override
  String get trainingFinishTitle => 'Zakończyć trening?';

  @override
  String trainingFinishMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Masz jeszcze $count serii do zrobienia.',
      few: 'Masz jeszcze $count serie do zrobienia.',
      one: 'Masz jeszcze $count serię do zrobienia.',
    );
    return '$_temp0 Zapisane wyniki zostaną.';
  }

  @override
  String get trainingFinishContinue => 'Ćwiczę dalej';

  @override
  String get trainingFinishConfirm => 'Zakończ';

  @override
  String get trainingHistoryTitle => 'Poprzednie treningi';

  @override
  String get trainingHistoryUnits => 'kg × powtórzenia';

  @override
  String get trainingHistoryDate => 'Data';

  @override
  String trainingSessionSet(int number) {
    return 'Seria $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$set z $count';
  }

  @override
  String trainingManualTitle(int number) {
    return 'Seria $number – wprowadź ręcznie';
  }

  @override
  String get trainingManualWeight => 'Ciężar';

  @override
  String get trainingSessionRepsUnit => 'powt.';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'Ostatnio: $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'Wprowadź ręcznie';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'ostatnio $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set: jak było?';
  }

  @override
  String get trainingRatingEasy => 'Prosta';

  @override
  String get trainingRatingRight => 'Odpowiednia';

  @override
  String get trainingRatingHard => 'Za ciężka';

  @override
  String get trainingRestTitle => 'Przerwa';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return '$rest przed serią $number';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return 'Zostało $time';
  }

  @override
  String trainingRestShorten(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Skróć o $seconds sekund',
      few: 'Skróć o $seconds sekundy',
      one: 'Skróć o $seconds sekundę',
    );
    return '$_temp0';
  }

  @override
  String trainingRestExtend(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Wydłuż o $seconds sekund',
      few: 'Wydłuż o $seconds sekundy',
      one: 'Wydłuż o $seconds sekundę',
    );
    return '$_temp0';
  }

  @override
  String get trainingRestSkip => 'Pomiń';

  @override
  String get trainingRestCompleted => 'zrobiona';

  @override
  String trainingWheelWeight(int number) {
    return 'Seria $number: ciężar';
  }

  @override
  String trainingWheelReps(int number) {
    return 'Seria $number: powtórzenia';
  }

  @override
  String get trainingSessionProgress => 'Przebieg ćwiczenia';

  @override
  String get trainingSessionAllExercisesDone => 'Wszystkie ćwiczenia zrobione';

  @override
  String get trainingSessionExerciseDone => 'Ćwiczenie zrobione';

  @override
  String trainingSessionNextExercise(String name) {
    return 'Dalej: $name';
  }

  @override
  String get trainingSessionNext => 'Dalej';

  @override
  String get trainingSessionNow => 'Teraz';

  @override
  String get trainingSessionToday => 'Dzisiaj';

  @override
  String get kpiMeasurementsTitle => 'Następne pomiary';

  @override
  String get kpiMeasurementsChoice => 'Co mierzysz?';

  @override
  String get kpiMeasurementsWaist => 'Obwód w pasie';

  @override
  String get kpiMeasurementsCircumferences => 'Ramię, klatka, udo';

  @override
  String get kpiMeasurementsSummary => 'Podsumowanie';

  @override
  String get kpiMeasurementsWeightToday => 'Waga – dziś';

  @override
  String get kpiMeasurementsWaistToday => 'Obwód w pasie – dziś';

  @override
  String get kpiMeasurementsCircumferencesToday => 'Ramię, klatka, udo – dziś';

  @override
  String kpiMeasurementsPrevious(String amount, String date) {
    return 'Ostatnio: $amount ($date)';
  }

  @override
  String get kpiMeasurementsOptional =>
      'Wpisz te, które dziś mierzysz – puste pola się pomija.';

  @override
  String get kpiMeasurementsPreviousHint => 'Szare liczby to ostatnie pomiary.';

  @override
  String get kpiMeasurementsLoadFailed => 'Nie udało się wczytać pomiarów.';

  @override
  String get kpiMeasurementsSaveFailed =>
      'Nie udało się zapisać pomiaru. Spróbuj ponownie.';

  @override
  String get kpiMeasurementsOverdue => 'zaległe';

  @override
  String get kpiMeasurementsToday => 'dziś';

  @override
  String kpiMeasurementsDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'za $days dni',
      one: 'za $days dzień',
    );
    return '$_temp0';
  }

  @override
  String get kpiMeasurementsNoneScheduled => 'Nic nie jest zaplanowane.';

  @override
  String get kpiMeasurementsAdd => 'Dodaj pomiar';

  @override
  String kpiMeasurementFieldLabel(String name, String unit) {
    return '$name, $unit';
  }

  @override
  String get kpiBodyTitle => 'Ciało';

  @override
  String get kpiBodyNow => 'teraz';

  @override
  String get kpiBodyFirstMeasurement => 'pierwszy pomiar';

  @override
  String kpiBodyStartDate(String date) {
    return 'start $date';
  }

  @override
  String get kpiBodyAtStart => 'na starcie';

  @override
  String get kpiBodyWeight => 'Masa ciała';

  @override
  String get kpiBodyNoMeasurement => 'brak pomiaru';

  @override
  String kpiBodyBaseline(String label, String amount) {
    return '$label $amount';
  }

  @override
  String get kpiBodyWaist => 'Pas';

  @override
  String get kpiBodyArm => 'Ramię';

  @override
  String get kpiBodyChest => 'Klatka';

  @override
  String get kpiBodyThigh => 'Udo';

  @override
  String get kpiOverviewTitle => 'Pełny widok KPI';

  @override
  String get kpiOverviewSubtitle => 'Wszystkie wskaźniki na jednej stronie';

  @override
  String get kpiOverviewSetStart =>
      'Ustaw start planu w Profilu, w ustawieniach KPI';

  @override
  String kpiOverviewStartsOn(String date) {
    return 'Plan zaczyna się $date';
  }

  @override
  String kpiOverviewPlanComplete(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks tygodni planu za Tobą',
      few: '$weeks tygodnie planu za Tobą',
      one: '$weeks tydzień planu za Tobą',
    );
    return '$_temp0';
  }

  @override
  String kpiOverviewPlanWeek(int week, int total) {
    return 'Tydzień $week z $total';
  }

  @override
  String get kpiOverviewMeasurement => 'Pomiar';

  @override
  String get kpiOverviewLoadFailed => 'Nie udało się wczytać danych KPI.';

  @override
  String get kpiTrainingProgressTitle => 'Progres na treningach';

  @override
  String kpiTrainingProgressLegend(int percent) {
    return 'Zielony: lepiej niż ostatnio w co najmniej $percent% ćwiczeń';
  }

  @override
  String get kpiTrainingProgressLoadFailed =>
      'Nie udało się wczytać treningów.';

  @override
  String get kpiTrainingSkipped => 'trening opuszczony';

  @override
  String get kpiTrainingFirst => 'pierwszy trening – dobry start';

  @override
  String kpiTrainingImproved(int better, int total) {
    return 'progres – lepiej w $better z $total ćwiczeń';
  }

  @override
  String kpiTrainingNotImproved(int better, int total) {
    return 'bez progresu – lepiej w $better z $total ćwiczeń';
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
  String get kpiTrainingExtra => 'Trening ekstra';

  @override
  String kpiTrainingExtraPlan(String plan) {
    return '$plan, ekstra';
  }

  @override
  String get kpiTrainingProgressEmpty =>
      'Po pierwszym treningu pojawi się tu jego kamyk.';

  @override
  String kpiChartSemanticLabel(String name) {
    return '$name: wykres';
  }

  @override
  String get kpiChartAwaitingMeasurement =>
      'Po pierwszym pomiarze pojawi się tu wykres.';

  @override
  String get kpiNoMeasurements => 'Brak pomiarów';

  @override
  String kpiWeightLatest(String amount, String date) {
    return 'Ostatni pomiar: $amount, $date';
  }

  @override
  String get kpiReferenceMeasurement => 'pomiar odniesienia';

  @override
  String kpiWeightChangeSince(String amount, String date) {
    return '$amount od $date';
  }

  @override
  String kpiWeightPoint(String date, String amount) {
    return '$date: $amount';
  }

  @override
  String get kpiCircumferencesTitle => 'Obwody';

  @override
  String kpiCircumferencesLatest(String date) {
    return 'Zmiana od pomiaru odniesienia · ostatni pomiar $date';
  }

  @override
  String get kpiCircumferencesReference => 'odniesienie';

  @override
  String get kpiCircumferencesChart => 'Zmiana obwodów';

  @override
  String kpiCircumferencesReading(String part, String amount, String change) {
    return '$part $amount, $change';
  }

  @override
  String get kpiCircumferencesWaistLimits => 'granice dla pasa';

  @override
  String get kpiCircumferencesOtherLimits =>
      'granice dla ramienia, klatki i uda';

  @override
  String get kpiPhotosAddFailed => 'Nie udało się dodać zdjęć.';

  @override
  String get kpiPhotosDeleteFailed => 'Nie udało się usunąć zdjęcia.';

  @override
  String get kpiPhotosDeleteTitle => 'Usunąć zdjęcie?';

  @override
  String get kpiPhotosDeleteMessage => 'Zdjęcia nie da się potem przywrócić.';

  @override
  String get commonClose => 'Zamknij';

  @override
  String get kpiPhotosTab => 'Zdjęcia';

  @override
  String get kpiPhotosDaily => 'Codziennie';

  @override
  String kpiPhotosEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Co $days dni',
      one: 'Co $days dzień',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Co $weeks tygodni',
      few: 'Co $weeks tygodnie',
      one: 'Co tydzień',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosCount(int photos, int sessions) {
    String _temp0 = intl.Intl.pluralLogic(
      photos,
      locale: localeName,
      other: '$photos zdjęć',
      few: '$photos zdjęcia',
      one: '$photos zdjęcie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      sessions,
      locale: localeName,
      other: '$sessions sesji',
      one: '$sessions sesji',
    );
    return '$_temp0 z $_temp1';
  }

  @override
  String kpiPhotosFromDate(String date) {
    return 'Zdjęcie z $date';
  }

  @override
  String kpiPhotosLast(String date) {
    return 'ostatnie $date';
  }

  @override
  String get kpiPhotosEmpty => 'Po pierwszych zdjęciach pojawi się tu galeria.';

  @override
  String get kpiPhotosStart => 'Start';

  @override
  String get kpiPhotosNow => 'Teraz';

  @override
  String get kpiPhotosAllSessions => 'Wszystkie sesje';

  @override
  String get kpiPhotosHide => 'Ukryj';

  @override
  String kpiPhotosComparisonLabel(String side, int number, String date) {
    return '$side: zdjęcie $number z $date';
  }

  @override
  String get kpiPhotosBeforePlan => 'przed planem';

  @override
  String kpiPhotosPlanWeek(int week) {
    return 'tydzień $week';
  }

  @override
  String get kpiPhotosOlder => 'Starsze zdjęcia';

  @override
  String get kpiPhotosNewer => 'Nowsze zdjęcia';

  @override
  String kpiPhotosDateLabel(int number, String date) {
    return 'Zdjęcie $number z $date';
  }

  @override
  String kpiPhotosHiddenLabel(String note) {
    return 'Zdjęcia są ukryte ($note). Przesuń w lewo, aby je pokazać.';
  }

  @override
  String get kpiPhotosRelease => 'Puść';

  @override
  String get kpiPhotosKeepSliding => 'Dalej';

  @override
  String get kpiPhotosSlideLeft => 'Przesuń w lewo, aby pokazać';

  @override
  String get kpiStrengthTitle => 'Siła';

  @override
  String get kpiStrengthTable => 'Tabela';

  @override
  String get kpiStrengthChart => 'Wykres';

  @override
  String get kpiStrengthTableNote => 'Wszystkie serie, od najnowszego treningu';

  @override
  String get kpiStrengthChartNote =>
      'Najwyższy ciężar na treningu i powtórzenia z nim';

  @override
  String get kpiStrengthEmpty => 'Po pierwszym treningu pojawią się tu wyniki.';

  @override
  String get kpiStrengthView => 'Widok';

  @override
  String get kpiStrengthBothPlans => 'Oba';

  @override
  String get kpiStrengthChartHint =>
      'Dotknij ćwiczenia, aby wyróżnić jego linię i zobaczyć powtórzenia. Przesuń palcem po wykresie, aby odczytać trening.';

  @override
  String get kpiStrengthChartLabel => 'Najwyższy ciężar na treningach';

  @override
  String kpiStrengthChartReading(String date, String plans, String results) {
    return '$date, $plans: $results';
  }

  @override
  String get kpiStrengthHigherWeight =>
      'ciężar wyższy niż na poprzednim treningu';

  @override
  String get kpiStrengthExercise => 'Ćwiczenie';

  @override
  String get kpiStrengthMissingResult => 'brak';

  @override
  String kpiStrengthImprovedResult(String results) {
    return 'więcej niż poprzednio: $results';
  }

  @override
  String get commonHourUnit => 'h';

  @override
  String get commonMinuteUnit => 'min';

  @override
  String homeAreaState(String name, String status) {
    return '$name: $status';
  }

  @override
  String get trainingRestChannelName => 'Koniec przerwy';

  @override
  String get trainingRestChannelDescription =>
      'Gdy przerwa między seriami skończy się, kiedy aplikacja jest w tle.';

  @override
  String get trainingRestNotificationTitle => 'Koniec przerwy';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'Czas na serię $set: $exercise.';
  }

  @override
  String trainingCountdownTitle(String exercise) {
    return 'Przerwa · $exercise';
  }

  @override
  String get trainingCountdownOver => 'Koniec przerwy';

  @override
  String get trainingCountdownNow => 'Teraz';

  @override
  String get trainingCountdownNext => 'Dalej';

  @override
  String trainingCountdownSet(int number) {
    return 'Seria $number';
  }

  @override
  String trainingCountdownSetNow(int number) {
    return 'Czas na serię $number';
  }

  @override
  String trainingCountdownTrackLabel(int number, int count) {
    return 'Przerwa przed serią $number z $count';
  }

  @override
  String trainingCountdownTrackOverLabel(int number, int count) {
    return 'Czas na serię $number z $count';
  }

  @override
  String get demoFrameAbout =>
      'Aplikacja na telefon, która pomaga osiągać wyniki na siłowni. Dzień po dniu prowadzi trening, sen, jedzenie i pomiary ciała.';

  @override
  String get demoFrameNote =>
      'To wersja demo z przykładowymi danymi. Wszystko, co zmienisz, zostaje tylko w tej przeglądarce.';

  @override
  String get demoFramePhoneTitle => 'Telefon';

  @override
  String get demoFrameLanguageTitle => 'Język';

  @override
  String get demoFrameCodeLink => 'Kod na GitHubie';
}
