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
  String get commonRemove => 'हटाएं';

  @override
  String get commonChoose => 'चुनें';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonSettingsLoadFailed => 'सेटिंग लोड नहीं हो सकीं।';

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
