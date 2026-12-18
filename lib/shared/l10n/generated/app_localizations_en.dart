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
  String get settingProfileTitle => 'Profile';

  @override
  String get settingProfileSubtitle => 'Your goals and training plans';

  @override
  String get settingProfileStartDate => 'Working on my goals since';

  @override
  String settingProfileStartNote(String status) {
    return 'Days before this date don’t count. Their status markers show “$status”.';
  }

  @override
  String get settingProfileGoalsTitle => 'Goals and settings';

  @override
  String get settingProfileGoalsNote =>
      'Changes appear immediately on Home and in your workout.';

  @override
  String get settingTrainingPlansTitle => 'Training plans';

  @override
  String get settingTrainingPlansNote =>
      'Exercises, sets, reps, instructions and videos.';

  @override
  String commonTrainingPlanName(String letter) {
    return 'Workout $letter';
  }

  @override
  String get settingImportPlans => 'Import from file';

  @override
  String get settingImportPlansNote => 'ZIP archive with plans A and B';

  @override
  String get settingImportOpenFailed => 'Could not open the file.';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Replace the plans?',
      one: 'Replace the plan?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first and $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return 'From the file: $names, with $exercises and $photos. The existing exercises in these plans will be removed along with their photos and recorded sets.';
  }

  @override
  String settingImportPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String get settingImportReplace => 'Replace';

  @override
  String settingImportSucceeded(String names) {
    return 'Imported: $names.';
  }

  @override
  String get settingImportFailed => 'Could not import the plans.';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, exercise $exercise';
  }

  @override
  String get settingImportFileLocation => 'File plans.json';

  @override
  String get settingImportNotArchive => 'This file is not a ZIP archive.';

  @override
  String get settingImportNoPlans =>
      'The archive does not contain a plans.json file.';

  @override
  String get settingImportUnknownFormat =>
      'The plans.json file does not contain training plans in a format this version of the app supports.';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location: “$field” is missing or invalid.';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location: photo “$file” is missing from the archive.';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location: “$file” is not a JPEG, PNG or WebP image or is larger than 5 MB.';
  }

  @override
  String get settingSleepGoal => 'Sleep goal';

  @override
  String get settingSleepLatency => 'Time to fall asleep';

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
    return '$goal of sleep · $latency to fall asleep';
  }

  @override
  String get settingFoodDailyGoals => 'Daily goals';

  @override
  String get settingFoodGlassesPerDay => 'Glasses per day';

  @override
  String get settingFoodGlassSize => 'Glass size';

  @override
  String get settingFoodDailyWater => 'Daily water goal';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    String _temp0 = intl.Intl.pluralLogic(
      glasses,
      locale: localeName,
      other: '$glasses glasses of water',
      one: '$glasses glass of water',
    );
    return '$calories kcal · $protein g protein · $_temp0';
  }

  @override
  String get settingSupplementLookNote =>
      'Tap the illustration to choose a shape and color.';

  @override
  String get settingSupplementAdd => 'Add supplement';

  @override
  String get settingSupplementNew => 'New supplement';

  @override
  String get settingSupplementName => 'Supplement name';

  @override
  String get settingName => 'Name';

  @override
  String get settingSupplementDose => 'Dose';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'Dose: $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'Remove: $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'Appearance: $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'Appearance: $name, $shape, $color';
  }

  @override
  String get settingSupplementShape => 'Shape';

  @override
  String get settingSupplementColor => 'Color';

  @override
  String get commonDone => 'Done';

  @override
  String get settingSupplementReminder => 'Reminder';

  @override
  String get settingSupplementReminderAdd => 'Add a reminder';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'Add a reminder: $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'Reminder: $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'Remove reminder: $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'This week, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'Next week starts with the same settings.';

  @override
  String get settingTrainingCount => 'Number of workouts';

  @override
  String get settingTrainingCountHint =>
      'At least as many as the selected days';

  @override
  String get settingTrainingCountLabel => 'Number of workouts per week';

  @override
  String get settingTrainingDays => 'Training days';

  @override
  String get settingTrainingTimes => 'Start times';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'Start time, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workouts',
      one: '$count workout',
    );
    return '$_temp0';
  }

  @override
  String get settingTrainingNoDays => 'no training days set';

  @override
  String get settingPlanFocus => 'Muscle groups';

  @override
  String get settingPlanFocusHint => 'e.g. legs, back';

  @override
  String get commonExercises => 'Exercises';

  @override
  String get settingPlanExerciseOrder =>
      'Exercises appear in this order on the workout screen.';

  @override
  String get settingPlanExerciseAdd => 'Add exercise';

  @override
  String commonExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '$count exercise',
    );
    return '$_temp0';
  }

  @override
  String get commonNoExercises => 'no exercises';

  @override
  String get settingPlanExerciseRemove => 'Delete exercise?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return 'Delete “$name”?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'The exercise will be removed from $plan.';
  }

  @override
  String get settingPlanGalleryLoadFailed =>
      'Could not load photos from the gallery.';

  @override
  String get settingPlanNewExercise => 'New exercise';

  @override
  String get settingPlanExerciseUnnamed => 'Unnamed';

  @override
  String get settingPlanExerciseHasInstructions => 'has instructions';

  @override
  String get settingPlanExerciseHasVideo => 'has a video';

  @override
  String get settingPlanExerciseName => 'Exercise name';

  @override
  String get settingPlanSets => 'Sets';

  @override
  String settingPlanSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '$count set',
    );
    return '$_temp0 × $reps';
  }

  @override
  String get commonReps => 'Reps';

  @override
  String get settingPlanRepsPerSet => 'Reps per set';

  @override
  String get settingPlanRepsHint => 'e.g. 8–10';

  @override
  String get settingPlanRest => 'Rest between sets';

  @override
  String get settingPlanInstructionsLabel => 'How to do it — one step per line';

  @override
  String get commonExerciseInstructions => 'How to do it';

  @override
  String get settingPlanInstructionsHint =>
      'E.g. Sit back against the pad.\nPush through your whole feet.';

  @override
  String get settingPlanVideo => 'Video (link)';

  @override
  String get settingPlanVideoLink => 'Video link';

  @override
  String get settingPlanMoveUp => 'Move up';

  @override
  String get settingPlanMoveDown => 'Move down';

  @override
  String settingPlanPhotoCount(int count, int max) {
    return 'Photos ($count of $max)';
  }

  @override
  String commonPhotoNumber(int number) {
    return 'Photo $number';
  }

  @override
  String settingPlanPhotoWithCaption(int number, String caption) {
    return 'Photo $number: $caption';
  }

  @override
  String settingPlanPhotoReplaceLabel(String photo) {
    return 'Replace: $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'Delete: $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'Caption for photo $number';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'Add photos: $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'Caption';

  @override
  String get settingKpiPlan => 'Plan';

  @override
  String get settingKpiPlanNote =>
      'KPI tracks the 12-week plan from this date, with summaries after weeks 4, 8 and 12.';

  @override
  String get settingKpiPlanStart => 'Plan start';

  @override
  String get settingKpiPlanStartHint => 'day of the first measurements';

  @override
  String get settingKpiWeight => 'Weight';

  @override
  String settingKpiWeightNote(int weeks, String steady, String loss) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weeks',
      one: '$weeks week',
    );
    return 'Aim to maintain your weight or lose a little. Your weekly average is compared with the average from $_temp0 ago. A change within ±$steady kg is stable. A loss of up to $loss kg is slight. A larger loss is “too fast”, and an increase over $steady kg is a gain.';
  }

  @override
  String get settingKpiSteadyWeight => 'Stable weight';

  @override
  String get settingKpiSteadyWeightHint => 'average changes by at most ±';

  @override
  String get settingKpiSlightLoss => 'Slight loss';

  @override
  String get settingKpiSlightLossHint => 'average drops by at most';

  @override
  String get settingKpiPeriod => 'Period';

  @override
  String get settingKpiWeightPeriod => 'Weight comparison period';

  @override
  String get settingKpiWeighDays => 'Weigh-in days';

  @override
  String get settingKpiWeighDaysNote =>
      'Aim to weigh yourself 3–4 times a week on the same days. The tile reminds you on those days.';

  @override
  String get settingKpiWaist => 'Waist circumference';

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
      other: '$weeks weeks',
      one: '$weeks week',
    );
    return 'Aim to lose $minimum–$maximum cm in $_temp0. Less is “too slow” and more is “too fast”. A difference below $threshold cm counts as no change.';
  }

  @override
  String get settingKpiWaistPeriod => 'Waist comparison period';

  @override
  String get settingKpiLossMinimum => 'Minimum loss';

  @override
  String get settingKpiLossMaximum => 'Maximum loss';

  @override
  String get settingKpiMeasureEvery => 'Measure every';

  @override
  String get settingKpiMeasurementReminder => 'the tile will remind you';

  @override
  String get settingKpiWaistEvery => 'Waist measurement interval';

  @override
  String get settingKpiCircumferences => 'Arm, chest and thigh';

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
      other: '$weeks weeks',
      one: '$weeks week',
    );
    return 'Aim to avoid losing size, ideally gaining $minimum–$maximum cm in $_temp0. The latest measurement is compared with the one from that period ago, or the first one if there isn’t enough history. A difference below $threshold cm counts as no change.';
  }

  @override
  String get settingKpiGainMinimum => 'Preferred minimum gain';

  @override
  String get settingKpiGainMaximum => 'Preferred maximum gain';

  @override
  String get settingKpiCircumferencesPeriod =>
      'Circumference comparison period';

  @override
  String get settingKpiCircumferencesEvery =>
      'Circumference measurement interval';

  @override
  String get settingKpiProgressPhotos => 'Progress photos';

  @override
  String get settingKpiProgressPhotosNote =>
      'Off by default. Photos in the full KPI view stay covered until you reveal them.';

  @override
  String get settingKpiShowPhotos => 'Show previous photos';

  @override
  String get settingKpiPhotosEvery => 'Take photos every';

  @override
  String settingKpiWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '$count week',
    );
    return '$_temp0';
  }

  @override
  String settingKpiDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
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
    return 'Weight −$loss to +$steady kg / $weightPeriod · waist down $waistMin–$waistMax cm / $waistPeriod · maintain other measurements';
  }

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
  String get trainingStartTitle => 'Strength training';

  @override
  String get trainingWorkoutLoadFailed => 'Could not load the workout.';

  @override
  String get trainingStartResume => 'Resume workout';

  @override
  String get trainingStartBegin => 'Start workout';

  @override
  String get trainingStartNothingPlanned =>
      'You have no workout planned today.';

  @override
  String trainingStartStartedAt(String time) {
    return 'Started at $time';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return 'Finished at $time';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return 'Finished at $time · $duration';
  }

  @override
  String get trainingStartFinished => 'Completed';

  @override
  String trainingStartPlannedAt(String time) {
    return 'Planned for today at $time';
  }

  @override
  String get trainingStartPlanned => 'Planned for today';

  @override
  String get trainingWeekTitle => 'This week’s plan';

  @override
  String get trainingWeekLoadFailed => 'Could not load the weekly plan.';

  @override
  String get trainingWeekRackLabel => 'This week’s workouts';

  @override
  String get trainingWeekMoveToDay => 'Move the kettlebell over a day.';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'Move the kettlebell over a day or back to the mat.';

  @override
  String get trainingWeekDropOnMat =>
      'Release to put the workout back on the mat.';

  @override
  String get trainingWeekDayActive => 'A workout is in progress on this day.';

  @override
  String get trainingWeekDayOccupied =>
      'There’s already a workout on this day.';

  @override
  String get trainingWeekSwapDays => 'Release to swap the workouts.';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    return 'Release to schedule the workout for $day.';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day: choose the workout status.';
  }

  @override
  String get trainingWeekScheduleHint =>
      'Move a kettlebell from the mat to the day you want to train. Tap a scheduled one to change its status.';

  @override
  String get trainingWeekRescheduleHint =>
      'Drag a kettlebell to change the workout day. Tap it to change its status.';

  @override
  String get trainingWeekAllScheduled => 'All workouts scheduled';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, today, $status';
  }

  @override
  String get trainingWeekBellSpare => 'workout to schedule';

  @override
  String get trainingWeekBellPlanned => 'workout planned';

  @override
  String get trainingWeekBellTodo => 'workout to do';

  @override
  String get trainingWeekBellActive => 'workout in progress';

  @override
  String get trainingWeekBellDone => 'workout completed';

  @override
  String get trainingWeekBellMissed => 'workout missed';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'Workout status, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'Planned';

  @override
  String get trainingWeekStatusDone => 'Done';

  @override
  String get trainingWeekStatusMissed => 'Missed';

  @override
  String get trainingChoiceTitle => 'Which workout are you doing today?';

  @override
  String get trainingChoiceLastWorkout => 'Last workout';

  @override
  String get trainingChoiceToday => 'today';

  @override
  String get trainingChoiceYesterday => 'yesterday';

  @override
  String trainingChoiceDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '$count day ago',
    );
    return '$_temp0';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'last on $date';
  }

  @override
  String get trainingSessionFinish => 'Finish workout';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return 'Exercise $number of $count';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '$count set',
    );
    return '$_temp0 × $reps reps';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'This plan has no exercises yet. Add them in Profile → $plan.';
  }

  @override
  String get trainingGalleryMachinePhoto => 'Machine photo';

  @override
  String trainingGalleryPhotos(String name) {
    return 'Photos: $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'Photos and video: $name';
  }

  @override
  String trainingGalleryPhotoLabel(String name, String caption) {
    return '$name: $caption';
  }

  @override
  String trainingGalleryShowPhoto(int number, String caption) {
    return 'Show photo $number: $caption';
  }

  @override
  String get trainingGalleryShowVideo => 'Show video';

  @override
  String get trainingGalleryOpenFailed => 'Could not open the video.';

  @override
  String get trainingGalleryOpenVideo => 'Open video: how to do it';

  @override
  String get trainingGalleryVideoTitle => 'Video: how to do it';

  @override
  String get trainingGalleryYouTube => 'Open on YouTube';

  @override
  String trainingSessionExerciseName(int number, String name) {
    return '$number. $name';
  }

  @override
  String trainingSessionExerciseProgress(int done, int count) {
    return '$done/$count sets';
  }

  @override
  String trainingSessionSetsCompleted(int done, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '$count set',
    );
    return '$done of $_temp0';
  }

  @override
  String get trainingSessionCompletedLabel => 'completed';

  @override
  String get trainingFinishTitle => 'Finish workout?';

  @override
  String trainingFinishMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count sets left.',
      one: 'You have $count set left.',
    );
    return '$_temp0 Your recorded results will be kept.';
  }

  @override
  String get trainingFinishContinue => 'Keep training';

  @override
  String get trainingFinishConfirm => 'Finish';

  @override
  String get trainingHistoryTitle => 'Previous workouts';

  @override
  String get trainingHistoryUnits => 'kg × reps';

  @override
  String get trainingHistoryDate => 'Date';

  @override
  String trainingSessionSet(int number) {
    return 'Set $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$set of $count';
  }

  @override
  String trainingManualTitle(int number) {
    return 'Set $number — manual entry';
  }

  @override
  String get trainingManualWeight => 'Weight';

  @override
  String get trainingSessionRepsUnit => 'reps';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'Last time: $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'Enter manually';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'last time $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set: how did it feel?';
  }

  @override
  String get trainingRatingEasy => 'Easy';

  @override
  String get trainingRatingRight => 'Just right';

  @override
  String get trainingRatingHard => 'Too heavy';

  @override
  String get trainingRestTitle => 'Rest';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return '$rest before set $number';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return '$time left';
  }

  @override
  String trainingRestShorten(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Shorten by $seconds seconds',
      one: 'Shorten by $seconds second',
    );
    return '$_temp0';
  }

  @override
  String trainingRestExtend(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Extend by $seconds seconds',
      one: 'Extend by $seconds second',
    );
    return '$_temp0';
  }

  @override
  String get trainingRestSkip => 'Skip';

  @override
  String get trainingRestCompleted => 'rest completed';

  @override
  String trainingWheelWeight(int number) {
    return 'Set $number: weight';
  }

  @override
  String trainingWheelReps(int number) {
    return 'Set $number: reps';
  }

  @override
  String get trainingSessionProgress => 'Exercise progress';

  @override
  String get trainingSessionAllExercisesDone => 'All exercises complete';

  @override
  String get trainingSessionExerciseDone => 'Exercise complete';

  @override
  String trainingSessionNextExercise(String name) {
    return 'Up next: $name';
  }

  @override
  String get trainingSessionNext => 'Next';

  @override
  String get trainingSessionNow => 'Now';

  @override
  String get trainingSessionToday => 'Today';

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
