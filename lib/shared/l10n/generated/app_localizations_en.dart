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
  String get commonSave => 'Save';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonRemove => 'Delete';

  @override
  String get commonChoose => 'Choose';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonSettingsLoadFailed => 'The settings could not be loaded.';

  @override
  String get commonChangeSaveFailed => 'The change could not be saved.';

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
  String get sleepNightsLoadFailed => 'The nights could not be loaded.';

  @override
  String sleepNightTitle(String days) {
    return 'Night $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return 'wake-up on $date';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return 'wake-up on $date, current night';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'Falling asleep';

  @override
  String get sleepNightEntryWokeLabel => 'Waking up';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'planned $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'Without a wake-up time the night goes on. You end it with the “$button” button.';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return '$duration in total, $percent% of the goal.';
  }

  @override
  String get sleepNightEntryWakeMissing => 'Enter the wake-up time.';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'Waking up must come after falling asleep.';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'That makes over $duration of sleep. Check both times.';
  }

  @override
  String get sleepNightEntryWakeAhead => 'Waking up cannot be later than now.';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'Saved falling asleep at $time';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'Saved night $days: $duration';
  }

  @override
  String get sleepNoTime => 'not set';

  @override
  String get sleepNoEntry => 'no entry';

  @override
  String get sleepTypeInHint => 'Type it in by hand.';

  @override
  String sleepNightTileGoal(String duration) {
    return 'goal: $duration of sleep';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'Sleep time starts counting at $time.';
  }

  @override
  String get sleepNightTileSleepingCaption => 'You have been asleep this long.';

  @override
  String sleepNightTileGoalReached(String duration) {
    return 'Goal of $duration reached.';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'Go to bed now and you will have slept enough by $time.';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'This night has no entry yet. Tap a time to enter it.';

  @override
  String get sleepNightTileBedButton => 'Going to sleep';

  @override
  String get sleepNightTileWakeButton => 'Getting up';

  @override
  String get sleepNightTileRatingQuestion => 'How did you sleep?';

  @override
  String get sleepRatingBad => 'Badly';

  @override
  String get sleepRatingNormal => 'Okay';

  @override
  String get sleepRatingGood => 'Well';

  @override
  String get sleepNightTileAsleepLabel => 'asleep';

  @override
  String get sleepNightTileWokeLabel => 'wake-up';

  @override
  String get sleepNightTilePlannedLabel => 'planned';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'Time of falling asleep: $time.';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'Wake-up time: $time.';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'Planned wake-up time: $time.';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'Fall asleep first.';

  @override
  String sleepNightTileCountdown(String time) {
    return 'asleep in $time';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'You will fall asleep in $minutes min';
  }

  @override
  String get sleepNightTileSoonerButton =>
      'I will fall asleep sooner: 10 minutes less';

  @override
  String get sleepNightTileLaterButton =>
      'I will fall asleep later: 10 minutes more';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $count nights',
      one: 'Last night',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'average $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'goal $duration';
  }

  @override
  String get sleepRecentNightsChartLabel =>
      'Hours of sleep in the recent nights';

  @override
  String get sleepRecentNightsHint =>
      'Tap a column to enter or correct a night.';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night: $value.';
  }

  @override
  String foodGoalOf(String amount) {
    return 'of $amount';
  }

  @override
  String get foodNutritionTileTitle => 'Calories and macros';

  @override
  String get foodNutritionLoadFailed =>
      'The calories and macros could not be loaded.';

  @override
  String get foodCalories => 'Calories';

  @override
  String get foodCaloriesEatenLabel => 'Calories eaten';

  @override
  String foodCaloriesEaten(String amount) {
    return 'Calories eaten: $amount';
  }

  @override
  String get foodMacroProtein => 'Protein';

  @override
  String get foodMacroFat => 'Fat';

  @override
  String get foodMacroCarbs => 'Carbs';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, grams eaten';
  }

  @override
  String get foodNutritionMetButton => 'Goals met';

  @override
  String get foodNutritionGoalSet => 'Calories and macros set to the goal.';

  @override
  String get foodNutritionEditButton => 'Edit by hand';

  @override
  String get foodNutritionEditSubtitle => 'Eaten so far today';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'goal $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, goal $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return 'Enter a whole number up to $max';
  }

  @override
  String get foodSupplementsTileTitle => 'Supplements';

  @override
  String get foodSupplementsEmpty =>
      'You have no supplements. You can add them in Profile.';

  @override
  String get foodSupplementsLoadFailed =>
      'The supplements could not be loaded.';

  @override
  String foodSupplementsTakenOf(int count) {
    return 'of $count taken';
  }

  @override
  String foodSupplementsTaken(int done, int count) {
    return '$done of $count taken';
  }

  @override
  String get foodSupplementTaken => 'taken';

  @override
  String foodSupplementReminder(String time) {
    return 'reminder at $time';
  }

  @override
  String get foodWaterTileTitle => 'Water';

  @override
  String get foodWaterLoadFailed => 'The water could not be loaded.';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return 'Drunk $drunk of $goal';
  }

  @override
  String get foodWaterGlassesLabel => 'Glasses drunk';

  @override
  String foodWaterGlass(int number) {
    return 'Glass $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal glasses',
      one: '$goal glass',
    );
    return '$drunk of $_temp0';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return '$amount each';
  }

  @override
  String get foodWaterAddLabel => 'How much water to add';

  @override
  String get foodWaterLiters => 'Liters';

  @override
  String get foodWaterMilliliters => 'Milliliters';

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
