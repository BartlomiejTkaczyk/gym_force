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
