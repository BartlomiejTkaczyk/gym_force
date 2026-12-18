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
}
