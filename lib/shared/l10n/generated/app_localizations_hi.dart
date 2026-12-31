// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get commonBack => 'वापस जाएं';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonUndo => 'पहले जैसा करें';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get commonRemove => 'हटाएं';

  @override
  String get commonChoose => 'चुनें';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonSettingsLoadFailed => 'सेटिंग लोड नहीं हो सकीं।';

  @override
  String get commonChangeSaveFailed => 'बदलाव सेव नहीं हो सका।';

  @override
  String commonStepperLess(String label) {
    return '$label: कम';
  }

  @override
  String commonStepperMore(String label) {
    return '$label: ज़्यादा';
  }

  @override
  String get commonWeekdayShortMonday => 'सोम';

  @override
  String get commonWeekdayShortTuesday => 'मंगल';

  @override
  String get commonWeekdayShortWednesday => 'बुध';

  @override
  String get commonWeekdayShortThursday => 'गुरु';

  @override
  String get commonWeekdayShortFriday => 'शुक्र';

  @override
  String get commonWeekdayShortSaturday => 'शनि';

  @override
  String get commonWeekdayShortSunday => 'रवि';

  @override
  String get sleepAreaName => 'नींद';

  @override
  String get foodAreaName => 'आहार';

  @override
  String get trainingAreaName => 'ट्रेनिंग';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'बैंगनी';

  @override
  String get supplementColorFuchsia => 'गहरा गुलाबी';

  @override
  String get supplementColorRose => 'लाल';

  @override
  String get supplementColorOrange => 'नारंगी';

  @override
  String get supplementColorAmber => 'पीला';

  @override
  String get supplementColorGreen => 'हरा';

  @override
  String get supplementColorTeal => 'फ़िरोज़ी';

  @override
  String get supplementColorSky => 'नीला';

  @override
  String get supplementShapeCapsule => 'कैप्सूल';

  @override
  String get supplementShapeSoftgel => 'सॉफ़्टजेल';

  @override
  String get supplementShapeTablet => 'गोली';

  @override
  String get supplementShapeCaplet => 'लंबी गोली';

  @override
  String get supplementShapeGummy => 'गमी';

  @override
  String get supplementShapeScoop => 'पाउडर';

  @override
  String get supplementShapeDrop => 'बूंदें';

  @override
  String get homeGreeting => 'नमस्ते';

  @override
  String get homeProfileButton => 'आपकी प्रोफ़ाइल';

  @override
  String get homeAreasLabel => 'दिन के क्षेत्र';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed लक्ष्यों',
      one: '$needed लक्ष्य',
    );
    return '$day: $_temp0 में से $met';
  }

  @override
  String get homeDayEnded => 'यह दिन खत्म हो चुका है, इसका नतीजा तय हो गया है।';

  @override
  String get homeBackToToday => 'आज पर वापस जाएं';

  @override
  String get homePebbleNothingNeeded => 'कुछ करने की ज़रूरत नहीं';

  @override
  String get homePebbleNothingToDo => 'करने को कुछ नहीं';

  @override
  String get homePebbleNeedsAction => 'कुछ करना बाकी है';

  @override
  String get homePebbleInProgress => 'जारी है';

  @override
  String get homePebbleJustDone => 'अभी-अभी पूरा हुआ';

  @override
  String get homePebbleDone => 'पूरा हुआ';

  @override
  String get homePebblePostponed => 'स्थगित';

  @override
  String get homePebbleMissed => 'पूरा नहीं हुआ';

  @override
  String get sleepNightsLoadFailed => 'रातें लोड नहीं हो सकीं।';

  @override
  String sleepNightTitle(String days) {
    return 'रात $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return '$date को जागना';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return '$date को जागना, मौजूदा रात';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'नींद आने का समय';

  @override
  String get sleepNightEntryWokeLabel => 'जागने का समय';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'अनुमानित $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'जागने के समय के बिना रात जारी रहती है। आप इसे “$button” बटन से खत्म करेंगे।';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return 'कुल $duration, लक्ष्य का $percent%।';
  }

  @override
  String get sleepNightEntryWakeMissing => 'जागने का समय डालें।';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'जागने का समय नींद आने के बाद का होना चाहिए।';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'यह $duration से ज़्यादा नींद बनती है। दोनों समय जांचें।';
  }

  @override
  String get sleepNightEntryWakeAhead =>
      'जागने का समय अभी के बाद का नहीं हो सकता।';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'नींद आने का समय $time सेव हुआ';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'रात $days सेव हुई: $duration';
  }

  @override
  String get sleepNoTime => 'तय नहीं';

  @override
  String get sleepNoEntry => 'कोई एंट्री नहीं';

  @override
  String get sleepTypeInHint => 'खुद दर्ज करें।';

  @override
  String sleepNightTileGoal(String duration) {
    return 'लक्ष्य: $duration नींद';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'नींद का समय $time से गिना जाएगा।';
  }

  @override
  String get sleepNightTileSleepingCaption => 'आप अब तक इतना सो चुके हैं।';

  @override
  String sleepNightTileGoalReached(String duration) {
    return '$duration का लक्ष्य पूरा हुआ।';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'अभी सोने पर $time तक आपकी नींद पूरी हो जाएगी।';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'इस रात की अभी कोई एंट्री नहीं है। समय डालने के लिए उस पर टैप करें।';

  @override
  String get sleepNightTileBedButton => 'अब सोना है';

  @override
  String get sleepNightTileWakeButton => 'अब उठना है';

  @override
  String get sleepNightTileRatingQuestion => 'नींद कैसी रही?';

  @override
  String get sleepRatingBad => 'खराब';

  @override
  String get sleepRatingNormal => 'ठीक-ठाक';

  @override
  String get sleepRatingGood => 'अच्छी';

  @override
  String get sleepNightTileAsleepLabel => 'नींद';

  @override
  String get sleepNightTileWokeLabel => 'जागना';

  @override
  String get sleepNightTilePlannedLabel => 'अनुमानित';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'नींद आने का समय: $time।';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'जागने का समय: $time।';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'जागने का अनुमानित समय: $time।';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'पहले सो जाएं।';

  @override
  String sleepNightTileCountdown(String time) {
    return '$time में सो जाएंगे';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'आप $minutes मिनट में सो जाएंगे';
  }

  @override
  String get sleepNightTileSoonerButton => 'नींद जल्दी आएगी: 10 मिनट कम';

  @override
  String get sleepNightTileLaterButton => 'नींद देर से आएगी: 10 मिनट ज़्यादा';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पिछली $count रातें',
      one: 'पिछली रात',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'औसत $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'लक्ष्य $duration';
  }

  @override
  String get sleepRecentNightsChartLabel => 'पिछली रातों में सोने का समय';

  @override
  String get sleepRecentNightsHint =>
      'रात दर्ज करने या सुधारने के लिए कॉलम पर टैप करें।';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night: $value।';
  }

  @override
  String foodGoalOf(String amount) {
    return '/ $amount';
  }

  @override
  String get foodNutritionTileTitle => 'कैलोरी और मैक्रो';

  @override
  String get foodNutritionLoadFailed => 'कैलोरी और मैक्रो लोड नहीं हो सके।';

  @override
  String get foodCalories => 'कैलोरी';

  @override
  String get foodCaloriesEatenLabel => 'खाई गई कैलोरी';

  @override
  String foodCaloriesEaten(String amount) {
    return 'खाई गई कैलोरी: $amount';
  }

  @override
  String get foodMacroProtein => 'प्रोटीन';

  @override
  String get foodMacroFat => 'वसा';

  @override
  String get foodMacroCarbs => 'कार्ब्स';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, खाए गए ग्राम';
  }

  @override
  String get foodNutritionMetButton => 'लक्ष्य पूरे';

  @override
  String get foodNutritionGoalSet => 'कैलोरी और मैक्रो लक्ष्य पर सेट किए गए।';

  @override
  String get foodNutritionEditButton => 'खुद बदलें';

  @override
  String get foodNutritionEditSubtitle => 'आज अब तक खाया गया';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'लक्ष्य $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, लक्ष्य $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return '$max तक की पूरी संख्या डालें';
  }

  @override
  String get foodSupplementsTileTitle => 'सप्लीमेंट';

  @override
  String get foodSupplementsEmpty =>
      'आपके पास कोई सप्लीमेंट नहीं है। इन्हें प्रोफ़ाइल में जोड़ें।';

  @override
  String get foodSupplementsLoadFailed => 'सप्लीमेंट लोड नहीं हो सके।';

  @override
  String foodSupplementsTakenOf(int count) {
    return '/ $count लिए';
  }

  @override
  String foodSupplementsTaken(int done, int count) {
    return '$count में से $done लिए';
  }

  @override
  String get foodSupplementTaken => 'ले लिया';

  @override
  String foodSupplementReminder(String time) {
    return '$time पर रिमाइंडर';
  }

  @override
  String get foodWaterTileTitle => 'पानी';

  @override
  String get foodWaterLoadFailed => 'पानी लोड नहीं हो सका।';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return '$goal में से $drunk पिया';
  }

  @override
  String get foodWaterGlassesLabel => 'पिए गए गिलास';

  @override
  String foodWaterGlass(int number) {
    return 'गिलास $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal गिलास',
      one: '$goal गिलास',
    );
    return '$_temp0 में से $drunk';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return 'हर गिलास $amount';
  }

  @override
  String get foodWaterAddLabel => 'कितना पानी जोड़ना है';

  @override
  String get foodWaterLiters => 'लीटर';

  @override
  String get foodWaterMilliliters => 'मिलीलीटर';

  @override
  String get settingProfileTitle => 'प्रोफ़ाइल';

  @override
  String get settingProfileSubtitle => 'आपके लक्ष्य और ट्रेनिंग प्लान';

  @override
  String get settingProfileStartDate =>
      'मैं अपने लक्ष्यों पर इस तारीख से काम कर रहा हूँ';

  @override
  String settingProfileStartNote(String status) {
    return 'इस तारीख से पहले के दिन नहीं गिने जाते। उनके स्थिति संकेतक “$status” दिखाते हैं।';
  }

  @override
  String get settingProfileGoalsTitle => 'लक्ष्य और सेटिंग';

  @override
  String get settingProfileGoalsNote =>
      'बदलाव होम स्क्रीन और वर्कआउट में तुरंत दिखते हैं।';

  @override
  String get settingTrainingPlansTitle => 'ट्रेनिंग प्लान';

  @override
  String get settingTrainingPlansNote =>
      'व्यायाम, सेट, रेप, निर्देश और वीडियो।';

  @override
  String commonTrainingPlanName(String letter) {
    return 'वर्कआउट $letter';
  }

  @override
  String get settingImportPlans => 'फ़ाइल से इंपोर्ट करें';

  @override
  String get settingImportPlansNote => 'प्लान A और B वाली ZIP फ़ाइल';

  @override
  String get settingImportOpenFailed => 'फ़ाइल नहीं खुल सकी।';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'प्लान बदलें?',
      one: 'प्लान बदलें?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first और $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return 'फ़ाइल में $names हैं, जिनमें $exercises और $photos हैं। इन प्लान के मौजूदा व्यायाम, उनकी फ़ोटो और दर्ज किए गए सेट हट जाएँगे।';
  }

  @override
  String settingImportPhotoCount(int count) {
    return '$count फ़ोटो';
  }

  @override
  String get settingImportReplace => 'बदलें';

  @override
  String settingImportSucceeded(String names) {
    return 'इंपोर्ट पूरा हुआ: $names।';
  }

  @override
  String get settingImportFailed => 'प्लान इंपोर्ट नहीं हो सके।';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, व्यायाम $exercise';
  }

  @override
  String get settingImportFileLocation => 'plans.json फ़ाइल';

  @override
  String get settingImportNotArchive => 'यह ZIP फ़ाइल नहीं है।';

  @override
  String get settingImportNoPlans => 'ZIP फ़ाइल में plans.json नहीं है।';

  @override
  String get settingImportUnknownFormat =>
      'plans.json में इस ऐप संस्करण के लिए समर्थित फ़ॉर्मैट वाले ट्रेनिंग प्लान नहीं हैं।';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location: “$field” मौजूद नहीं है या अमान्य है।';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location: ZIP फ़ाइल में “$file” फ़ोटो नहीं है।';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location: “$file” JPEG, PNG या WebP इमेज नहीं है या इसका आकार 5 MB से ज़्यादा है।';
  }

  @override
  String get settingSleepGoal => 'नींद का लक्ष्य';

  @override
  String get settingSleepLatency => 'नींद आने का समय';

  @override
  String commonDurationMinutes(int minutes) {
    return '$minutes मि.';
  }

  @override
  String commonDurationHours(int hours) {
    return '$hours घं.';
  }

  @override
  String commonDurationHoursAndMinutes(int hours, int minutes) {
    return '$hours घं. $minutes मि.';
  }

  @override
  String settingSleepSummary(String goal, String latency) {
    return '$goal की नींद · सोने में $latency';
  }

  @override
  String get settingFoodDailyGoals => 'रोज़ के लक्ष्य';

  @override
  String get settingFoodGlassesPerDay => 'रोज़ के गिलास';

  @override
  String get settingFoodGlassSize => 'गिलास का आकार';

  @override
  String get settingFoodDailyWater => 'रोज़ के पानी का लक्ष्य';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    return '$calories kcal · $protein g प्रोटीन · $glasses गिलास पानी';
  }

  @override
  String get settingSupplementLookNote =>
      'आकार और रंग चुनने के लिए चित्र पर टैप करें।';

  @override
  String get settingSupplementAdd => 'सप्लीमेंट जोड़ें';

  @override
  String get settingSupplementNew => 'नया सप्लीमेंट';

  @override
  String get settingSupplementName => 'सप्लीमेंट का नाम';

  @override
  String get settingName => 'नाम';

  @override
  String get settingSupplementDose => 'खुराक';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'खुराक: $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'हटाएँ: $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'दिखावट: $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'दिखावट: $name, $shape, $color';
  }

  @override
  String get settingSupplementShape => 'आकार';

  @override
  String get settingSupplementColor => 'रंग';

  @override
  String get commonDone => 'हो गया';

  @override
  String get settingSupplementReminder => 'रिमाइंडर';

  @override
  String get settingSupplementReminderAdd => 'रिमाइंडर जोड़ें';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'रिमाइंडर जोड़ें: $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'रिमाइंडर: $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'रिमाइंडर हटाएँ: $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'इस हफ़्ते, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'अगला हफ़्ता इन्हीं सेटिंग के साथ शुरू होगा।';

  @override
  String get settingTrainingCount => 'वर्कआउट की संख्या';

  @override
  String get settingTrainingCountHint =>
      'कम से कम उतने, जितने वर्कआउट दिनों पर रखे गए हैं';

  @override
  String get settingTrainingCountLabel => 'हफ़्ते में वर्कआउट की संख्या';

  @override
  String get settingTrainingTimes => 'शुरू होने का समय';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'शुरू होने का समय, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    return '$count वर्कआउट';
  }

  @override
  String get settingTrainingNoDays => 'वर्कआउट का कोई दिन तय नहीं';

  @override
  String get settingPlanFocus => 'मांसपेशियों के समूह';

  @override
  String get settingPlanFocusHint => 'जैसे पैर, पीठ';

  @override
  String get commonExercises => 'व्यायाम';

  @override
  String get settingPlanExerciseOrder =>
      'वर्कआउट स्क्रीन पर व्यायाम इसी क्रम में दिखते हैं।';

  @override
  String get settingPlanExerciseAdd => 'व्यायाम जोड़ें';

  @override
  String commonExerciseCount(int count) {
    return '$count व्यायाम';
  }

  @override
  String get commonNoExercises => 'कोई व्यायाम नहीं';

  @override
  String get settingPlanExerciseRemove => 'व्यायाम हटाएँ?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return '“$name” हटाएँ?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'यह व्यायाम $plan से हटा दिया जाएगा।';
  }

  @override
  String get commonPhotosLoadFailed => 'गैलरी से फ़ोटो लोड नहीं हो सकीं।';

  @override
  String get settingPlanNewExercise => 'नया व्यायाम';

  @override
  String get settingPlanExerciseUnnamed => 'बिना नाम का व्यायाम';

  @override
  String get settingPlanExerciseHasInstructions => 'निर्देश हैं';

  @override
  String get settingPlanExerciseHasVideo => 'वीडियो है';

  @override
  String get settingPlanExerciseName => 'व्यायाम का नाम';

  @override
  String get settingPlanSets => 'सेट';

  @override
  String settingPlanSetTarget(int count, String reps) {
    return '$count सेट × $reps';
  }

  @override
  String get commonReps => 'रेप';

  @override
  String get settingPlanRepsPerSet => 'हर सेट में रेप';

  @override
  String get settingPlanRepsHint => 'जैसे 8–10';

  @override
  String get settingPlanRest => 'सेट के बीच आराम';

  @override
  String get settingPlanInstructionsLabel =>
      'करने का तरीका — हर कदम अलग लाइन में';

  @override
  String get commonExerciseInstructions => 'करने का तरीका';

  @override
  String get settingPlanInstructionsHint =>
      'जैसे पीठ टिकाकर सीट पर पीछे तक बैठें।\nपूरे तलवे से धक्का दें।';

  @override
  String get settingPlanVideo => 'वीडियो (लिंक)';

  @override
  String get settingPlanVideoLink => 'वीडियो का लिंक';

  @override
  String get settingPlanMoveUp => 'ऊपर ले जाएँ';

  @override
  String get settingPlanMoveDown => 'नीचे ले जाएँ';

  @override
  String settingPlanPhotoCount(int count, int max) {
    return 'फ़ोटो ($max में से $count)';
  }

  @override
  String commonPhotoNumber(int number) {
    return 'फ़ोटो $number';
  }

  @override
  String settingPlanPhotoWithCaption(int number, String caption) {
    return 'फ़ोटो $number: $caption';
  }

  @override
  String settingPlanPhotoReplaceLabel(String photo) {
    return 'बदलें: $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'हटाएँ: $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'फ़ोटो $number का कैप्शन';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'फ़ोटो जोड़ें: $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'कैप्शन';

  @override
  String get settingKpiPlan => 'प्लान';

  @override
  String get settingKpiPlanNote =>
      'KPI इस तारीख से 12 हफ़्तों का प्लान ट्रैक करता है और हफ़्ते 4, 8 और 12 के बाद सारांश दिखाता है।';

  @override
  String get settingKpiPlanStart => 'प्लान की शुरुआत';

  @override
  String get settingKpiPlanStartHint => 'पहले माप का दिन';

  @override
  String get commonWeight => 'वज़न';

  @override
  String settingKpiWeightNote(int weeks, String steady, String loss) {
    return 'लक्ष्य है वज़न स्थिर रखना या थोड़ा कम करना। इस हफ़्ते के औसत की तुलना $weeks हफ़्ते पहले के औसत से होती है। ±$steady kg तक का बदलाव स्थिर माना जाता है। $loss kg तक की कमी हल्की है, इससे ज़्यादा कमी “बहुत तेज़” है और $steady kg से ज़्यादा बढ़ोतरी वज़न बढ़ना है।';
  }

  @override
  String get settingKpiSteadyWeight => 'स्थिर वज़न';

  @override
  String get settingKpiSteadyWeightHint => 'औसत में अधिकतम बदलाव ±';

  @override
  String get settingKpiSlightLoss => 'हल्की कमी';

  @override
  String get settingKpiSlightLossHint => 'औसत में अधिकतम कमी';

  @override
  String get settingKpiPeriod => 'अवधि';

  @override
  String get settingKpiWeightPeriod => 'वज़न की तुलना की अवधि';

  @override
  String get settingKpiWeighDays => 'वज़न लेने के दिन';

  @override
  String get settingKpiWeighDaysNote =>
      'हर हफ़्ते उन्हीं दिनों में 3–4 बार वज़न लें। कार्ड उन दिनों आपको याद दिलाता है।';

  @override
  String get settingKpiWaist => 'कमर का घेरा';

  @override
  String settingKpiWaistNote(
    String minimum,
    String maximum,
    int weeks,
    String threshold,
  ) {
    return 'लक्ष्य है $weeks हफ़्तों में $minimum–$maximum cm की कमी। इससे कम “बहुत धीमा” और इससे ज़्यादा “बहुत तेज़” है। $threshold cm से कम का अंतर बदलाव नहीं माना जाता।';
  }

  @override
  String get settingKpiWaistPeriod => 'कमर की तुलना की अवधि';

  @override
  String get settingKpiLossMinimum => 'कम से कम कमी';

  @override
  String get settingKpiLossMaximum => 'अधिकतम कमी';

  @override
  String get settingKpiMeasureEvery => 'माप लेने का अंतराल';

  @override
  String get settingKpiMeasurementReminder => 'कार्ड आपको याद दिलाएगा';

  @override
  String get settingKpiWaistEvery => 'कमर का माप लेने का अंतराल';

  @override
  String get settingKpiCircumferences => 'बाँह, छाती और जाँघ';

  @override
  String settingKpiCircumferencesNote(
    String minimum,
    String maximum,
    int weeks,
    String threshold,
  ) {
    return 'लक्ष्य है माप में कमी न आना और हो सके तो $weeks हफ़्तों में $minimum–$maximum cm की बढ़त। सबसे नए माप की तुलना चुनी गई अवधि से पहले के माप से होती है। पर्याप्त रिकॉर्ड न होने पर पहले माप से तुलना होती है। $threshold cm से कम का अंतर बदलाव नहीं माना जाता।';
  }

  @override
  String get settingKpiGainMinimum => 'चाही गई न्यूनतम बढ़त';

  @override
  String get settingKpiGainMaximum => 'चाही गई अधिकतम बढ़त';

  @override
  String get settingKpiCircumferencesPeriod => 'घेरों की तुलना की अवधि';

  @override
  String get settingKpiCircumferencesEvery => 'घेरों का माप लेने का अंतराल';

  @override
  String get commonProgressPhotos => 'प्रगति की फ़ोटो';

  @override
  String get settingKpiProgressPhotosNote =>
      'यह डिफ़ॉल्ट रूप से बंद है। पूरे KPI व्यू में फ़ोटो तब तक छिपी रहती हैं जब तक आप उन्हें दिखाते नहीं हैं।';

  @override
  String get settingKpiShowPhotos => 'पिछली फ़ोटो दिखाएँ';

  @override
  String get settingKpiPhotosEvery => 'फ़ोटो लेने का अंतराल';

  @override
  String settingKpiWeeks(int count) {
    return '$count हफ़्ते';
  }

  @override
  String settingKpiDays(int count) {
    return '$count दिन';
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
    return 'वज़न −$loss से +$steady kg / $weightPeriod · कमर $waistMin–$waistMax cm कम / $waistPeriod · बाकी माप स्थिर';
  }

  @override
  String get settingLanguageTitle => 'भाषा';

  @override
  String get settingLanguageSystem => 'सिस्टम की भाषा';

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
      'अगर ऐप में फ़ोन की भाषा उपलब्ध नहीं है, तो ऐप अंग्रेज़ी में दिखता है।';

  @override
  String get settingAccountTitle => 'खाता';

  @override
  String get settingAccountNote =>
      'सर्वर पर आपके डेटा की एक कॉपी, और आपके हर डिवाइस पर वही डेटा।';

  @override
  String get settingAccountSignInRow => 'साइन इन करें';

  @override
  String get settingAccountSignedOut => 'साइन इन नहीं है';

  @override
  String get settingAccountSignedIn => 'साइन इन है';

  @override
  String get settingAccountSignOutNote =>
      'साइन आउट करने के बाद आपका डेटा इसी फ़ोन पर रहता है।';

  @override
  String get settingAccountSignOut => 'साइन आउट करें';

  @override
  String get settingAccountSignOutFailed => 'साइन आउट नहीं हो सका।';

  @override
  String get settingAccountEmailNote =>
      'इस पते पर साइन इन का कोड आएगा, पासवर्ड की ज़रूरत नहीं। पहली बार साइन इन करने पर खाता बनता है। खाता आपके डेटा की कॉपी रखता है और उसे डिवाइसों के बीच ले जाता है।';

  @override
  String get settingAccountEmail => 'ईमेल';

  @override
  String get settingAccountEmailField => 'ईमेल पता';

  @override
  String get settingAccountEmailPlaceholder => 'aap@example.com';

  @override
  String get settingAccountSending => 'भेज रहे हैं…';

  @override
  String get settingAccountSendCode => 'कोड भेजें';

  @override
  String get settingAccountEnterEmail => 'अपना ईमेल पता लिखें।';

  @override
  String settingAccountCodeSent(String email) {
    return 'हमने कोड $email पर भेजा है।';
  }

  @override
  String get settingAccountCode => 'ईमेल वाला कोड';

  @override
  String get settingAccountEnterCode => 'ईमेल वाला कोड लिखें।';

  @override
  String get settingAccountSigningIn => 'साइन इन हो रहा है…';

  @override
  String get settingAccountSignIn => 'साइन इन करें';

  @override
  String get settingAccountChangeEmail => 'पता बदलें';

  @override
  String get settingSignInCodeInvalid =>
      'कोड गलत है या उसकी समय-सीमा खत्म हो गई है।';

  @override
  String get settingSignInEmailInvalid => 'यह ईमेल पता सही नहीं लगता।';

  @override
  String get settingSignInTooManyAttempts =>
      'बहुत ज़्यादा कोशिशें। कुछ मिनट बाद फिर से कोशिश करें।';

  @override
  String get settingSignInOffline => 'इंटरनेट कनेक्शन नहीं है।';

  @override
  String get settingSignInFailed => 'नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get settingSyncTitle => 'सिंक';

  @override
  String get settingSyncNote =>
      'आपका डेटा फ़ोन पर सेव रहता है। इंटरनेट होने पर यह खाते में जाता है और वहाँ से आपके दूसरे डिवाइसों पर। फ़िलहाल फ़ोटो सिर्फ़ फ़ोन पर रहती हैं।';

  @override
  String get settingSyncState => 'स्थिति';

  @override
  String get settingSyncNow => 'अभी सिंक करें';

  @override
  String get settingSyncRunning => 'सिंक हो रहा है…';

  @override
  String get settingSyncNever => 'अभी तक सिंक नहीं हुआ';

  @override
  String settingSyncDone(String moment) {
    return '$moment सिंक हुआ';
  }

  @override
  String settingSyncLast(String moment) {
    return 'पिछली बार $moment';
  }

  @override
  String get settingSyncOffline => 'कनेक्शन नहीं है, बदलाव इंतज़ार में हैं';

  @override
  String get settingSyncSessionExpired =>
      'सेशन खत्म हो गया। फिर से साइन इन करें';

  @override
  String get settingSyncFailed => 'सिंक नहीं हो सका';

  @override
  String settingSyncProblemWithLast(String problem, String last) {
    return '$problem। $last';
  }

  @override
  String settingSyncTodayAt(String time) {
    return 'आज $time बजे';
  }

  @override
  String settingSyncYesterdayAt(String time) {
    return 'कल $time बजे';
  }

  @override
  String settingSyncDateAt(String date, String time) {
    return '$date को $time बजे';
  }

  @override
  String get settingDeveloperTitle => 'डेवलपर मोड';

  @override
  String get settingDeveloperRow => 'डेवलपर';

  @override
  String get settingDeveloperRowValue => 'ऐप जाँचने के टूल';

  @override
  String get settingDeveloperDialogTitle => 'डेवलपर मोड चालू करें?';

  @override
  String get settingDeveloperDialogBody =>
      'प्रोफ़ाइल में “डेवलपर” दिखेगा: ऐप जाँचने के टूल। ऐप दोबारा शुरू करने पर यह मोड बंद हो जाएगा।';

  @override
  String get settingDeveloperDialogConfirm => 'चालू करें';

  @override
  String get developerTitle => 'डेवलपर';

  @override
  String get developerActionFailed => 'नहीं हो सका। विवरण लॉग में है।';

  @override
  String get developerIslandTitle => 'Dynamic Island';

  @override
  String get developerIslandNote =>
      'लॉक स्क्रीन और Dynamic Island में आराम की उलटी गिनती, बिना ट्रेनिंग के, अंत में आवाज़ के साथ। iOS 16.2 या नए वाले iPhone पर चलता है।';

  @override
  String get developerShowRest => 'आराम दिखाएँ';

  @override
  String developerShowRestValue(String time) {
    return '$time से उलटी गिनती';
  }

  @override
  String developerRestStarted(String time) {
    return '$time का आराम शुरू हुआ। इसे देखने के लिए ऐप से बाहर जाएँ।';
  }

  @override
  String get developerEndRest => 'आराम खत्म करें';

  @override
  String get developerEndRestValue => 'उलटी गिनती और सूचना हटाता है';

  @override
  String get developerRestEnded => 'उलटी गिनती खत्म हुई।';

  @override
  String get developerSampleExercise => 'लेग प्रेस';

  @override
  String get trainingStartTitle => 'स्ट्रेंथ ट्रेनिंग';

  @override
  String get trainingWorkoutLoadFailed => 'वर्कआउट लोड नहीं हो सका।';

  @override
  String get trainingStartResume => 'वर्कआउट जारी रखें';

  @override
  String get trainingStartBegin => 'वर्कआउट शुरू करें';

  @override
  String get trainingStartNothingPlanned => 'आज कोई वर्कआउट तय नहीं है।';

  @override
  String trainingStartStartedAt(String time) {
    return '$time बजे शुरू हुआ';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return '$time बजे पूरा हुआ';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return '$time बजे पूरा हुआ · $duration';
  }

  @override
  String get trainingStartFinished => 'पूरा हुआ';

  @override
  String trainingStartPlannedAt(String time) {
    return 'आज $time बजे के लिए तय है';
  }

  @override
  String get trainingStartPlanned => 'आज के लिए तय है';

  @override
  String get trainingWeekTitle => 'इस हफ़्ते का प्लान';

  @override
  String get trainingWeekLoadFailed => 'हफ़्ते का प्लान लोड नहीं हो सका।';

  @override
  String get trainingWeekRackLabel => 'इस हफ़्ते के वर्कआउट';

  @override
  String get trainingWeekMoveToDay => 'केटलबेल को किसी दिन के ऊपर ले जाएँ।';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'केटलबेल को किसी दिन के ऊपर ले जाएँ या मैट पर वापस रखें।';

  @override
  String get trainingWeekDropOnMat => 'वर्कआउट मैट पर वापस रखने के लिए छोड़ें।';

  @override
  String get trainingWeekDayActive => 'इस दिन का वर्कआउट चल रहा है।';

  @override
  String get trainingWeekDayOccupied => 'इस दिन पहले से एक वर्कआउट है।';

  @override
  String get trainingWeekSwapDays =>
      'वर्कआउट के दिन आपस में बदलने के लिए छोड़ें।';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    return '$day के लिए वर्कआउट तय करने के लिए छोड़ें।';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day: वर्कआउट की स्थिति चुनें।';
  }

  @override
  String get trainingWeekScheduleHint =>
      'केटलबेल को मैट से उस दिन पर ले जाएँ जिस दिन आप ट्रेनिंग करना चाहते हैं। स्थिति बदलने के लिए रखी हुई केटलबेल पर टैप करें।';

  @override
  String get trainingWeekRescheduleHint =>
      'वर्कआउट का दिन बदलने के लिए केटलबेल खींचें। स्थिति बदलने के लिए उस पर टैप करें।';

  @override
  String get trainingWeekAllScheduled => 'सभी वर्कआउट तय हैं';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, आज, $status';
  }

  @override
  String get trainingWeekBellSpare => 'वर्कआउट का दिन तय करें';

  @override
  String get trainingWeekBellPlanned => 'वर्कआउट तय है';

  @override
  String get trainingWeekBellTodo => 'वर्कआउट बाकी है';

  @override
  String get trainingWeekBellActive => 'वर्कआउट चल रहा है';

  @override
  String get trainingWeekBellDone => 'वर्कआउट पूरा हुआ';

  @override
  String get trainingWeekBellMissed => 'वर्कआउट छूट गया';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'वर्कआउट की स्थिति, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'तय है';

  @override
  String get trainingWeekStatusDone => 'पूरा';

  @override
  String get trainingWeekStatusMissed => 'छूट गया';

  @override
  String get trainingChoiceTitle => 'आज आप कौन-सा वर्कआउट करेंगे?';

  @override
  String get trainingChoiceLastWorkout => 'पिछला वर्कआउट';

  @override
  String get trainingChoiceToday => 'आज';

  @override
  String get trainingChoiceYesterday => 'कल';

  @override
  String trainingChoiceDaysAgo(int count) {
    return '$count दिन पहले';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'पिछली बार $date';
  }

  @override
  String get trainingSessionFinish => 'वर्कआउट खत्म करें';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return '$count में से व्यायाम $number';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    return '$count सेट × $reps रेप';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'इस प्लान में अभी कोई व्यायाम नहीं है। प्रोफ़ाइल → $plan में जोड़ें।';
  }

  @override
  String get trainingGalleryMachinePhoto => 'मशीन की फ़ोटो';

  @override
  String trainingGalleryPhotos(String name) {
    return 'फ़ोटो: $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'फ़ोटो और वीडियो: $name';
  }

  @override
  String trainingGalleryPhotoLabel(String name, String caption) {
    return '$name: $caption';
  }

  @override
  String trainingGalleryShowPhoto(int number, String caption) {
    return 'फ़ोटो $number दिखाएँ: $caption';
  }

  @override
  String get trainingGalleryShowVideo => 'वीडियो दिखाएँ';

  @override
  String get trainingGalleryOpenFailed => 'वीडियो नहीं खुल सका।';

  @override
  String get trainingGalleryOpenVideo =>
      'करने का तरीका दिखाने वाला वीडियो खोलें';

  @override
  String get trainingGalleryVideoTitle => 'वीडियो: करने का तरीका';

  @override
  String get trainingGalleryYouTube => 'YouTube पर खोलें';

  @override
  String trainingSessionExerciseName(int number, String name) {
    return '$number. $name';
  }

  @override
  String trainingSessionExerciseProgress(int done, int count) {
    return '$done/$count सेट';
  }

  @override
  String trainingSessionSetsCompleted(int done, int count) {
    return '$count में से $done सेट';
  }

  @override
  String get trainingSessionCompletedLabel => 'पूरा';

  @override
  String get trainingFinishTitle => 'वर्कआउट खत्म करें?';

  @override
  String trainingFinishMessage(int count) {
    return 'अभी $count सेट बाकी हैं। दर्ज किए गए नतीजे सुरक्षित रहेंगे।';
  }

  @override
  String get trainingFinishContinue => 'वर्कआउट जारी रखें';

  @override
  String get trainingFinishConfirm => 'खत्म करें';

  @override
  String get trainingHistoryTitle => 'पिछले वर्कआउट';

  @override
  String get trainingHistoryUnits => 'kg × रेप';

  @override
  String get trainingHistoryDate => 'तारीख';

  @override
  String trainingSessionSet(int number) {
    return 'सेट $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$count में से $set';
  }

  @override
  String trainingManualTitle(int number) {
    return 'सेट $number — हाथ से दर्ज करें';
  }

  @override
  String get trainingManualWeight => 'वज़न';

  @override
  String get trainingSessionRepsUnit => 'रेप';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'पिछली बार: $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'हाथ से दर्ज करें';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'पिछली बार $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set: कैसा लगा?';
  }

  @override
  String get trainingRatingEasy => 'आसान';

  @override
  String get trainingRatingRight => 'बिल्कुल सही';

  @override
  String get trainingRatingHard => 'बहुत भारी';

  @override
  String get trainingRestTitle => 'आराम';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return 'सेट $number से पहले $rest';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return '$time बाकी';
  }

  @override
  String trainingRestShorten(int seconds) {
    return '$seconds सेकंड घटाएँ';
  }

  @override
  String trainingRestExtend(int seconds) {
    return '$seconds सेकंड बढ़ाएँ';
  }

  @override
  String get trainingRestSkip => 'छोड़ें';

  @override
  String get trainingRestCompleted => 'आराम पूरा';

  @override
  String trainingWheelWeight(int number) {
    return 'सेट $number: वज़न';
  }

  @override
  String trainingWheelReps(int number) {
    return 'सेट $number: रेप';
  }

  @override
  String get trainingSessionProgress => 'व्यायाम की प्रगति';

  @override
  String get trainingSessionAllExercisesDone => 'सभी व्यायाम पूरे हो गए';

  @override
  String get trainingSessionExerciseDone => 'व्यायाम पूरा हुआ';

  @override
  String trainingSessionNextExercise(String name) {
    return 'आगे: $name';
  }

  @override
  String get trainingSessionNext => 'आगे';

  @override
  String get trainingSessionNow => 'अभी';

  @override
  String get trainingSessionToday => 'आज';

  @override
  String get kpiMeasurementsTitle => 'आने वाले माप';

  @override
  String get kpiMeasurementsChoice => 'आप क्या माप रहे हैं?';

  @override
  String get kpiMeasurementsWaist => 'कमर का घेरा';

  @override
  String get kpiMeasurementsCircumferences => 'बाँह, छाती, जाँघ';

  @override
  String get kpiMeasurementsSummary => 'सारांश';

  @override
  String get kpiMeasurementsWeightToday => 'आज का वज़न';

  @override
  String get kpiMeasurementsWaistToday => 'आज का कमर का घेरा';

  @override
  String get kpiMeasurementsCircumferencesToday => 'आज की बाँह, छाती और जाँघ';

  @override
  String kpiMeasurementsPrevious(String amount, String date) {
    return 'पिछली बार: $amount ($date)';
  }

  @override
  String get kpiMeasurementsOptional =>
      'आज जो माप ले रहे हैं, उन्हें दर्ज करें। खाली फ़ील्ड छोड़ दिए जाएँगे।';

  @override
  String get kpiMeasurementsPreviousHint =>
      'धूसर रंग के अंक आपके पिछले माप हैं।';

  @override
  String get kpiMeasurementsLoadFailed => 'माप लोड नहीं हो सके।';

  @override
  String get kpiMeasurementsSaveFailed =>
      'माप सहेजा नहीं जा सका। फिर कोशिश करें।';

  @override
  String get kpiMeasurementsOverdue => 'समय निकल गया';

  @override
  String get kpiMeasurementsToday => 'आज';

  @override
  String kpiMeasurementsDueIn(int days) {
    return '$days दिन में';
  }

  @override
  String get kpiMeasurementsNoneScheduled => 'कुछ तय नहीं है।';

  @override
  String get kpiMeasurementsAdd => 'माप जोड़ें';

  @override
  String kpiMeasurementFieldLabel(String name, String unit) {
    return '$name, $unit';
  }

  @override
  String get kpiBodyTitle => 'शरीर';

  @override
  String get kpiBodyNow => 'अभी';

  @override
  String get kpiBodyFirstMeasurement => 'पहला माप';

  @override
  String kpiBodyStartDate(String date) {
    return 'शुरुआत $date';
  }

  @override
  String get kpiBodyAtStart => 'शुरुआत में';

  @override
  String get kpiBodyWeight => 'शरीर का वज़न';

  @override
  String get kpiBodyNoMeasurement => 'कोई माप नहीं';

  @override
  String kpiBodyBaseline(String label, String amount) {
    return '$label: $amount';
  }

  @override
  String get kpiBodyWaist => 'कमर';

  @override
  String get kpiBodyArm => 'बाँह';

  @override
  String get kpiBodyChest => 'छाती';

  @override
  String get kpiBodyThigh => 'जाँघ';

  @override
  String get kpiOverviewTitle => 'पूरा KPI व्यू';

  @override
  String get kpiOverviewSubtitle => 'एक ही पेज पर सभी मेट्रिक';

  @override
  String get kpiOverviewSetStart =>
      'प्रोफ़ाइल में KPI सेटिंग से प्लान की शुरुआत तय करें';

  @override
  String kpiOverviewStartsOn(String date) {
    return 'प्लान $date से शुरू होगा';
  }

  @override
  String kpiOverviewPlanComplete(int weeks) {
    return 'प्लान के $weeks हफ़्ते पूरे';
  }

  @override
  String kpiOverviewPlanWeek(int week, int total) {
    return '$total में से हफ़्ता $week';
  }

  @override
  String get kpiOverviewMeasurement => 'माप';

  @override
  String get kpiOverviewLoadFailed => 'KPI का डेटा लोड नहीं हो सका।';

  @override
  String get kpiTrainingProgressTitle => 'वर्कआउट की प्रगति';

  @override
  String kpiTrainingProgressLegend(int percent) {
    return 'हरा: पिछली बार से कम से कम $percent% व्यायामों में सुधार';
  }

  @override
  String get kpiTrainingProgressLoadFailed => 'वर्कआउट लोड नहीं हो सके।';

  @override
  String get kpiTrainingSkipped => 'वर्कआउट छूट गया';

  @override
  String get kpiTrainingFirst => 'पहला वर्कआउट — अच्छी शुरुआत';

  @override
  String kpiTrainingImproved(int better, int total) {
    return 'प्रगति — $total में से $better व्यायामों में सुधार';
  }

  @override
  String kpiTrainingNotImproved(int better, int total) {
    return 'प्रगति नहीं — $total में से $better व्यायामों में सुधार';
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
  String get kpiTrainingExtra => 'एक्स्ट्रा वर्कआउट';

  @override
  String kpiTrainingExtraPlan(String plan) {
    return '$plan, एक्स्ट्रा';
  }

  @override
  String get kpiTrainingProgressEmpty =>
      'पहले वर्कआउट के बाद उसका संकेतक यहाँ दिखेगा।';

  @override
  String kpiChartSemanticLabel(String name) {
    return '$name: चार्ट';
  }

  @override
  String get kpiChartAwaitingMeasurement =>
      'पहले माप के बाद यहाँ चार्ट दिखेगा।';

  @override
  String get kpiNoMeasurements => 'कोई माप नहीं';

  @override
  String kpiWeightLatest(String amount, String date) {
    return 'पिछला माप: $amount, $date';
  }

  @override
  String get kpiReferenceMeasurement => 'तुलना का माप';

  @override
  String kpiWeightChangeSince(String amount, String date) {
    return '$date से $amount';
  }

  @override
  String kpiWeightPoint(String date, String amount) {
    return '$date: $amount';
  }

  @override
  String get kpiCircumferencesTitle => 'घेरे';

  @override
  String kpiCircumferencesLatest(String date) {
    return 'तुलना के माप से बदलाव · पिछला माप $date';
  }

  @override
  String get kpiCircumferencesReference => 'तुलना';

  @override
  String get kpiCircumferencesChart => 'घेरों में बदलाव';

  @override
  String kpiCircumferencesReading(String part, String amount, String change) {
    return '$part $amount, $change';
  }

  @override
  String get kpiCircumferencesWaistLimits => 'कमर की सीमाएँ';

  @override
  String get kpiCircumferencesOtherLimits => 'बाँह, छाती और जाँघ की सीमाएँ';

  @override
  String get kpiPhotosAddFailed => 'फ़ोटो जोड़ी नहीं जा सकीं।';

  @override
  String get kpiPhotosDeleteFailed => 'फ़ोटो हटाई नहीं जा सकी।';

  @override
  String get kpiPhotosDeleteTitle => 'फ़ोटो हटाएँ?';

  @override
  String get kpiPhotosDeleteMessage =>
      'हटाने के बाद फ़ोटो वापस नहीं लाई जा सकती।';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get kpiPhotosTab => 'फ़ोटो';

  @override
  String get kpiPhotosDaily => 'रोज़';

  @override
  String kpiPhotosEveryDays(int days) {
    return 'हर $days दिन';
  }

  @override
  String kpiPhotosEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'हर $weeks हफ़्ते',
      one: 'हर हफ़्ते',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosCount(int photos, int sessions) {
    return '$sessions सेशन की $photos फ़ोटो';
  }

  @override
  String kpiPhotosFromDate(String date) {
    return '$date की फ़ोटो';
  }

  @override
  String kpiPhotosLast(String date) {
    return 'पिछली बार $date';
  }

  @override
  String get kpiPhotosEmpty => 'पहली फ़ोटो के बाद यहाँ गैलरी दिखेगी।';

  @override
  String get kpiPhotosStart => 'शुरुआत';

  @override
  String get kpiPhotosNow => 'अभी';

  @override
  String get kpiPhotosAllSessions => 'सभी सेशन';

  @override
  String get kpiPhotosHide => 'छिपाएँ';

  @override
  String kpiPhotosComparisonLabel(String side, int number, String date) {
    return '$side: $date की फ़ोटो $number';
  }

  @override
  String get kpiPhotosBeforePlan => 'प्लान से पहले';

  @override
  String kpiPhotosPlanWeek(int week) {
    return 'हफ़्ता $week';
  }

  @override
  String get kpiPhotosOlder => 'पुरानी फ़ोटो';

  @override
  String get kpiPhotosNewer => 'नई फ़ोटो';

  @override
  String kpiPhotosDateLabel(int number, String date) {
    return '$date की फ़ोटो $number';
  }

  @override
  String kpiPhotosHiddenLabel(String note) {
    return 'फ़ोटो छिपी हैं ($note)। दिखाने के लिए बाएँ स्वाइप करें।';
  }

  @override
  String get kpiPhotosRelease => 'छोड़ें';

  @override
  String get kpiPhotosKeepSliding => 'और खींचें';

  @override
  String get kpiPhotosSlideLeft => 'दिखाने के लिए बाएँ स्वाइप करें';

  @override
  String get kpiStrengthTitle => 'ताकत';

  @override
  String get kpiStrengthTable => 'टेबल';

  @override
  String get kpiStrengthChart => 'चार्ट';

  @override
  String get kpiStrengthTableNote => 'सभी सेट, सबसे नया वर्कआउट पहले';

  @override
  String get kpiStrengthChartNote =>
      'हर वर्कआउट का सबसे ज़्यादा वज़न और उस वज़न पर रेप';

  @override
  String get kpiStrengthEmpty => 'पहले वर्कआउट के बाद यहाँ नतीजे दिखेंगे।';

  @override
  String get kpiStrengthView => 'व्यू';

  @override
  String get kpiStrengthBothPlans => 'दोनों';

  @override
  String get kpiStrengthChartHint =>
      'व्यायाम की लाइन उभारने और रेप देखने के लिए उस पर टैप करें। वर्कआउट का नतीजा पढ़ने के लिए चार्ट पर उँगली खिसकाएँ।';

  @override
  String get kpiStrengthChartLabel => 'हर वर्कआउट का सबसे ज़्यादा वज़न';

  @override
  String kpiStrengthChartReading(String date, String plans, String results) {
    return '$date, $plans: $results';
  }

  @override
  String get kpiStrengthHigherWeight => 'पिछले वर्कआउट से ज़्यादा वज़न';

  @override
  String get kpiStrengthExercise => 'व्यायाम';

  @override
  String get kpiStrengthMissingResult => 'कोई नतीजा नहीं';

  @override
  String kpiStrengthImprovedResult(String results) {
    return 'पिछली बार से ज़्यादा: $results';
  }

  @override
  String get commonHourUnit => 'घं.';

  @override
  String get commonMinuteUnit => 'मि.';

  @override
  String homeAreaState(String name, String status) {
    return '$name: $status';
  }

  @override
  String get trainingRestChannelName => 'आराम खत्म';

  @override
  String get trainingRestChannelDescription =>
      'जब ऐप बैकग्राउंड में हो और सेट के बीच का आराम खत्म हो जाए।';

  @override
  String get trainingRestNotificationTitle => 'आराम खत्म हुआ';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'सेट $set का समय: $exercise।';
  }

  @override
  String trainingCountdownTitle(String exercise) {
    return 'आराम · $exercise';
  }

  @override
  String get trainingCountdownOver => 'आराम खत्म हुआ';

  @override
  String get trainingCountdownNow => 'अभी';

  @override
  String get trainingCountdownNext => 'अगला';

  @override
  String trainingCountdownSet(int number) {
    return 'सेट $number';
  }

  @override
  String trainingCountdownSetNow(int number) {
    return 'सेट $number का समय';
  }

  @override
  String trainingCountdownTrackLabel(int number, int count) {
    return '$count में से सेट $number से पहले आराम';
  }

  @override
  String trainingCountdownTrackOverLabel(int number, int count) {
    return '$count में से सेट $number का समय';
  }

  @override
  String get demoFrameAbout =>
      'फ़ोन के लिए एक ऐप, जो जिम में नतीजे पाने में आपकी मदद करता है। यह दिन-ब-दिन ट्रेनिंग, नींद, आहार और शरीर के माप का ध्यान रखता है।';

  @override
  String get demoFrameNote =>
      'यह नमूना डेटा वाला डेमो है। आप जो भी बदलते हैं, वह सिर्फ़ इसी ब्राउज़र में रहता है।';

  @override
  String get demoFramePhoneTitle => 'फ़ोन';

  @override
  String get demoFrameLanguageTitle => 'भाषा';

  @override
  String get demoFrameCodeLink => 'GitHub पर कोड';
}
