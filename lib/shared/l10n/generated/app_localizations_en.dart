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

  @override
  String get homeGreeting => 'Hello';

  @override
  String get homeProfileButton => 'Your profile';

  @override
  String get homeAreasLabel => 'Areas of the day';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed goals',
      one: '$needed goal',
    );
    return '$day: $met of $_temp0';
  }

  @override
  String get homeDayEnded => 'This day is over, and its result is settled.';

  @override
  String get homeBackToToday => 'Back to today';

  @override
  String get homePebbleNothingNeeded => 'Nothing needs doing';

  @override
  String get homePebbleNothingToDo => 'Nothing to do';

  @override
  String get homePebbleNeedsAction => 'Needs action';

  @override
  String get homePebbleInProgress => 'In progress';

  @override
  String get homePebbleJustDone => 'Just done';

  @override
  String get homePebbleDone => 'Done';

  @override
  String get homePebblePostponed => 'Postponed';

  @override
  String get homePebbleMissed => 'Missed';

  @override
  String get settingLanguageTitle => 'Language';

  @override
  String get settingLanguageSystem => 'System language';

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
      'If the app does not have the phone\'s language, it is in English.';

  @override
  String get trainingRestChannelName => 'End of rest';

  @override
  String get trainingRestChannelDescription =>
      'When a rest between sets ends while the app is in the background.';

  @override
  String get trainingRestNotificationTitle => 'Rest is over';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'Time for set $set: $exercise.';
  }
}
