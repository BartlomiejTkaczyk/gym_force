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
}
