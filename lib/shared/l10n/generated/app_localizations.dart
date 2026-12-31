import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pl'),
    Locale('pt'),
  ];

  /// The back button in the header of a screen.
  ///
  /// In pl, this message translates to:
  /// **'Wróć'**
  String get commonBack;

  /// Closes a dialog without doing anything.
  ///
  /// In pl, this message translates to:
  /// **'Anuluj'**
  String get commonCancel;

  /// Confirms, in a dialog or a form, what the user typed in.
  ///
  /// In pl, this message translates to:
  /// **'Zapisz'**
  String get commonSave;

  /// The action in the message at the bottom of the screen that takes back what was just done.
  ///
  /// In pl, this message translates to:
  /// **'Cofnij'**
  String get commonUndo;

  /// A button that adds what the user picked or typed in.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj'**
  String get commonAdd;

  /// Confirms, in a dialog, removing something for good.
  ///
  /// In pl, this message translates to:
  /// **'Usuń'**
  String get commonRemove;

  /// Shown in a settings field that has no value yet, e.g. a date not set.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz'**
  String get commonChoose;

  /// Tries again to load what failed to load.
  ///
  /// In pl, this message translates to:
  /// **'Spróbuj ponownie'**
  String get commonRetry;

  /// Shown on a settings screen when its settings could not be read.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać ustawień.'**
  String get commonSettingsLoadFailed;

  /// Shown at the bottom of the screen when a change the user made could not be stored.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się zapisać zmiany.'**
  String get commonChangeSaveFailed;

  /// For screen readers: the minus button next to a number in the settings.
  ///
  /// In pl, this message translates to:
  /// **'{label}: mniej'**
  String commonStepperLess(String label);

  /// For screen readers: the plus button next to a number in the settings.
  ///
  /// In pl, this message translates to:
  /// **'{label}: więcej'**
  String commonStepperMore(String label);

  /// Monday in two letters, under a day's column or on a day to pick. Three or four in a language where two would not tell the days apart; never more, the place is narrow.
  ///
  /// In pl, this message translates to:
  /// **'Pn'**
  String get commonWeekdayShortMonday;

  /// Tuesday in two letters.
  ///
  /// In pl, this message translates to:
  /// **'Wt'**
  String get commonWeekdayShortTuesday;

  /// Wednesday in two letters.
  ///
  /// In pl, this message translates to:
  /// **'Śr'**
  String get commonWeekdayShortWednesday;

  /// Thursday in two letters.
  ///
  /// In pl, this message translates to:
  /// **'Cz'**
  String get commonWeekdayShortThursday;

  /// Friday in two letters.
  ///
  /// In pl, this message translates to:
  /// **'Pt'**
  String get commonWeekdayShortFriday;

  /// Saturday in two letters.
  ///
  /// In pl, this message translates to:
  /// **'Sb'**
  String get commonWeekdayShortSaturday;

  /// Sunday in two letters.
  ///
  /// In pl, this message translates to:
  /// **'Nd'**
  String get commonWeekdayShortSunday;

  /// The name of the Sleep Area, under its Pebble on Home and above its Tiles.
  ///
  /// In pl, this message translates to:
  /// **'Sen'**
  String get sleepAreaName;

  /// The name of the Food Area: water, calories and supplements.
  ///
  /// In pl, this message translates to:
  /// **'Jedzenie'**
  String get foodAreaName;

  /// The name of the Training Area.
  ///
  /// In pl, this message translates to:
  /// **'Trening'**
  String get trainingAreaName;

  /// The name of the Area with the body measurements and progress (key performance indicators).
  ///
  /// In pl, this message translates to:
  /// **'KPI'**
  String get kpiAreaName;

  /// A colour a supplement can be drawn in, to choose when setting how it looks.
  ///
  /// In pl, this message translates to:
  /// **'Fioletowy'**
  String get supplementColorViolet;

  /// A supplement colour: fuchsia.
  ///
  /// In pl, this message translates to:
  /// **'Purpurowy'**
  String get supplementColorFuchsia;

  /// A supplement colour: a muted red.
  ///
  /// In pl, this message translates to:
  /// **'Czerwony'**
  String get supplementColorRose;

  /// A supplement colour.
  ///
  /// In pl, this message translates to:
  /// **'Pomarańczowy'**
  String get supplementColorOrange;

  /// A supplement colour: a muted yellow.
  ///
  /// In pl, this message translates to:
  /// **'Żółty'**
  String get supplementColorAmber;

  /// A supplement colour.
  ///
  /// In pl, this message translates to:
  /// **'Zielony'**
  String get supplementColorGreen;

  /// A supplement colour: teal.
  ///
  /// In pl, this message translates to:
  /// **'Morski'**
  String get supplementColorTeal;

  /// A supplement colour: a muted blue.
  ///
  /// In pl, this message translates to:
  /// **'Niebieski'**
  String get supplementColorSky;

  /// A form a supplement comes in, to choose when setting how it looks.
  ///
  /// In pl, this message translates to:
  /// **'Kapsułka'**
  String get supplementShapeCapsule;

  /// A supplement form: a soft gel capsule.
  ///
  /// In pl, this message translates to:
  /// **'Kapsułka miękka'**
  String get supplementShapeSoftgel;

  /// A supplement form: a round tablet.
  ///
  /// In pl, this message translates to:
  /// **'Tabletka'**
  String get supplementShapeTablet;

  /// A supplement form: an oblong tablet.
  ///
  /// In pl, this message translates to:
  /// **'Tabletka podłużna'**
  String get supplementShapeCaplet;

  /// A supplement form: a gummy.
  ///
  /// In pl, this message translates to:
  /// **'Żelek'**
  String get supplementShapeGummy;

  /// A supplement form: a powder taken by the scoop.
  ///
  /// In pl, this message translates to:
  /// **'Proszek'**
  String get supplementShapeScoop;

  /// A supplement form: drops.
  ///
  /// In pl, this message translates to:
  /// **'Krople'**
  String get supplementShapeDrop;

  /// The greeting at the top of Home, at any time of day. When the profile has a first name, the app adds a comma and the name after it.
  ///
  /// In pl, this message translates to:
  /// **'Dzień dobry'**
  String get homeGreeting;

  /// For screen readers: the round button with the user's initials at the top of Home, which opens the profile.
  ///
  /// In pl, this message translates to:
  /// **'Twój profil'**
  String get homeProfileButton;

  /// For screen readers: the bar of Pebbles at the bottom of Home, one for each Area (Sleep, Food, Training, KPI).
  ///
  /// In pl, this message translates to:
  /// **'Obszary dnia'**
  String get homeAreasLabel;

  /// For screen readers: a day in the week strip on Home, with how many of its goals were met, e.g. "Pt 27: 4 z 5 celów".
  ///
  /// In pl, this message translates to:
  /// **'{day}: {met} z {needed, plural, one{{needed} celu} other{{needed} celów}}'**
  String homeWeekDayGoals(String day, int met, int needed);

  /// Shown in place of an Area's Tiles on a day in the past, under the date.
  ///
  /// In pl, this message translates to:
  /// **'Ten dzień się skończył, jego wynik jest już ustalony.'**
  String get homeDayEnded;

  /// Button on a day in the past that goes back to today.
  ///
  /// In pl, this message translates to:
  /// **'Wróć do dziś'**
  String get homeBackToToday;

  /// Status of an Area today: there is nothing to do in it.
  ///
  /// In pl, this message translates to:
  /// **'Nic nie trzeba robić'**
  String get homePebbleNothingNeeded;

  /// Status of an Area on a day that is over: there was nothing to do in it.
  ///
  /// In pl, this message translates to:
  /// **'Nic do zrobienia'**
  String get homePebbleNothingToDo;

  /// Status of an Area: something is still to be done.
  ///
  /// In pl, this message translates to:
  /// **'Wymaga akcji'**
  String get homePebbleNeedsAction;

  /// Status of an Area: it is being done, e.g. a training under way.
  ///
  /// In pl, this message translates to:
  /// **'W trakcie'**
  String get homePebbleInProgress;

  /// Status of an Area today: everything is done.
  ///
  /// In pl, this message translates to:
  /// **'Właśnie zrobione'**
  String get homePebbleJustDone;

  /// Status of an Area on a day that is over: everything was done.
  ///
  /// In pl, this message translates to:
  /// **'Zrobione'**
  String get homePebbleDone;

  /// Status of an Area: moved to later, e.g. a training moved to another day.
  ///
  /// In pl, this message translates to:
  /// **'Odłożone'**
  String get homePebblePostponed;

  /// Status of an Area: it was not done.
  ///
  /// In pl, this message translates to:
  /// **'Niewykonane'**
  String get homePebbleMissed;

  /// Shown in place of a Sleep Tile when the nights or the sleep settings could not be read.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać nocy.'**
  String get sleepNightsLoadFailed;

  /// The name of a night, by the short names of the day it starts on and the day it ends on: the title of the night card, of the dialog to type a night in, and a night's name for screen readers.
  ///
  /// In pl, this message translates to:
  /// **'Noc {days}'**
  String sleepNightTitle(String days);

  /// Under the name of a night on the night card: the date the user wakes up on. A caption, so in small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'pobudka {date}'**
  String sleepNightWakeDate(String date);

  /// Under the name of the night in the dialog to type a night in, when it is the night going on or the one to come.
  ///
  /// In pl, this message translates to:
  /// **'pobudka {date}, bieżąca noc'**
  String sleepNightEntryCurrentWakeDate(String date);

  /// In the dialog to type a night in: the name of the time of falling asleep, over the time and as the title of the clock to pick it on.
  ///
  /// In pl, this message translates to:
  /// **'Zaśnięcie'**
  String get sleepNightEntryAsleepLabel;

  /// In the dialog to type a night in: the name of the time of waking up, over the time and as the title of the clock to pick it on.
  ///
  /// In pl, this message translates to:
  /// **'Pobudka'**
  String get sleepNightEntryWokeLabel;

  /// In the dialog to type a night in, under the empty time of waking up: the time the sleep goal would be met at.
  ///
  /// In pl, this message translates to:
  /// **'planowana {time}'**
  String sleepNightEntryPlannedHint(String time);

  /// In the dialog to type a night in, when the night going on is left without the time of waking up. The parameter is the name of the button that ends the night.
  ///
  /// In pl, this message translates to:
  /// **'Bez pobudki noc trwa dalej. Zakończysz ją przyciskiem „{button}”.'**
  String sleepNightEntryNoWake(String button);

  /// In the dialog to type a night in: how long the night comes to, shown in bold, and what part of the sleep goal that is.
  ///
  /// In pl, this message translates to:
  /// **'Razem {duration}, {percent}% celu.'**
  String sleepNightEntryTotal(String duration, int percent);

  /// In the dialog to type a night in: a night that is over cannot be saved without the time of waking up.
  ///
  /// In pl, this message translates to:
  /// **'Podaj godzinę pobudki.'**
  String get sleepNightEntryWakeMissing;

  /// In the dialog to type a night in: the time of waking up is the time of falling asleep or a little before it.
  ///
  /// In pl, this message translates to:
  /// **'Pobudka musi być po zaśnięciu.'**
  String get sleepNightEntryWakeNotAfterAsleep;

  /// In the dialog to type a night in: the two times make a night longer than the longest one that can be typed in.
  ///
  /// In pl, this message translates to:
  /// **'Wychodzi ponad {duration} snu. Sprawdź obie godziny.'**
  String sleepNightEntryTooLong(String duration);

  /// In the dialog to type a night in: the time of waking up is still ahead.
  ///
  /// In pl, this message translates to:
  /// **'Pobudka nie może być później niż teraz.'**
  String get sleepNightEntryWakeAhead;

  /// Shown at the bottom of the screen after a night typed in by hand was saved with the time of falling asleep only.
  ///
  /// In pl, this message translates to:
  /// **'Zapisano zaśnięcie o {time}'**
  String sleepNightSavedAsleep(String time);

  /// Shown at the bottom of the screen after a whole night typed in by hand was saved: the short names of its two days and how long it was.
  ///
  /// In pl, this message translates to:
  /// **'Zapisano noc {days}: {duration}'**
  String sleepNightSaved(String days, String duration);

  /// For screen readers: said in place of a time of a night that is not known yet.
  ///
  /// In pl, this message translates to:
  /// **'brak'**
  String get sleepNoTime;

  /// For screen readers: said in place of how long a night was, when the night has no entry.
  ///
  /// In pl, this message translates to:
  /// **'brak wpisu'**
  String get sleepNoEntry;

  /// For screen readers: after a time of a night or a night in the chart, says that a tap opens the dialog to type it in.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz ręcznie.'**
  String get sleepTypeInHint;

  /// At the top right of the night card: the sleep goal. A caption, so in small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'cel: {duration} snu'**
  String sleepNightTileGoal(String duration);

  /// On the night card after the user went to bed, under the countdown: when they are taken to have fallen asleep.
  ///
  /// In pl, this message translates to:
  /// **'Czas snu zacznie się liczyć o {time}.'**
  String sleepNightTileFallingCaption(String time);

  /// On the night card while the user is asleep, under the time slept so far.
  ///
  /// In pl, this message translates to:
  /// **'Tyle już śpisz.'**
  String get sleepNightTileSleepingCaption;

  /// On the night card while the user is asleep, once the time slept reaches the sleep goal.
  ///
  /// In pl, this message translates to:
  /// **'Cel {duration} osiągnięty.'**
  String sleepNightTileGoalReached(String duration);

  /// On the night card in the evening, before the user goes to bed: the time the sleep goal would be met at if they went now.
  ///
  /// In pl, this message translates to:
  /// **'Idąc spać teraz, wyśpisz się do {time}.'**
  String sleepNightTileBedNowCaption(String time);

  /// On the night card during the day, when the night that ended this morning has no entry.
  ///
  /// In pl, this message translates to:
  /// **'Ta noc nie ma jeszcze wpisu. Dotknij godziny, żeby ją wpisać.'**
  String get sleepNightTileEmptyCaption;

  /// The button at the bottom of the night card that starts the night, under a moon. Said by the user about themselves. One line, about 20 letters at most.
  ///
  /// In pl, this message translates to:
  /// **'Idę spać'**
  String get sleepNightTileBedButton;

  /// The button at the bottom of the night card that ends the night, under a sun. Said by the user about themselves. One line, about 20 letters at most.
  ///
  /// In pl, this message translates to:
  /// **'Wstaję'**
  String get sleepNightTileWakeButton;

  /// On the night card once the night has ended, over three answers: bad, normal, good.
  ///
  /// In pl, this message translates to:
  /// **'Jak się spało?'**
  String get sleepNightTileRatingQuestion;

  /// For screen readers: an answer to how the night felt, the worst of three.
  ///
  /// In pl, this message translates to:
  /// **'Źle'**
  String get sleepRatingBad;

  /// For screen readers: an answer to how the night felt, the middle one of three.
  ///
  /// In pl, this message translates to:
  /// **'Normalnie'**
  String get sleepRatingNormal;

  /// For screen readers: an answer to how the night felt, the best of three.
  ///
  /// In pl, this message translates to:
  /// **'Dobrze'**
  String get sleepRatingGood;

  /// On the night card, under the time of falling asleep at the left end of the night's bar. A caption 64 pixels wide: about 11 small letters at most.
  ///
  /// In pl, this message translates to:
  /// **'zaśnięcie'**
  String get sleepNightTileAsleepLabel;

  /// On the night card, under the time of waking up at the right end of the night's bar. A caption 64 pixels wide: about 11 small letters at most.
  ///
  /// In pl, this message translates to:
  /// **'pobudka'**
  String get sleepNightTileWokeLabel;

  /// On the night card, under the time of waking up while it is only the one the sleep goal asks for. A caption 64 pixels wide: about 11 small letters at most.
  ///
  /// In pl, this message translates to:
  /// **'planowana'**
  String get sleepNightTilePlannedLabel;

  /// For screen readers: the time of falling asleep on the night card. The parameter is the time, or the words for a time not known yet.
  ///
  /// In pl, this message translates to:
  /// **'Godzina zaśnięcia: {time}.'**
  String sleepNightTileAsleepTime(String time);

  /// For screen readers: the time of waking up on the night card. The parameter is the time, or the words for a time not known yet.
  ///
  /// In pl, this message translates to:
  /// **'Godzina pobudki: {time}.'**
  String sleepNightTileWokeTime(String time);

  /// For screen readers: the time of waking up the sleep goal asks for, on the night card while the night goes on.
  ///
  /// In pl, this message translates to:
  /// **'Planowana godzina pobudki: {time}.'**
  String sleepNightTilePlannedWokeTime(String time);

  /// For screen readers: after the time of waking up on the night card, while it cannot be typed in yet.
  ///
  /// In pl, this message translates to:
  /// **'Najpierw zaśnij.'**
  String get sleepNightTileFallAsleepFirst;

  /// On the night card after the user went to bed: the time left until they are taken to have fallen asleep, in a chip. The time is shown larger. In small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'zaśniesz za {time}'**
  String sleepNightTileCountdown(String time);

  /// For screen readers: the countdown chip on the night card, in whole minutes.
  ///
  /// In pl, this message translates to:
  /// **'Zaśniesz za {minutes} min'**
  String sleepNightTileCountdownSpoken(int minutes);

  /// For screen readers: the "−10" button beside the countdown on the night card. Said by the user about themselves.
  ///
  /// In pl, this message translates to:
  /// **'Zasnę szybciej: 10 minut mniej'**
  String get sleepNightTileSoonerButton;

  /// For screen readers: the "+10" button beside the countdown on the night card. Said by the user about themselves.
  ///
  /// In pl, this message translates to:
  /// **'Zasnę później: 10 minut więcej'**
  String get sleepNightTileLaterButton;

  /// The title of the Tile with the chart of the last nights.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{Ostatnia noc} few{Ostatnie {count} noce} many{Ostatnie {count} nocy} other{Ostatnie {count} nocy}}'**
  String sleepRecentNightsTitle(int count);

  /// Beside the title of the Tile with the last nights: how long they were on average. Short: it shares a line with the title and the goal. In small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'średnio {duration}'**
  String sleepRecentNightsAverage(String duration);

  /// Beside the title of the Tile with the last nights: the sleep goal. Short: it shares a line with the title and the average. In small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'cel {duration}'**
  String sleepRecentNightsGoal(String duration);

  /// For screen readers: the chart of the last nights, each a column from falling asleep to waking up.
  ///
  /// In pl, this message translates to:
  /// **'Godziny snu w ostatnich nocach'**
  String get sleepRecentNightsChartLabel;

  /// Under the chart of the last nights: what a tap on a column does.
  ///
  /// In pl, this message translates to:
  /// **'Dotknij słupka, żeby wpisać albo poprawić noc.'**
  String get sleepRecentNightsHint;

  /// For screen readers: a night in the chart of the last nights, by its name, with how long it was or the words for a night without an entry.
  ///
  /// In pl, this message translates to:
  /// **'{night}: {value}.'**
  String sleepRecentNightsColumn(String night, String value);

  /// After a large number on a Food Tile: the goal it is counted against, with its unit, e.g. "z 2200 kcal" after the calories eaten. A caption, so in small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'z {amount}'**
  String foodGoalOf(String amount);

  /// The title of the Tile with the calories and the macronutrients eaten today.
  ///
  /// In pl, this message translates to:
  /// **'Kalorie i makro'**
  String get foodNutritionTileTitle;

  /// Shown on the calories Tile when the calories and macronutrients could not be read.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać kalorii i makroskładników.'**
  String get foodNutritionLoadFailed;

  /// The name of the calories, beside the field to type them in.
  ///
  /// In pl, this message translates to:
  /// **'Kalorie'**
  String get foodCalories;

  /// For screen readers: the name of the ring on the plate that sets the calories eaten today.
  ///
  /// In pl, this message translates to:
  /// **'Zjedzone kalorie'**
  String get foodCaloriesEatenLabel;

  /// For screen readers: the calories eaten today, with their unit.
  ///
  /// In pl, this message translates to:
  /// **'Zjedzone kalorie: {amount}'**
  String foodCaloriesEaten(String amount);

  /// A macronutrient, under its half circle on the calories Tile. One line about 90 pixels wide: 13 letters at most.
  ///
  /// In pl, this message translates to:
  /// **'Białko'**
  String get foodMacroProtein;

  /// A macronutrient, under its half circle on the calories Tile. One line about 90 pixels wide: 13 letters at most.
  ///
  /// In pl, this message translates to:
  /// **'Tłuszcze'**
  String get foodMacroFat;

  /// A macronutrient, under its half circle on the calories Tile. One line about 90 pixels wide: 13 letters at most.
  ///
  /// In pl, this message translates to:
  /// **'Węglowodany'**
  String get foodMacroCarbs;

  /// For screen readers: the name of a macronutrient's half circle, which sets the grams eaten today.
  ///
  /// In pl, this message translates to:
  /// **'{macro}, zjedzone gramy'**
  String foodMacroEatenLabel(String macro);

  /// The button on the calories Tile that sets the calories and every macronutrient to its goal for today.
  ///
  /// In pl, this message translates to:
  /// **'Warunki spełnione'**
  String get foodNutritionMetButton;

  /// Shown at the bottom of the screen after the calories and macronutrients were set to their goals with one tap.
  ///
  /// In pl, this message translates to:
  /// **'Kalorie i makro ustawione na cel.'**
  String get foodNutritionGoalSet;

  /// The button on the calories Tile that opens the dialog to type the calories and macronutrients in, and the title of that dialog.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj ręcznie'**
  String get foodNutritionEditButton;

  /// Under the title of the dialog to type the calories and macronutrients in: what the numbers are.
  ///
  /// In pl, this message translates to:
  /// **'Zjedzone dziś do tej pory'**
  String get foodNutritionEditSubtitle;

  /// In the dialog to type the calories and macronutrients in, beside a bar: the goal, without its unit. A caption, so short and in small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'cel {amount}'**
  String foodNutritionEditGoal(String amount);

  /// For screen readers: a field in the dialog to type the calories and macronutrients in, by its name and its goal with the unit.
  ///
  /// In pl, this message translates to:
  /// **'{name}, cel {amount}'**
  String foodNutritionEditFieldLabel(String name, String amount);

  /// For screen readers: what to type in a field of the dialog for calories and macronutrients, when what is there cannot be saved.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz liczbę całkowitą do {max}'**
  String foodNutritionEditWholeHint(String max);

  /// The title of the Tile with today's supplements.
  ///
  /// In pl, this message translates to:
  /// **'Suplementy'**
  String get foodSupplementsTileTitle;

  /// Shown on the supplements Tile when the user has no supplements. Profile is the screen with the settings.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz suplementów – dodasz je w Profilu.'**
  String get foodSupplementsEmpty;

  /// Shown on the supplements Tile when the supplements could not be read.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać suplementów.'**
  String get foodSupplementsLoadFailed;

  /// On the supplements Tile, after the large number of supplements taken today: how many there are. A caption, so in small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'z {count} wzięte'**
  String foodSupplementsTakenOf(int count);

  /// For screen readers: how many of today's supplements are taken.
  ///
  /// In pl, this message translates to:
  /// **'{done} z {count} wzięte'**
  String foodSupplementsTaken(int done, int count);

  /// A small chip on a supplement's card once it is taken today. In small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'wzięte'**
  String get foodSupplementTaken;

  /// For screen readers: the time of a supplement's reminder, on its card.
  ///
  /// In pl, this message translates to:
  /// **'przypomnienie o {time}'**
  String foodSupplementReminder(String time);

  /// The title of the Tile with the water drunk today.
  ///
  /// In pl, this message translates to:
  /// **'Woda'**
  String get foodWaterTileTitle;

  /// Shown on the water Tile when the water drunk could not be read.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać wody.'**
  String get foodWaterLoadFailed;

  /// For screen readers: the water drunk today and the goal, both in litres with the unit.
  ///
  /// In pl, this message translates to:
  /// **'Wypite {drunk} z {goal}'**
  String foodWaterDrunk(String drunk, String goal);

  /// For screen readers: the row of glasses on the water Tile, each filled once it is drunk.
  ///
  /// In pl, this message translates to:
  /// **'Wypite szklanki'**
  String get foodWaterGlassesLabel;

  /// For screen readers: one glass on the water Tile, by its number in the row.
  ///
  /// In pl, this message translates to:
  /// **'Szklanka {number}'**
  String foodWaterGlass(int number);

  /// Under the glasses on the water Tile: how many glasses are drunk, to one decimal place, out of the goal.
  ///
  /// In pl, this message translates to:
  /// **'{drunk} z {goal, plural, one{{goal} szklanki} few{{goal} szklanek} many{{goal} szklanek} other{{goal} szklanek}}'**
  String foodWaterGlassesOf(String drunk, int goal);

  /// Under the glasses on the water Tile, at the right: how much one glass holds, with the unit. Short, in small letters where the language allows.
  ///
  /// In pl, this message translates to:
  /// **'jedna to {amount}'**
  String foodWaterGlassSize(String amount);

  /// For screen readers: the two wheels on the water Tile that pick how much water to add.
  ///
  /// In pl, this message translates to:
  /// **'Ile wody dodać'**
  String get foodWaterAddLabel;

  /// For screen readers: the wheel that picks whole litres of water to add.
  ///
  /// In pl, this message translates to:
  /// **'Litry'**
  String get foodWaterLiters;

  /// For screen readers: the wheel that picks millilitres of water to add.
  ///
  /// In pl, this message translates to:
  /// **'Mililitry'**
  String get foodWaterMilliliters;

  /// On the main Profile screen: title.
  ///
  /// In pl, this message translates to:
  /// **'Profil'**
  String get settingProfileTitle;

  /// On the main Profile screen: subtitle.
  ///
  /// In pl, this message translates to:
  /// **'Twoje cele i plany treningowe'**
  String get settingProfileSubtitle;

  /// On the main Profile screen: start date.
  ///
  /// In pl, this message translates to:
  /// **'Pracuję nad sobą od'**
  String get settingProfileStartDate;

  /// Under the Profile start date. The status is the name of the inactive day marker on Home.
  ///
  /// In pl, this message translates to:
  /// **'Dni przed tą datą nie są liczone: ich kropki pokazują „{status}”.'**
  String settingProfileStartNote(String status);

  /// On the main Profile screen: goals title.
  ///
  /// In pl, this message translates to:
  /// **'Cele i ustawienia'**
  String get settingProfileGoalsTitle;

  /// On the main Profile screen: goals note.
  ///
  /// In pl, this message translates to:
  /// **'Zmiany od razu widać na ekranie Start i w treningu.'**
  String get settingProfileGoalsNote;

  /// In the weekly training settings in Profile: plans title.
  ///
  /// In pl, this message translates to:
  /// **'Plany treningowe'**
  String get settingTrainingPlansTitle;

  /// In the weekly training settings in Profile: plans note.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczenia, serie, powtórzenia, opisy i filmy.'**
  String get settingTrainingPlansNote;

  /// The app-generated name of a training plan, with its stable letter (A or B).
  ///
  /// In pl, this message translates to:
  /// **'Trening {letter}'**
  String commonTrainingPlanName(String letter);

  /// When importing training plans from a ZIP file in Profile: plans.
  ///
  /// In pl, this message translates to:
  /// **'Importuj z pliku'**
  String get settingImportPlans;

  /// When importing training plans from a ZIP file in Profile: plans note.
  ///
  /// In pl, this message translates to:
  /// **'Archiwum ZIP z planami A i B'**
  String get settingImportPlansNote;

  /// When importing training plans from a ZIP file in Profile: open failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się otworzyć pliku.'**
  String get settingImportOpenFailed;

  /// When importing training plans from a ZIP file in Profile: replace title. Parameters: count.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{Zastąpić plan?} other{Zastąpić plany?}}'**
  String settingImportReplaceTitle(int count);

  /// Joins the two display names when plans A and B are both imported.
  ///
  /// In pl, this message translates to:
  /// **'{first} i {second}'**
  String settingImportPlanPair(String first, String second);

  /// Confirmation before overwriting plans. Names lists the imported plans; exercises and photos are already formatted counts.
  ///
  /// In pl, this message translates to:
  /// **'{names} z pliku: {exercises}, {photos}. Obecne ćwiczenia tych planów znikną razem ze zdjęciami i zapisanymi seriami.'**
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  );

  /// When importing training plans from a ZIP file in Profile: photo count. Parameters: count.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} zdjęcie} few{{count} zdjęcia} other{{count} zdjęć}}'**
  String settingImportPhotoCount(int count);

  /// When importing training plans from a ZIP file in Profile: replace.
  ///
  /// In pl, this message translates to:
  /// **'Zastąp'**
  String get settingImportReplace;

  /// When importing training plans from a ZIP file in Profile: succeeded. Parameters: names.
  ///
  /// In pl, this message translates to:
  /// **'Zaimportowano: {names}.'**
  String settingImportSucceeded(String names);

  /// When importing training plans from a ZIP file in Profile: failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się zaimportować planów.'**
  String get settingImportFailed;

  /// Identifies the plan and the one-based exercise number in an import error.
  ///
  /// In pl, this message translates to:
  /// **'{plan}, ćwiczenie {exercise}'**
  String settingImportExerciseLocation(String plan, int exercise);

  /// When importing training plans from a ZIP file in Profile: file location.
  ///
  /// In pl, this message translates to:
  /// **'Plik plans.json'**
  String get settingImportFileLocation;

  /// When importing training plans from a ZIP file in Profile: not archive.
  ///
  /// In pl, this message translates to:
  /// **'Ten plik nie jest archiwum ZIP.'**
  String get settingImportNotArchive;

  /// When importing training plans from a ZIP file in Profile: no plans.
  ///
  /// In pl, this message translates to:
  /// **'W archiwum nie ma pliku plans.json z planami.'**
  String get settingImportNoPlans;

  /// When importing training plans from a ZIP file in Profile: unknown format.
  ///
  /// In pl, this message translates to:
  /// **'Plik plans.json nie zawiera planów treningowych w formacie, który ta wersja aplikacji zna.'**
  String get settingImportUnknownFormat;

  /// When importing training plans from a ZIP file in Profile: invalid data. Parameters: location, field.
  ///
  /// In pl, this message translates to:
  /// **'{location}: brak albo błędna wartość „{field}”.'**
  String settingImportInvalidData(String location, String field);

  /// When importing training plans from a ZIP file in Profile: missing photo. Parameters: location, file.
  ///
  /// In pl, this message translates to:
  /// **'{location}: w archiwum nie ma zdjęcia „{file}”.'**
  String settingImportMissingPhoto(String location, String file);

  /// When importing training plans from a ZIP file in Profile: invalid photo. Parameters: location, file.
  ///
  /// In pl, this message translates to:
  /// **'{location}: „{file}” nie jest zdjęciem JPEG, PNG ani WebP albo ma ponad 5 MB.'**
  String settingImportInvalidPhoto(String location, String file);

  /// In sleep settings or its summary in Profile: goal.
  ///
  /// In pl, this message translates to:
  /// **'Cel snu'**
  String get settingSleepGoal;

  /// In sleep settings or its summary in Profile: latency.
  ///
  /// In pl, this message translates to:
  /// **'Czas zasypiania'**
  String get settingSleepLatency;

  /// Short sleep duration containing only minutes. Shown in the sleep settings and the Profile summary.
  ///
  /// In pl, this message translates to:
  /// **'{minutes} min'**
  String commonDurationMinutes(int minutes);

  /// Short sleep duration containing only hours. Shown in the sleep settings and the Profile summary.
  ///
  /// In pl, this message translates to:
  /// **'{hours} h'**
  String commonDurationHours(int hours);

  /// Short sleep duration containing hours and minutes. Shown in the sleep settings and the Profile summary.
  ///
  /// In pl, this message translates to:
  /// **'{hours} h {minutes} min'**
  String commonDurationHoursAndMinutes(int hours, int minutes);

  /// Summary on the Profile link to Sleep settings. Goal and latency are already formatted durations.
  ///
  /// In pl, this message translates to:
  /// **'{goal} snu · zasypianie {latency}'**
  String settingSleepSummary(String goal, String latency);

  /// In the daily food settings in Profile: daily goals.
  ///
  /// In pl, this message translates to:
  /// **'Cele na dzień'**
  String get settingFoodDailyGoals;

  /// In the daily food settings in Profile: glasses per day.
  ///
  /// In pl, this message translates to:
  /// **'Szklanki dziennie'**
  String get settingFoodGlassesPerDay;

  /// In the daily food settings in Profile: glass size.
  ///
  /// In pl, this message translates to:
  /// **'Jedna szklanka'**
  String get settingFoodGlassSize;

  /// In the daily food settings in Profile: daily water.
  ///
  /// In pl, this message translates to:
  /// **'Wypijesz dziennie'**
  String get settingFoodDailyWater;

  /// Summary on the Profile link to Food settings. Calories are in kcal, protein in grams, and glasses is the daily water goal.
  ///
  /// In pl, this message translates to:
  /// **'{calories} kcal · {protein} g białka · {glasses, plural, one{{glasses} szklanka wody} few{{glasses} szklanki wody} other{{glasses} szklanek wody}}'**
  String settingFoodSummary(String calories, String protein, int glasses);

  /// In the supplement editor in Profile: look note.
  ///
  /// In pl, this message translates to:
  /// **'Stuknij rysunek, żeby wybrać kształt i kolor.'**
  String get settingSupplementLookNote;

  /// In the supplement editor in Profile: add.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj suplement'**
  String get settingSupplementAdd;

  /// In the supplement editor in Profile: new.
  ///
  /// In pl, this message translates to:
  /// **'Nowy suplement'**
  String get settingSupplementNew;

  /// In the supplement editor in Profile: name.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa suplementu'**
  String get settingSupplementName;

  /// The short name placeholder for a supplement in food settings.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa'**
  String get settingName;

  /// In the supplement editor in Profile: dose.
  ///
  /// In pl, this message translates to:
  /// **'Dawka'**
  String get settingSupplementDose;

  /// In the supplement editor in Profile: dose label. Parameters: name.
  ///
  /// In pl, this message translates to:
  /// **'Dawka: {name}'**
  String settingSupplementDoseLabel(String name);

  /// In the supplement editor in Profile: remove label. Parameters: name.
  ///
  /// In pl, this message translates to:
  /// **'Usuń: {name}'**
  String settingSupplementRemoveLabel(String name);

  /// In the supplement editor in Profile: look title. Parameters: name.
  ///
  /// In pl, this message translates to:
  /// **'Wygląd: {name}'**
  String settingSupplementLookTitle(String name);

  /// In the supplement editor in Profile: look label. Parameters: name, shape, color.
  ///
  /// In pl, this message translates to:
  /// **'Wygląd: {name} – {shape}, {color}'**
  String settingSupplementLookLabel(String name, String shape, String color);

  /// In the supplement editor in Profile: shape.
  ///
  /// In pl, this message translates to:
  /// **'Kształt'**
  String get settingSupplementShape;

  /// In the supplement editor in Profile: color.
  ///
  /// In pl, this message translates to:
  /// **'Kolor'**
  String get settingSupplementColor;

  /// A button that closes a dialog whose changes are already applied.
  ///
  /// In pl, this message translates to:
  /// **'Gotowe'**
  String get commonDone;

  /// In the supplement editor in Profile: reminder.
  ///
  /// In pl, this message translates to:
  /// **'Przypomnienie'**
  String get settingSupplementReminder;

  /// In the supplement editor in Profile: reminder add.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj przypomnienie'**
  String get settingSupplementReminderAdd;

  /// In the supplement editor in Profile: reminder add label. Parameters: name.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj przypomnienie: {name}'**
  String settingSupplementReminderAddLabel(String name);

  /// In the supplement editor in Profile: reminder label. Parameters: name, time.
  ///
  /// In pl, this message translates to:
  /// **'Przypomnienie: {name}, {time}'**
  String settingSupplementReminderLabel(String name, String time);

  /// In the supplement editor in Profile: reminder remove label. Parameters: name.
  ///
  /// In pl, this message translates to:
  /// **'Usuń przypomnienie: {name}'**
  String settingSupplementReminderRemoveLabel(String name);

  /// In the weekly training settings in Profile: this week. Parameters: range.
  ///
  /// In pl, this message translates to:
  /// **'Ten tydzień, {range}'**
  String settingTrainingThisWeek(String range);

  /// In the weekly training settings in Profile: next week note.
  ///
  /// In pl, this message translates to:
  /// **'Następny tydzień zacznie się od tych samych ustawień.'**
  String get settingTrainingNextWeekNote;

  /// In the weekly training settings in Profile: count.
  ///
  /// In pl, this message translates to:
  /// **'Liczba treningów'**
  String get settingTrainingCount;

  /// In the weekly training settings in Profile: hint under the number of workouts, which cannot be lower than the workouts already set on days of the week (on Home).
  ///
  /// In pl, this message translates to:
  /// **'Nie mniej niż treningów ustawionych na dni'**
  String get settingTrainingCountHint;

  /// In the weekly training settings in Profile: count label.
  ///
  /// In pl, this message translates to:
  /// **'Liczba treningów w tygodniu'**
  String get settingTrainingCountLabel;

  /// In the weekly training settings in Profile: times.
  ///
  /// In pl, this message translates to:
  /// **'Godziny'**
  String get settingTrainingTimes;

  /// In the weekly training settings in Profile: day time. Parameters: weekday.
  ///
  /// In pl, this message translates to:
  /// **'Godzina, {weekday}'**
  String settingTrainingDayTime(String weekday);

  /// In the weekly training settings in Profile: workout count. Parameters: count.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} trening} few{{count} treningi} other{{count} treningów}}'**
  String settingTrainingWorkoutCount(int count);

  /// In the weekly training settings in Profile: no days.
  ///
  /// In pl, this message translates to:
  /// **'bez dni treningowych'**
  String get settingTrainingNoDays;

  /// In the training plan editor in Profile: focus.
  ///
  /// In pl, this message translates to:
  /// **'Partie mięśni'**
  String get settingPlanFocus;

  /// In the training plan editor in Profile: focus hint.
  ///
  /// In pl, this message translates to:
  /// **'np. Nogi, plecy'**
  String get settingPlanFocusHint;

  /// In the training plan editor in Profile: exercises.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczenia'**
  String get commonExercises;

  /// In the training plan editor in Profile: exercise order.
  ///
  /// In pl, this message translates to:
  /// **'Kolejność tutaj to kolejność na ekranie treningu.'**
  String get settingPlanExerciseOrder;

  /// In the training plan editor in Profile: exercise add.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj ćwiczenie'**
  String get settingPlanExerciseAdd;

  /// In the training plan editor in Profile: exercise count. Parameters: count.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} ćwiczenie} few{{count} ćwiczenia} other{{count} ćwiczeń}}'**
  String commonExerciseCount(int count);

  /// In the training plan editor in Profile: no exercises.
  ///
  /// In pl, this message translates to:
  /// **'bez ćwiczeń'**
  String get commonNoExercises;

  /// In the training plan editor in Profile: exercise remove.
  ///
  /// In pl, this message translates to:
  /// **'Usunąć ćwiczenie?'**
  String get settingPlanExerciseRemove;

  /// In the training plan editor in Profile: exercise remove named. Parameters: name.
  ///
  /// In pl, this message translates to:
  /// **'Usunąć „{name}”?'**
  String settingPlanExerciseRemoveNamed(String name);

  /// In the training plan editor in Profile: exercise remove note. Parameters: plan.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczenie zniknie z planu {plan}.'**
  String settingPlanExerciseRemoveNote(String plan);

  /// In the training plan editor in Profile: gallery load failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać zdjęć z galerii.'**
  String get commonPhotosLoadFailed;

  /// The initial editable name of a newly added exercise in a training plan.
  ///
  /// In pl, this message translates to:
  /// **'Nowe ćwiczenie'**
  String get settingPlanNewExercise;

  /// In the training plan editor in Profile: exercise unnamed.
  ///
  /// In pl, this message translates to:
  /// **'Bez nazwy'**
  String get settingPlanExerciseUnnamed;

  /// In the training plan editor in Profile: exercise has instructions.
  ///
  /// In pl, this message translates to:
  /// **'ma opis'**
  String get settingPlanExerciseHasInstructions;

  /// In the training plan editor in Profile: exercise has video.
  ///
  /// In pl, this message translates to:
  /// **'ma film'**
  String get settingPlanExerciseHasVideo;

  /// In the training plan editor in Profile: exercise name.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa ćwiczenia'**
  String get settingPlanExerciseName;

  /// In the training plan editor in Profile: sets.
  ///
  /// In pl, this message translates to:
  /// **'Serie'**
  String get settingPlanSets;

  /// On a collapsed exercise in a training plan: number of sets and the repetitions as entered by the user.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} seria} few{{count} serie} other{{count} serii}} × {reps}'**
  String settingPlanSetTarget(int count, String reps);

  /// In the training plan editor in Profile: reps.
  ///
  /// In pl, this message translates to:
  /// **'Powtórzenia'**
  String get commonReps;

  /// In the training plan editor in Profile: reps per set.
  ///
  /// In pl, this message translates to:
  /// **'Powtórzenia w serii'**
  String get settingPlanRepsPerSet;

  /// In the training plan editor in Profile: reps hint.
  ///
  /// In pl, this message translates to:
  /// **'np. 8–10'**
  String get settingPlanRepsHint;

  /// In the training plan editor in Profile: rest.
  ///
  /// In pl, this message translates to:
  /// **'Przerwa między seriami'**
  String get settingPlanRest;

  /// In the training plan editor in Profile: instructions label.
  ///
  /// In pl, this message translates to:
  /// **'Jak wykonać – każdy krok w osobnej linii'**
  String get settingPlanInstructionsLabel;

  /// In the training plan editor in Profile: instructions.
  ///
  /// In pl, this message translates to:
  /// **'Jak wykonać'**
  String get commonExerciseInstructions;

  /// In the training plan editor in Profile: instructions hint.
  ///
  /// In pl, this message translates to:
  /// **'Np. Usiądź głęboko, plecy przy oparciu.\nWypychaj całymi stopami.'**
  String get settingPlanInstructionsHint;

  /// In the training plan editor in Profile: video.
  ///
  /// In pl, this message translates to:
  /// **'Film (link)'**
  String get settingPlanVideo;

  /// In the training plan editor in Profile: video link.
  ///
  /// In pl, this message translates to:
  /// **'Link do filmu'**
  String get settingPlanVideoLink;

  /// In the training plan editor in Profile: move up.
  ///
  /// In pl, this message translates to:
  /// **'Wyżej'**
  String get settingPlanMoveUp;

  /// In the training plan editor in Profile: move down.
  ///
  /// In pl, this message translates to:
  /// **'Niżej'**
  String get settingPlanMoveDown;

  /// In the training plan editor in Profile: photo count. Parameters: count, max.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia ({count} z {max})'**
  String settingPlanPhotoCount(int count, int max);

  /// In the training plan editor in Profile: photo. Parameters: number.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcie {number}'**
  String commonPhotoNumber(int number);

  /// In the training plan editor in Profile: photo with caption. Parameters: number, caption.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcie {number}: {caption}'**
  String settingPlanPhotoWithCaption(int number, String caption);

  /// In the training plan editor in Profile: photo replace label. Parameters: photo.
  ///
  /// In pl, this message translates to:
  /// **'Zmień {photo}'**
  String settingPlanPhotoReplaceLabel(String photo);

  /// In the training plan editor in Profile: photo remove label. Parameters: photo.
  ///
  /// In pl, this message translates to:
  /// **'Usuń {photo}'**
  String settingPlanPhotoRemoveLabel(String photo);

  /// In the training plan editor in Profile: photo caption label. Parameters: number.
  ///
  /// In pl, this message translates to:
  /// **'Podpis zdjęcia {number}'**
  String settingPlanPhotoCaptionLabel(int number);

  /// In the training plan editor in Profile: photos add label. Parameters: exercise.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj zdjęcia: {exercise}'**
  String settingPlanPhotosAddLabel(String exercise);

  /// In the training plan editor in Profile: photo caption.
  ///
  /// In pl, this message translates to:
  /// **'Podpis'**
  String get settingPlanPhotoCaption;

  /// In KPI settings or its summary in Profile: plan.
  ///
  /// In pl, this message translates to:
  /// **'Plan'**
  String get settingKpiPlan;

  /// In KPI settings or its summary in Profile: plan note.
  ///
  /// In pl, this message translates to:
  /// **'Od tego dnia strona KPI liczy 12 tygodni planu i podsumowania po tygodniu 4, 8 i 12.'**
  String get settingKpiPlanNote;

  /// In KPI settings or its summary in Profile: plan start.
  ///
  /// In pl, this message translates to:
  /// **'Start planu'**
  String get settingKpiPlanStart;

  /// In KPI settings or its summary in Profile: plan start hint.
  ///
  /// In pl, this message translates to:
  /// **'dzień pierwszych pomiarów'**
  String get settingKpiPlanStartHint;

  /// In KPI settings or its summary in Profile: weight.
  ///
  /// In pl, this message translates to:
  /// **'Waga'**
  String get commonWeight;

  /// Explains weight categories using the period in weeks and the stable and slight-loss thresholds in kilograms.
  ///
  /// In pl, this message translates to:
  /// **'Cel: stała waga albo lekki spadek. Średnią z tygodnia porównuje się ze średnią sprzed {weeks, plural, one{tygodnia} other{{weeks} tygodni}}. Zmiana do ± {steady} kg to waga stała, spadek do {loss} kg – lekki spadek, większy – „za szybko”, wzrost o ponad {steady} kg – „wzrost”.'**
  String settingKpiWeightNote(int weeks, String steady, String loss);

  /// In KPI settings or its summary in Profile: steady weight.
  ///
  /// In pl, this message translates to:
  /// **'Stała waga'**
  String get settingKpiSteadyWeight;

  /// In KPI settings or its summary in Profile: steady weight hint.
  ///
  /// In pl, this message translates to:
  /// **'średnia zmienia się najwyżej o ±'**
  String get settingKpiSteadyWeightHint;

  /// In KPI settings or its summary in Profile: slight loss.
  ///
  /// In pl, this message translates to:
  /// **'Lekki spadek'**
  String get settingKpiSlightLoss;

  /// In KPI settings or its summary in Profile: slight loss hint.
  ///
  /// In pl, this message translates to:
  /// **'średnia spada najwyżej o'**
  String get settingKpiSlightLossHint;

  /// In KPI settings or its summary in Profile: period.
  ///
  /// In pl, this message translates to:
  /// **'Okres'**
  String get settingKpiPeriod;

  /// In KPI settings or its summary in Profile: weight period.
  ///
  /// In pl, this message translates to:
  /// **'Okres porównania wagi'**
  String get settingKpiWeightPeriod;

  /// In KPI settings or its summary in Profile: weigh days.
  ///
  /// In pl, this message translates to:
  /// **'Dni ważenia'**
  String get settingKpiWeighDays;

  /// In KPI settings or its summary in Profile: weigh days note.
  ///
  /// In pl, this message translates to:
  /// **'Przewodnik: 3–4 razy w tygodniu, w stałe dni. Kafelek przypomina w te dni.'**
  String get settingKpiWeighDaysNote;

  /// In KPI settings or its summary in Profile: waist.
  ///
  /// In pl, this message translates to:
  /// **'Obwód w pasie'**
  String get settingKpiWaist;

  /// Explains the target loss in centimetres over the chosen number of weeks. Threshold is the smallest change that counts.
  ///
  /// In pl, this message translates to:
  /// **'Cel: spadek o {minimum}–{maximum} cm w {weeks, plural, one{{weeks} tydzień} few{{weeks} tygodnie} other{{weeks} tygodni}}. Mniej to „za wolno”, więcej – „za szybko”. Zmiana mniejsza niż {threshold} cm to brak zmiany.'**
  String settingKpiWaistNote(
    String minimum,
    String maximum,
    int weeks,
    String threshold,
  );

  /// In KPI settings or its summary in Profile: waist period.
  ///
  /// In pl, this message translates to:
  /// **'Okres porównania talii'**
  String get settingKpiWaistPeriod;

  /// In KPI settings or its summary in Profile: loss minimum.
  ///
  /// In pl, this message translates to:
  /// **'Spadek co najmniej'**
  String get settingKpiLossMinimum;

  /// In KPI settings or its summary in Profile: loss maximum.
  ///
  /// In pl, this message translates to:
  /// **'Spadek co najwyżej'**
  String get settingKpiLossMaximum;

  /// In KPI settings or its summary in Profile: measure every.
  ///
  /// In pl, this message translates to:
  /// **'Pomiar co'**
  String get settingKpiMeasureEvery;

  /// In KPI settings or its summary in Profile: measurement reminder.
  ///
  /// In pl, this message translates to:
  /// **'kafelek przypomni o kolejnym'**
  String get settingKpiMeasurementReminder;

  /// In KPI settings or its summary in Profile: waist every.
  ///
  /// In pl, this message translates to:
  /// **'Pomiar talii co'**
  String get settingKpiWaistEvery;

  /// In KPI settings or its summary in Profile: circumferences.
  ///
  /// In pl, this message translates to:
  /// **'Ramię, klatka i udo'**
  String get settingKpiCircumferences;

  /// Explains the target gain in centimetres over the chosen number of weeks. Threshold is the smallest change that counts.
  ///
  /// In pl, this message translates to:
  /// **'Cel: bez spadku, najlepiej +{minimum}–{maximum} cm w {weeks, plural, one{{weeks} tydzień} few{{weeks} tygodnie} other{{weeks} tygodni}}. Ostatni pomiar porównuje się z tym sprzed wybranego okresu (dopóki historia jest krótsza – z pierwszym). Zmiana mniejsza niż {threshold} cm to brak zmiany.'**
  String settingKpiCircumferencesNote(
    String minimum,
    String maximum,
    int weeks,
    String threshold,
  );

  /// In KPI settings or its summary in Profile: gain minimum.
  ///
  /// In pl, this message translates to:
  /// **'Wzrost najlepiej od'**
  String get settingKpiGainMinimum;

  /// In KPI settings or its summary in Profile: gain maximum.
  ///
  /// In pl, this message translates to:
  /// **'Wzrost najlepiej do'**
  String get settingKpiGainMaximum;

  /// In KPI settings or its summary in Profile: circumferences period.
  ///
  /// In pl, this message translates to:
  /// **'Okres porównania obwodów'**
  String get settingKpiCircumferencesPeriod;

  /// In KPI settings or its summary in Profile: circumferences every.
  ///
  /// In pl, this message translates to:
  /// **'Pomiar obwodów co'**
  String get settingKpiCircumferencesEvery;

  /// In KPI settings or its summary in Profile: progress photos.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia sylwetki'**
  String get commonProgressPhotos;

  /// In KPI settings or its summary in Profile: progress photos note.
  ///
  /// In pl, this message translates to:
  /// **'Domyślnie wyłączone: zdjęcia w pełnym widoku KPI są zasłonięte, dopóki ich nie odsłonisz.'**
  String get settingKpiProgressPhotosNote;

  /// In KPI settings or its summary in Profile: show photos.
  ///
  /// In pl, this message translates to:
  /// **'Pokazuj poprzednie zdjęcia'**
  String get settingKpiShowPhotos;

  /// In KPI settings or its summary in Profile: photos every.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia co'**
  String get settingKpiPhotosEvery;

  /// In KPI settings or its summary in Profile: weeks. Parameters: count.
  ///
  /// In pl, this message translates to:
  /// **'{count} tyg.'**
  String settingKpiWeeks(int count);

  /// In KPI settings or its summary in Profile: days. Parameters: count.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} dzień} other{{count} dni}}'**
  String settingKpiDays(int count);

  /// Summary of weight (kg), waist (cm), and their preformatted comparison periods, on the Profile link to KPI settings.
  ///
  /// In pl, this message translates to:
  /// **'Waga od −{loss} do +{steady} kg / {weightPeriod} · talia −{waistMin}–{waistMax} cm / {waistPeriod} · obwody bez spadku'**
  String settingKpiSummary(
    String loss,
    String steady,
    String weightPeriod,
    String waistMin,
    String waistMax,
    String waistPeriod,
  );

  /// Title of the group on the Profile screen where the user chooses the language of the app.
  ///
  /// In pl, this message translates to:
  /// **'Język'**
  String get settingLanguageTitle;

  /// Option in the language group on Profile: the app follows the phone's language.
  ///
  /// In pl, this message translates to:
  /// **'Język systemu'**
  String get settingLanguageSystem;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'Deutsch'**
  String get settingLanguageGerman;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'English'**
  String get settingLanguageEnglish;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'Español'**
  String get settingLanguageSpanish;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'Français'**
  String get settingLanguageFrench;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'Polski'**
  String get settingLanguagePolish;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'Português'**
  String get settingLanguagePortuguese;

  /// Option in the language group on Profile. The language's own name, the same in every language of the app.
  ///
  /// In pl, this message translates to:
  /// **'हिन्दी'**
  String get settingLanguageHindi;

  /// Note under the language group on Profile: what "System language" gives for a language the app does not have.
  ///
  /// In pl, this message translates to:
  /// **'Gdy aplikacja nie ma języka telefonu, jest po angielsku.'**
  String get settingLanguageNote;

  /// Title of the Account group on Profile and of the account screen. The account keeps a copy of the data and syncs it between devices.
  ///
  /// In pl, this message translates to:
  /// **'Konto'**
  String get settingAccountTitle;

  /// Note under the Account group on Profile: what the account is for.
  ///
  /// In pl, this message translates to:
  /// **'Kopia danych na serwerze i te same dane na każdym Twoim urządzeniu.'**
  String get settingAccountNote;

  /// Row in the Account group on Profile while signed out; opens the account screen.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj się'**
  String get settingAccountSignInRow;

  /// Grey text of the account row on Profile while signed out.
  ///
  /// In pl, this message translates to:
  /// **'Nie zalogowano'**
  String get settingAccountSignedOut;

  /// Account screen, signed in: label of the row that shows the account's email address.
  ///
  /// In pl, this message translates to:
  /// **'Zalogowano'**
  String get settingAccountSignedIn;

  /// Account screen, signed in: note above the sign-out button.
  ///
  /// In pl, this message translates to:
  /// **'Po wylogowaniu dane zostają na tym telefonie.'**
  String get settingAccountSignOutNote;

  /// Account screen, signed in: the button that signs out, shown in red.
  ///
  /// In pl, this message translates to:
  /// **'Wyloguj'**
  String get settingAccountSignOut;

  /// Snackbar when signing out failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wylogować.'**
  String get settingAccountSignOutFailed;

  /// Account screen, signed out: note under the email field. Signing in is by a code sent by email, without a password.
  ///
  /// In pl, this message translates to:
  /// **'Na ten adres przyjdzie kod do logowania, bez hasła. Pierwsze logowanie zakłada konto. Konto trzyma kopię Twoich danych i przenosi je między urządzeniami.'**
  String get settingAccountEmailNote;

  /// Account screen, signed out: short label beside the email field (about 80 px).
  ///
  /// In pl, this message translates to:
  /// **'E-mail'**
  String get settingAccountEmail;

  /// Account screen: what a screen reader says for the email field.
  ///
  /// In pl, this message translates to:
  /// **'Adres e-mail'**
  String get settingAccountEmailField;

  /// Account screen: grey sample address in the empty email field. Keep example.com.
  ///
  /// In pl, this message translates to:
  /// **'ty@example.com'**
  String get settingAccountEmailPlaceholder;

  /// Account screen: the send code button while the code is being sent.
  ///
  /// In pl, this message translates to:
  /// **'Wysyłam…'**
  String get settingAccountSending;

  /// Account screen, signed out: button that sends a sign-in code to the address.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij kod'**
  String get settingAccountSendCode;

  /// Snackbar when the send code button is tapped without a real email address.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz swój adres e-mail.'**
  String get settingAccountEnterEmail;

  /// Account screen: note under the code field, with the address the code went to.
  ///
  /// In pl, this message translates to:
  /// **'Kod wysłaliśmy na adres {email}.'**
  String settingAccountCodeSent(String email);

  /// Account screen: label beside the field for the code from the email (about 120 px), and what a screen reader says for it.
  ///
  /// In pl, this message translates to:
  /// **'Kod z e-maila'**
  String get settingAccountCode;

  /// Snackbar when the sign-in button is tapped with no code typed.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz kod z e-maila.'**
  String get settingAccountEnterCode;

  /// Account screen: the sign-in button while signing in.
  ///
  /// In pl, this message translates to:
  /// **'Loguję…'**
  String get settingAccountSigningIn;

  /// Account screen: button that signs in with the code typed.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj'**
  String get settingAccountSignIn;

  /// Account screen: button that goes back from the code to the email address.
  ///
  /// In pl, this message translates to:
  /// **'Zmień adres'**
  String get settingAccountChangeEmail;

  /// Snackbar when the sign-in code is wrong or expired.
  ///
  /// In pl, this message translates to:
  /// **'Kod jest błędny albo już wygasł.'**
  String get settingSignInCodeInvalid;

  /// Snackbar when the server refuses the email address.
  ///
  /// In pl, this message translates to:
  /// **'Ten adres e-mail nie wygląda na poprawny.'**
  String get settingSignInEmailInvalid;

  /// Snackbar when the server refuses more sign-in attempts for a while.
  ///
  /// In pl, this message translates to:
  /// **'Za dużo prób. Spróbuj ponownie za kilka minut.'**
  String get settingSignInTooManyAttempts;

  /// Snackbar when a code or a sign-in cannot reach the server.
  ///
  /// In pl, this message translates to:
  /// **'Brak połączenia z internetem.'**
  String get settingSignInOffline;

  /// Snackbar when asking for a code or signing in failed for another reason.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się. Spróbuj ponownie.'**
  String get settingSignInFailed;

  /// Account screen, signed in: title of the group about syncing the data with the account.
  ///
  /// In pl, this message translates to:
  /// **'Synchronizacja'**
  String get settingSyncTitle;

  /// Account screen, signed in: note under the sync group.
  ///
  /// In pl, this message translates to:
  /// **'Dane są zapisane na telefonie. Na konto trafiają, gdy jest internet, i stamtąd na inne Twoje urządzenia. Zdjęcia zostają na razie tylko na telefonie.'**
  String get settingSyncNote;

  /// Account screen: label of the row that shows how syncing is going.
  ///
  /// In pl, this message translates to:
  /// **'Stan'**
  String get settingSyncState;

  /// Account screen: button that syncs the data now.
  ///
  /// In pl, this message translates to:
  /// **'Synchronizuj teraz'**
  String get settingSyncNow;

  /// Sync status while syncing.
  ///
  /// In pl, this message translates to:
  /// **'Synchronizuję…'**
  String get settingSyncRunning;

  /// Sync status before the first sync.
  ///
  /// In pl, this message translates to:
  /// **'Jeszcze nie zsynchronizowano'**
  String get settingSyncNever;

  /// Sync status after a sync that went well. The moment is settingSyncTodayAt, settingSyncYesterdayAt or settingSyncDateAt.
  ///
  /// In pl, this message translates to:
  /// **'Zsynchronizowano {moment}'**
  String settingSyncDone(String moment);

  /// After a sync problem: when the last good sync was. The moment is settingSyncTodayAt, settingSyncYesterdayAt or settingSyncDateAt.
  ///
  /// In pl, this message translates to:
  /// **'Ostatnio {moment}'**
  String settingSyncLast(String moment);

  /// Sync status without a connection: the changes wait on the phone.
  ///
  /// In pl, this message translates to:
  /// **'Brak połączenia, zmiany czekają'**
  String get settingSyncOffline;

  /// Sync status when the sign-in has ended on the server.
  ///
  /// In pl, this message translates to:
  /// **'Sesja wygasła. Zaloguj się ponownie'**
  String get settingSyncSessionExpired;

  /// Sync status after any other failure.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się zsynchronizować'**
  String get settingSyncFailed;

  /// Sync status: a problem (settingSyncOffline or settingSyncFailed) followed by the last good sync (settingSyncLast).
  ///
  /// In pl, this message translates to:
  /// **'{problem}. {last}'**
  String settingSyncProblemWithLast(String problem, String last);

  /// A sync moment today, with the time as the phone shows times.
  ///
  /// In pl, this message translates to:
  /// **'dziś o {time}'**
  String settingSyncTodayAt(String time);

  /// A sync moment yesterday, with the time.
  ///
  /// In pl, this message translates to:
  /// **'wczoraj o {time}'**
  String settingSyncYesterdayAt(String time);

  /// A sync moment on an earlier day: the day and month as the language writes them, and the time.
  ///
  /// In pl, this message translates to:
  /// **'{date} o {time}'**
  String settingSyncDateAt(String date, String time);

  /// Title of the group on Profile that holds the developer's tools; shown only with developer mode on.
  ///
  /// In pl, this message translates to:
  /// **'Tryb deweloperski'**
  String get settingDeveloperTitle;

  /// Row in the developer group on Profile that opens the developer's screen.
  ///
  /// In pl, this message translates to:
  /// **'Deweloper'**
  String get settingDeveloperRow;

  /// Grey text under the Developer row on Profile: what the developer's screen holds.
  ///
  /// In pl, this message translates to:
  /// **'Narzędzia do sprawdzania aplikacji'**
  String get settingDeveloperRowValue;

  /// Title of the dialog shown after quick taps on the Profile title, asking whether to turn developer mode on.
  ///
  /// In pl, this message translates to:
  /// **'Czy chcesz uruchomić tryb deweloperski?'**
  String get settingDeveloperDialogTitle;

  /// Body of the developer mode dialog. Names the Developer row (settingDeveloperRow) and the Profile screen (settingProfileTitle) in the same words.
  ///
  /// In pl, this message translates to:
  /// **'W Profilu pojawi się „Deweloper”: narzędzia do sprawdzania aplikacji. Tryb wyłączy się po jej ponownym uruchomieniu.'**
  String get settingDeveloperDialogBody;

  /// Button in the developer mode dialog that turns the mode on.
  ///
  /// In pl, this message translates to:
  /// **'Uruchom'**
  String get settingDeveloperDialogConfirm;

  /// Development tool: title of the developer's screen, opened from the Developer row on Profile (settingDeveloperRow).
  ///
  /// In pl, this message translates to:
  /// **'Deweloper'**
  String get developerTitle;

  /// Development tool: snackbar when a tool on the developer's screen fails.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się. Szczegóły w logach.'**
  String get developerActionFailed;

  /// Development tool: title of the group that tries out the rest countdown. Dynamic Island is Apple's name; keep it as Apple does in your language.
  ///
  /// In pl, this message translates to:
  /// **'Dynamic Island'**
  String get developerIslandTitle;

  /// Development tool: note under the Dynamic Island group: what its rows try out and where it works.
  ///
  /// In pl, this message translates to:
  /// **'Odliczanie przerwy na ekranie blokady i w Dynamic Island, bez treningu, z dźwiękiem na koniec. Działa na iPhonie z iOS 16.2 lub nowszym.'**
  String get developerIslandNote;

  /// Development tool: row that starts a trial rest countdown.
  ///
  /// In pl, this message translates to:
  /// **'Pokaż przerwę'**
  String get developerShowRest;

  /// Development tool: grey text under the Show a rest row: how long the trial rest is.
  ///
  /// In pl, this message translates to:
  /// **'Odliczanie od {time}'**
  String developerShowRestValue(String time);

  /// Development tool: snackbar after the trial rest has started.
  ///
  /// In pl, this message translates to:
  /// **'Przerwa {time} ruszyła. Wyjdź z aplikacji, by ją zobaczyć.'**
  String developerRestStarted(String time);

  /// Development tool: row that ends the trial rest.
  ///
  /// In pl, this message translates to:
  /// **'Zakończ przerwę'**
  String get developerEndRest;

  /// Development tool: grey text under the End the rest row.
  ///
  /// In pl, this message translates to:
  /// **'Zdejmuje odliczanie i powiadomienie'**
  String get developerEndRestValue;

  /// Development tool: snackbar after the trial rest has been ended.
  ///
  /// In pl, this message translates to:
  /// **'Odliczanie zakończone.'**
  String get developerRestEnded;

  /// Development tool: the made-up exercise the trial rest is in, shown on the countdown and in its notification.
  ///
  /// In pl, this message translates to:
  /// **'Suwnica'**
  String get developerSampleExercise;

  /// On Home, in the Training area: start title.
  ///
  /// In pl, this message translates to:
  /// **'Trening siłowy'**
  String get trainingStartTitle;

  /// On Home, in the Training area: workout load failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać treningu.'**
  String get trainingWorkoutLoadFailed;

  /// On Home, in the Training area: start resume.
  ///
  /// In pl, this message translates to:
  /// **'Wznów trening'**
  String get trainingStartResume;

  /// On Home, in the Training area: start begin.
  ///
  /// In pl, this message translates to:
  /// **'Rozpocznij trening'**
  String get trainingStartBegin;

  /// On Home, in the Training area: start nothing planned.
  ///
  /// In pl, this message translates to:
  /// **'Dziś nie masz zaplanowanego treningu.'**
  String get trainingStartNothingPlanned;

  /// On Home, in the Training area: start started at.
  ///
  /// In pl, this message translates to:
  /// **'Rozpoczęty o {time}'**
  String trainingStartStartedAt(String time);

  /// On Home, in the Training area: start finished at.
  ///
  /// In pl, this message translates to:
  /// **'Ukończony o {time}'**
  String trainingStartFinishedAt(String time);

  /// On Home, in the Training area: start finished at with duration.
  ///
  /// In pl, this message translates to:
  /// **'Ukończony o {time} · {duration}'**
  String trainingStartFinishedAtWithDuration(String time, String duration);

  /// On Home, in the Training area: start finished.
  ///
  /// In pl, this message translates to:
  /// **'Ukończony'**
  String get trainingStartFinished;

  /// On Home, in the Training area: start planned at.
  ///
  /// In pl, this message translates to:
  /// **'Zaplanowany na dziś o {time}'**
  String trainingStartPlannedAt(String time);

  /// On Home, in the Training area: start planned.
  ///
  /// In pl, this message translates to:
  /// **'Zaplanowany na dziś'**
  String get trainingStartPlanned;

  /// On Home, in the Training area: week title.
  ///
  /// In pl, this message translates to:
  /// **'Plan na ten tydzień'**
  String get trainingWeekTitle;

  /// On Home, in the Training area: week load failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać planu tygodnia.'**
  String get trainingWeekLoadFailed;

  /// On Home, in the Training area: week rack label.
  ///
  /// In pl, this message translates to:
  /// **'Treningi w tym tygodniu'**
  String get trainingWeekRackLabel;

  /// On Home, in the Training area: week move to day.
  ///
  /// In pl, this message translates to:
  /// **'Przenieś odważnik nad wybrany dzień.'**
  String get trainingWeekMoveToDay;

  /// On Home, in the Training area: week move to day or mat.
  ///
  /// In pl, this message translates to:
  /// **'Przenieś odważnik nad wybrany dzień albo odstaw go na matę.'**
  String get trainingWeekMoveToDayOrMat;

  /// On Home, in the Training area: week drop on mat.
  ///
  /// In pl, this message translates to:
  /// **'Upuść, żeby odstawić trening na matę.'**
  String get trainingWeekDropOnMat;

  /// On Home, in the Training area: week day active.
  ///
  /// In pl, this message translates to:
  /// **'Tego dnia trwa trening.'**
  String get trainingWeekDayActive;

  /// On Home, in the Training area: week day occupied.
  ///
  /// In pl, this message translates to:
  /// **'W tym dniu już jest trening.'**
  String get trainingWeekDayOccupied;

  /// On Home, in the Training area: week swap days.
  ///
  /// In pl, this message translates to:
  /// **'Upuść, żeby zamienić treningi miejscami.'**
  String get trainingWeekSwapDays;

  /// While dragging a workout: day is the name of its target weekday, weekday is weekday1 to weekday7 (Monday to Sunday) for grammatical inflection.
  ///
  /// In pl, this message translates to:
  /// **'Upuść, żeby ustawić trening na {weekday, select, weekday3{środę} weekday6{sobotę} weekday7{niedzielę} other{{day}}}.'**
  String trainingWeekDropOnDay(String weekday, String day);

  /// On Home, in the Training area: week choose status hint.
  ///
  /// In pl, this message translates to:
  /// **'{day}: wybierz status treningu.'**
  String trainingWeekChooseStatusHint(String day);

  /// On Home, in the Training area: week schedule hint.
  ///
  /// In pl, this message translates to:
  /// **'Przenieś odważnik z maty na dzień, w którym chcesz trenować. Stuknij ustawiony, żeby zmienić jego status.'**
  String get trainingWeekScheduleHint;

  /// On Home, in the Training area: week reschedule hint.
  ///
  /// In pl, this message translates to:
  /// **'Przeciągnij odważnik, żeby zmienić dzień treningu. Stuknij go, żeby zmienić status.'**
  String get trainingWeekRescheduleHint;

  /// On Home, in the Training area: week all scheduled.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie treningi są ustawione'**
  String get trainingWeekAllScheduled;

  /// For screen readers on the weekly rack: a workout’s day and status.
  ///
  /// In pl, this message translates to:
  /// **'{day}, {status}'**
  String trainingWeekBellWithDay(String day, String status);

  /// For screen readers on the weekly rack: a workout’s day and status when that day is today.
  ///
  /// In pl, this message translates to:
  /// **'{day}, dziś, {status}'**
  String trainingWeekBellToday(String day, String status);

  /// On Home, in the Training area: week bell spare.
  ///
  /// In pl, this message translates to:
  /// **'trening do ustawienia'**
  String get trainingWeekBellSpare;

  /// On Home, in the Training area: week bell planned.
  ///
  /// In pl, this message translates to:
  /// **'trening w planie'**
  String get trainingWeekBellPlanned;

  /// On Home, in the Training area: week bell todo.
  ///
  /// In pl, this message translates to:
  /// **'trening do zrobienia'**
  String get trainingWeekBellTodo;

  /// On Home, in the Training area: week bell active.
  ///
  /// In pl, this message translates to:
  /// **'trening trwa'**
  String get trainingWeekBellActive;

  /// On Home, in the Training area: week bell done.
  ///
  /// In pl, this message translates to:
  /// **'trening zrobiony'**
  String get trainingWeekBellDone;

  /// On Home, in the Training area: week bell missed.
  ///
  /// In pl, this message translates to:
  /// **'trening opuszczony'**
  String get trainingWeekBellMissed;

  /// On Home, in the Training area: week status picker.
  ///
  /// In pl, this message translates to:
  /// **'Status treningu, {day}'**
  String trainingWeekStatusPicker(String day);

  /// On Home, in the Training area: week status planned.
  ///
  /// In pl, this message translates to:
  /// **'W planie'**
  String get trainingWeekStatusPlanned;

  /// On Home, in the Training area: week status done.
  ///
  /// In pl, this message translates to:
  /// **'Zrobiony'**
  String get trainingWeekStatusDone;

  /// On Home, in the Training area: week status missed.
  ///
  /// In pl, this message translates to:
  /// **'Opuszczony'**
  String get trainingWeekStatusMissed;

  /// On the training session or workout choice screen: choice title.
  ///
  /// In pl, this message translates to:
  /// **'Który trening dziś robisz?'**
  String get trainingChoiceTitle;

  /// On the training session or workout choice screen: choice last workout.
  ///
  /// In pl, this message translates to:
  /// **'Ostatni trening'**
  String get trainingChoiceLastWorkout;

  /// On the training session or workout choice screen: choice today.
  ///
  /// In pl, this message translates to:
  /// **'dziś'**
  String get trainingChoiceToday;

  /// On the training session or workout choice screen: choice yesterday.
  ///
  /// In pl, this message translates to:
  /// **'wczoraj'**
  String get trainingChoiceYesterday;

  /// On the training session or workout choice screen: choice days ago.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} dzień temu} other{{count} dni temu}}'**
  String trainingChoiceDaysAgo(int count);

  /// On the training session or workout choice screen: choice last date.
  ///
  /// In pl, this message translates to:
  /// **'ostatnio {date}'**
  String trainingChoiceLastDate(String date);

  /// On the training session or workout choice screen: session finish.
  ///
  /// In pl, this message translates to:
  /// **'Zakończ trening'**
  String get trainingSessionFinish;

  /// On the training session or workout choice screen: session exercise of.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczenie {number} z {count}'**
  String trainingSessionExerciseOf(int number, int count);

  /// On a session exercise: count is the target number of sets and reps is the target or rep range entered in the training plan.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{{count} seria} few{{count} serie} other{{count} serii}} × {reps} powt.'**
  String trainingSessionSetTarget(int count, String reps);

  /// On the training session or workout choice screen: session empty.
  ///
  /// In pl, this message translates to:
  /// **'Ten plan nie ma jeszcze ćwiczeń. Dodasz je w Profilu → {plan}.'**
  String trainingSessionEmpty(String plan);

  /// On the training session or workout choice screen: gallery machine photo.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcie maszyny'**
  String get trainingGalleryMachinePhoto;

  /// On the training session or workout choice screen: gallery photos.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia: {name}'**
  String trainingGalleryPhotos(String name);

  /// On the training session or workout choice screen: gallery photos and video.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia i film: {name}'**
  String trainingGalleryPhotosAndVideo(String name);

  /// For screen readers: the exercise name together with a gallery photo caption.
  ///
  /// In pl, this message translates to:
  /// **'{name}: {caption}'**
  String trainingGalleryPhotoLabel(String name, String caption);

  /// On the training session or workout choice screen: gallery show photo.
  ///
  /// In pl, this message translates to:
  /// **'Pokaż zdjęcie {number}: {caption}'**
  String trainingGalleryShowPhoto(int number, String caption);

  /// On the training session or workout choice screen: gallery show video.
  ///
  /// In pl, this message translates to:
  /// **'Pokaż film'**
  String get trainingGalleryShowVideo;

  /// On the training session or workout choice screen: gallery open failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się otworzyć filmu.'**
  String get trainingGalleryOpenFailed;

  /// On the training session or workout choice screen: gallery open video.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz film: jak wykonać'**
  String get trainingGalleryOpenVideo;

  /// On the training session or workout choice screen: gallery video title.
  ///
  /// In pl, this message translates to:
  /// **'Film: jak wykonać'**
  String get trainingGalleryVideoTitle;

  /// On the training session or workout choice screen: gallery you tube.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz na YouTube'**
  String get trainingGalleryYouTube;

  /// On the training session or workout choice screen: session exercise name.
  ///
  /// In pl, this message translates to:
  /// **'{number}. {name}'**
  String trainingSessionExerciseName(int number, String name);

  /// On the training session or workout choice screen: session exercise progress.
  ///
  /// In pl, this message translates to:
  /// **'{done}/{count} serii'**
  String trainingSessionExerciseProgress(int done, int count);

  /// On the training session or workout choice screen: session sets completed.
  ///
  /// In pl, this message translates to:
  /// **'{done} z {count, plural, one{{count} serii} other{{count} serii}}'**
  String trainingSessionSetsCompleted(int done, int count);

  /// On the training session or workout choice screen: session completed label.
  ///
  /// In pl, this message translates to:
  /// **'zrobione'**
  String get trainingSessionCompletedLabel;

  /// On the training session or workout choice screen: finish title.
  ///
  /// In pl, this message translates to:
  /// **'Zakończyć trening?'**
  String get trainingFinishTitle;

  /// On the training session or workout choice screen: finish message.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{Masz jeszcze {count} serię do zrobienia.} few{Masz jeszcze {count} serie do zrobienia.} other{Masz jeszcze {count} serii do zrobienia.}} Zapisane wyniki zostaną.'**
  String trainingFinishMessage(int count);

  /// On the training session or workout choice screen: finish continue.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczę dalej'**
  String get trainingFinishContinue;

  /// On the training session or workout choice screen: finish confirm.
  ///
  /// In pl, this message translates to:
  /// **'Zakończ'**
  String get trainingFinishConfirm;

  /// On the training session or workout choice screen: history title.
  ///
  /// In pl, this message translates to:
  /// **'Poprzednie treningi'**
  String get trainingHistoryTitle;

  /// On the training session or workout choice screen: history units.
  ///
  /// In pl, this message translates to:
  /// **'kg × powtórzenia'**
  String get trainingHistoryUnits;

  /// On the training session or workout choice screen: history date.
  ///
  /// In pl, this message translates to:
  /// **'Data'**
  String get trainingHistoryDate;

  /// On the training session or workout choice screen: session set.
  ///
  /// In pl, this message translates to:
  /// **'Seria {number}'**
  String trainingSessionSet(int number);

  /// Above the result entry wheels: set is the complete, separately styled name of the current set; count is the total number of sets.
  ///
  /// In pl, this message translates to:
  /// **'{set} z {count}'**
  String trainingSessionSetOf(String set, int count);

  /// On the training session or workout choice screen: manual title.
  ///
  /// In pl, this message translates to:
  /// **'Seria {number} – wprowadź ręcznie'**
  String trainingManualTitle(int number);

  /// On the training session or workout choice screen: manual weight.
  ///
  /// In pl, this message translates to:
  /// **'Ciężar'**
  String get trainingManualWeight;

  /// On the training session or workout choice screen: session reps unit.
  ///
  /// In pl, this message translates to:
  /// **'powt.'**
  String get trainingSessionRepsUnit;

  /// On the training session or workout choice screen: manual last result.
  ///
  /// In pl, this message translates to:
  /// **'Ostatnio: {weight} kg × {reps}'**
  String trainingManualLastResult(String weight, int reps);

  /// On the training session or workout choice screen: manual button.
  ///
  /// In pl, this message translates to:
  /// **'Wprowadź ręcznie'**
  String get trainingManualButton;

  /// On the training session or workout choice screen: session previous result.
  ///
  /// In pl, this message translates to:
  /// **'ostatnio {result}'**
  String trainingSessionPreviousResult(String result);

  /// On the training session or workout choice screen: rating prompt.
  ///
  /// In pl, this message translates to:
  /// **'{set}: jak było?'**
  String trainingRatingPrompt(String set);

  /// On the training session or workout choice screen: rating easy.
  ///
  /// In pl, this message translates to:
  /// **'Prosta'**
  String get trainingRatingEasy;

  /// On the training session or workout choice screen: rating right.
  ///
  /// In pl, this message translates to:
  /// **'Odpowiednia'**
  String get trainingRatingRight;

  /// On the training session or workout choice screen: rating hard.
  ///
  /// In pl, this message translates to:
  /// **'Za ciężka'**
  String get trainingRatingHard;

  /// On the training session or workout choice screen: rest title.
  ///
  /// In pl, this message translates to:
  /// **'Przerwa'**
  String get trainingRestTitle;

  /// Heading of a session rest panel. Rest is the separately styled title; number is the next set.
  ///
  /// In pl, this message translates to:
  /// **'{rest} przed serią {number}'**
  String trainingRestBeforeSet(String rest, int number);

  /// On the training session or workout choice screen: rest time left.
  ///
  /// In pl, this message translates to:
  /// **'Zostało {time}'**
  String trainingRestTimeLeft(String time);

  /// On the training session or workout choice screen: rest shorten.
  ///
  /// In pl, this message translates to:
  /// **'{seconds, plural, one{Skróć o {seconds} sekundę} few{Skróć o {seconds} sekundy} other{Skróć o {seconds} sekund}}'**
  String trainingRestShorten(int seconds);

  /// On the training session or workout choice screen: rest extend.
  ///
  /// In pl, this message translates to:
  /// **'{seconds, plural, one{Wydłuż o {seconds} sekundę} few{Wydłuż o {seconds} sekundy} other{Wydłuż o {seconds} sekund}}'**
  String trainingRestExtend(int seconds);

  /// On the training session or workout choice screen: rest skip.
  ///
  /// In pl, this message translates to:
  /// **'Pomiń'**
  String get trainingRestSkip;

  /// On the training session or workout choice screen: rest completed.
  ///
  /// In pl, this message translates to:
  /// **'zrobiona'**
  String get trainingRestCompleted;

  /// On the training session or workout choice screen: wheel weight.
  ///
  /// In pl, this message translates to:
  /// **'Seria {number}: ciężar'**
  String trainingWheelWeight(int number);

  /// On the training session or workout choice screen: wheel reps.
  ///
  /// In pl, this message translates to:
  /// **'Seria {number}: powtórzenia'**
  String trainingWheelReps(int number);

  /// On the training session or workout choice screen: session progress.
  ///
  /// In pl, this message translates to:
  /// **'Przebieg ćwiczenia'**
  String get trainingSessionProgress;

  /// On the training session or workout choice screen: session all exercises done.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie ćwiczenia zrobione'**
  String get trainingSessionAllExercisesDone;

  /// On the training session or workout choice screen: session exercise done.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczenie zrobione'**
  String get trainingSessionExerciseDone;

  /// On the training session or workout choice screen: session next exercise.
  ///
  /// In pl, this message translates to:
  /// **'Dalej: {name}'**
  String trainingSessionNextExercise(String name);

  /// On the training session or workout choice screen: session next.
  ///
  /// In pl, this message translates to:
  /// **'Dalej'**
  String get trainingSessionNext;

  /// On the training session or workout choice screen: session now.
  ///
  /// In pl, this message translates to:
  /// **'Teraz'**
  String get trainingSessionNow;

  /// On the training session or workout choice screen: session today.
  ///
  /// In pl, this message translates to:
  /// **'Dzisiaj'**
  String get trainingSessionToday;

  /// On the KPI tiles or overview: measurements title.
  ///
  /// In pl, this message translates to:
  /// **'Następne pomiary'**
  String get kpiMeasurementsTitle;

  /// On the KPI tiles or overview: measurements choice.
  ///
  /// In pl, this message translates to:
  /// **'Co mierzysz?'**
  String get kpiMeasurementsChoice;

  /// On the KPI tiles or overview: measurements waist.
  ///
  /// In pl, this message translates to:
  /// **'Obwód w pasie'**
  String get kpiMeasurementsWaist;

  /// On the KPI tiles or overview: measurements circumferences.
  ///
  /// In pl, this message translates to:
  /// **'Ramię, klatka, udo'**
  String get kpiMeasurementsCircumferences;

  /// On the KPI tiles or overview: measurements summary.
  ///
  /// In pl, this message translates to:
  /// **'Podsumowanie'**
  String get kpiMeasurementsSummary;

  /// On the KPI tiles or overview: measurements weight today.
  ///
  /// In pl, this message translates to:
  /// **'Waga – dziś'**
  String get kpiMeasurementsWeightToday;

  /// On the KPI tiles or overview: measurements waist today.
  ///
  /// In pl, this message translates to:
  /// **'Obwód w pasie – dziś'**
  String get kpiMeasurementsWaistToday;

  /// On the KPI tiles or overview: measurements circumferences today.
  ///
  /// In pl, this message translates to:
  /// **'Ramię, klatka, udo – dziś'**
  String get kpiMeasurementsCircumferencesToday;

  /// On the KPI tiles or overview: measurements previous.
  ///
  /// In pl, this message translates to:
  /// **'Ostatnio: {amount} ({date})'**
  String kpiMeasurementsPrevious(String amount, String date);

  /// On the KPI tiles or overview: measurements optional.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz te, które dziś mierzysz – puste pola się pomija.'**
  String get kpiMeasurementsOptional;

  /// On the KPI tiles or overview: measurements previous hint.
  ///
  /// In pl, this message translates to:
  /// **'Szare liczby to ostatnie pomiary.'**
  String get kpiMeasurementsPreviousHint;

  /// On the KPI tiles or overview: measurements load failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać pomiarów.'**
  String get kpiMeasurementsLoadFailed;

  /// On the KPI tiles or overview: measurements save failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się zapisać pomiaru. Spróbuj ponownie.'**
  String get kpiMeasurementsSaveFailed;

  /// On the KPI tiles or overview: measurements overdue.
  ///
  /// In pl, this message translates to:
  /// **'zaległe'**
  String get kpiMeasurementsOverdue;

  /// On the KPI tiles or overview: measurements today.
  ///
  /// In pl, this message translates to:
  /// **'dziś'**
  String get kpiMeasurementsToday;

  /// On the KPI tiles or overview: measurements due in.
  ///
  /// In pl, this message translates to:
  /// **'{days, plural, one{za {days} dzień} other{za {days} dni}}'**
  String kpiMeasurementsDueIn(int days);

  /// On the KPI tiles or overview: measurements none scheduled.
  ///
  /// In pl, this message translates to:
  /// **'Nic nie jest zaplanowane.'**
  String get kpiMeasurementsNoneScheduled;

  /// On the KPI tiles or overview: measurements add.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj pomiar'**
  String get kpiMeasurementsAdd;

  /// On the KPI tiles or overview: measurement field label.
  ///
  /// In pl, this message translates to:
  /// **'{name}, {unit}'**
  String kpiMeasurementFieldLabel(String name, String unit);

  /// On the KPI tiles or overview: body title.
  ///
  /// In pl, this message translates to:
  /// **'Ciało'**
  String get kpiBodyTitle;

  /// On the KPI tiles or overview: body now.
  ///
  /// In pl, this message translates to:
  /// **'teraz'**
  String get kpiBodyNow;

  /// On the KPI tiles or overview: body first measurement.
  ///
  /// In pl, this message translates to:
  /// **'pierwszy pomiar'**
  String get kpiBodyFirstMeasurement;

  /// On the KPI tiles or overview: body start date.
  ///
  /// In pl, this message translates to:
  /// **'start {date}'**
  String kpiBodyStartDate(String date);

  /// On the KPI tiles or overview: body at start.
  ///
  /// In pl, this message translates to:
  /// **'na starcie'**
  String get kpiBodyAtStart;

  /// On the KPI tiles or overview: body weight.
  ///
  /// In pl, this message translates to:
  /// **'Masa ciała'**
  String get kpiBodyWeight;

  /// On the KPI tiles or overview: body no measurement.
  ///
  /// In pl, this message translates to:
  /// **'brak pomiaru'**
  String get kpiBodyNoMeasurement;

  /// On the KPI tiles or overview: body baseline.
  ///
  /// In pl, this message translates to:
  /// **'{label} {amount}'**
  String kpiBodyBaseline(String label, String amount);

  /// On the KPI tiles or overview: body waist.
  ///
  /// In pl, this message translates to:
  /// **'Pas'**
  String get kpiBodyWaist;

  /// On the KPI tiles or overview: body arm.
  ///
  /// In pl, this message translates to:
  /// **'Ramię'**
  String get kpiBodyArm;

  /// On the KPI tiles or overview: body chest.
  ///
  /// In pl, this message translates to:
  /// **'Klatka'**
  String get kpiBodyChest;

  /// On the KPI tiles or overview: body thigh.
  ///
  /// In pl, this message translates to:
  /// **'Udo'**
  String get kpiBodyThigh;

  /// On the KPI tiles or overview: overview title.
  ///
  /// In pl, this message translates to:
  /// **'Pełny widok KPI'**
  String get kpiOverviewTitle;

  /// On the KPI tiles or overview: overview subtitle.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie wskaźniki na jednej stronie'**
  String get kpiOverviewSubtitle;

  /// On the KPI tiles or overview: overview set start.
  ///
  /// In pl, this message translates to:
  /// **'Ustaw start planu w Profilu, w ustawieniach KPI'**
  String get kpiOverviewSetStart;

  /// On the KPI tiles or overview: overview starts on.
  ///
  /// In pl, this message translates to:
  /// **'Plan zaczyna się {date}'**
  String kpiOverviewStartsOn(String date);

  /// On the KPI tiles or overview: overview plan complete.
  ///
  /// In pl, this message translates to:
  /// **'{weeks, plural, one{{weeks} tydzień planu za Tobą} few{{weeks} tygodnie planu za Tobą} other{{weeks} tygodni planu za Tobą}}'**
  String kpiOverviewPlanComplete(int weeks);

  /// On the KPI tiles or overview: overview plan week.
  ///
  /// In pl, this message translates to:
  /// **'Tydzień {week} z {total}'**
  String kpiOverviewPlanWeek(int week, int total);

  /// On the KPI tiles or overview: overview measurement.
  ///
  /// In pl, this message translates to:
  /// **'Pomiar'**
  String get kpiOverviewMeasurement;

  /// On the KPI tiles or overview: overview load failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać danych KPI.'**
  String get kpiOverviewLoadFailed;

  /// On the KPI tiles or overview: training progress title.
  ///
  /// In pl, this message translates to:
  /// **'Progres na treningach'**
  String get kpiTrainingProgressTitle;

  /// On the KPI tiles or overview: training progress legend.
  ///
  /// In pl, this message translates to:
  /// **'Zielony: lepiej niż ostatnio w co najmniej {percent}% ćwiczeń'**
  String kpiTrainingProgressLegend(int percent);

  /// On the KPI tiles or overview: training progress load failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać treningów.'**
  String get kpiTrainingProgressLoadFailed;

  /// On the KPI tiles or overview: training skipped.
  ///
  /// In pl, this message translates to:
  /// **'trening opuszczony'**
  String get kpiTrainingSkipped;

  /// On the KPI tiles or overview: training first.
  ///
  /// In pl, this message translates to:
  /// **'pierwszy trening – dobry start'**
  String get kpiTrainingFirst;

  /// On the KPI tiles or overview: training improved.
  ///
  /// In pl, this message translates to:
  /// **'progres – lepiej w {better} z {total} ćwiczeń'**
  String kpiTrainingImproved(int better, int total);

  /// On the KPI tiles or overview: training not improved.
  ///
  /// In pl, this message translates to:
  /// **'bez progresu – lepiej w {better} z {total} ćwiczeń'**
  String kpiTrainingNotImproved(int better, int total);

  /// On the KPI tiles or overview: training progress entry.
  ///
  /// In pl, this message translates to:
  /// **'{date}: {status}'**
  String kpiTrainingProgressEntry(String date, String status);

  /// Tooltip and screen-reader label for a workout marker. Date and plan are already localized, and status is the comparison result.
  ///
  /// In pl, this message translates to:
  /// **'{date}, {plan}: {status}'**
  String kpiTrainingProgressEntryPlan(String date, String plan, String status);

  /// Tooltip and screen-reader label for a workout marker in KPI: in place of the plan (see kpiTrainingProgressEntryPlan) for an extra workout without one, i.e. a missed one. An extra workout is one done on top of the week's plan.
  ///
  /// In pl, this message translates to:
  /// **'Trening ekstra'**
  String get kpiTrainingExtra;

  /// Tooltip and screen-reader label for a workout marker in KPI: the plan of an extra workout, done on top of the week's plan, e.g. "Trening A, ekstra". Goes in place of {plan} in kpiTrainingProgressEntryPlan.
  ///
  /// In pl, this message translates to:
  /// **'{plan}, ekstra'**
  String kpiTrainingExtraPlan(String plan);

  /// On the KPI tiles or overview: training progress empty.
  ///
  /// In pl, this message translates to:
  /// **'Po pierwszym treningu pojawi się tu jego kamyk.'**
  String get kpiTrainingProgressEmpty;

  /// On the KPI tiles or overview: chart semantic label.
  ///
  /// In pl, this message translates to:
  /// **'{name}: wykres'**
  String kpiChartSemanticLabel(String name);

  /// On the KPI tiles or overview: chart awaiting measurement.
  ///
  /// In pl, this message translates to:
  /// **'Po pierwszym pomiarze pojawi się tu wykres.'**
  String get kpiChartAwaitingMeasurement;

  /// On the KPI tiles or overview: no measurements.
  ///
  /// In pl, this message translates to:
  /// **'Brak pomiarów'**
  String get kpiNoMeasurements;

  /// On the KPI tiles or overview: weight latest.
  ///
  /// In pl, this message translates to:
  /// **'Ostatni pomiar: {amount}, {date}'**
  String kpiWeightLatest(String amount, String date);

  /// On the KPI tiles or overview: reference measurement.
  ///
  /// In pl, this message translates to:
  /// **'pomiar odniesienia'**
  String get kpiReferenceMeasurement;

  /// On the KPI tiles or overview: weight change since.
  ///
  /// In pl, this message translates to:
  /// **'{amount} od {date}'**
  String kpiWeightChangeSince(String amount, String date);

  /// On the KPI tiles or overview: weight point.
  ///
  /// In pl, this message translates to:
  /// **'{date}: {amount}'**
  String kpiWeightPoint(String date, String amount);

  /// On the KPI tiles or overview: circumferences title.
  ///
  /// In pl, this message translates to:
  /// **'Obwody'**
  String get kpiCircumferencesTitle;

  /// On the KPI tiles or overview: circumferences latest.
  ///
  /// In pl, this message translates to:
  /// **'Zmiana od pomiaru odniesienia · ostatni pomiar {date}'**
  String kpiCircumferencesLatest(String date);

  /// On the KPI tiles or overview: circumferences reference.
  ///
  /// In pl, this message translates to:
  /// **'odniesienie'**
  String get kpiCircumferencesReference;

  /// On the KPI tiles or overview: circumferences chart.
  ///
  /// In pl, this message translates to:
  /// **'Zmiana obwodów'**
  String get kpiCircumferencesChart;

  /// Screen-reader chart reading: part name, measurement with units, and its change or reference label.
  ///
  /// In pl, this message translates to:
  /// **'{part} {amount}, {change}'**
  String kpiCircumferencesReading(String part, String amount, String change);

  /// On the KPI tiles or overview: circumferences waist limits.
  ///
  /// In pl, this message translates to:
  /// **'granice dla pasa'**
  String get kpiCircumferencesWaistLimits;

  /// On the KPI tiles or overview: circumferences other limits.
  ///
  /// In pl, this message translates to:
  /// **'granice dla ramienia, klatki i uda'**
  String get kpiCircumferencesOtherLimits;

  /// On the KPI tiles or overview: photos add failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się dodać zdjęć.'**
  String get kpiPhotosAddFailed;

  /// On the KPI tiles or overview: photos delete failed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się usunąć zdjęcia.'**
  String get kpiPhotosDeleteFailed;

  /// On the KPI tiles or overview: photos delete title.
  ///
  /// In pl, this message translates to:
  /// **'Usunąć zdjęcie?'**
  String get kpiPhotosDeleteTitle;

  /// On the KPI tiles or overview: photos delete message.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia nie da się potem przywrócić.'**
  String get kpiPhotosDeleteMessage;

  /// On the KPI tiles or overview: close.
  ///
  /// In pl, this message translates to:
  /// **'Zamknij'**
  String get commonClose;

  /// On the KPI tiles or overview: photos tab.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia'**
  String get kpiPhotosTab;

  /// On the KPI tiles or overview: photos daily.
  ///
  /// In pl, this message translates to:
  /// **'Codziennie'**
  String get kpiPhotosDaily;

  /// On the KPI tiles or overview: photos every days.
  ///
  /// In pl, this message translates to:
  /// **'{days, plural, one{Co {days} dzień} other{Co {days} dni}}'**
  String kpiPhotosEveryDays(int days);

  /// On the KPI tiles or overview: photos every weeks.
  ///
  /// In pl, this message translates to:
  /// **'{weeks, plural, one{Co tydzień} few{Co {weeks} tygodnie} other{Co {weeks} tygodni}}'**
  String kpiPhotosEveryWeeks(int weeks);

  /// Number of progress photos across measurement sessions on the KPI photos card.
  ///
  /// In pl, this message translates to:
  /// **'{photos, plural, one{{photos} zdjęcie} few{{photos} zdjęcia} other{{photos} zdjęć}} z {sessions, plural, one{{sessions} sesji} other{{sessions} sesji}}'**
  String kpiPhotosCount(int photos, int sessions);

  /// On the KPI tiles or overview: photos from date.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcie z {date}'**
  String kpiPhotosFromDate(String date);

  /// On the KPI tiles or overview: photos last.
  ///
  /// In pl, this message translates to:
  /// **'ostatnie {date}'**
  String kpiPhotosLast(String date);

  /// On the KPI tiles or overview: photos empty.
  ///
  /// In pl, this message translates to:
  /// **'Po pierwszych zdjęciach pojawi się tu galeria.'**
  String get kpiPhotosEmpty;

  /// On the KPI tiles or overview: photos start.
  ///
  /// In pl, this message translates to:
  /// **'Start'**
  String get kpiPhotosStart;

  /// On the KPI tiles or overview: photos now.
  ///
  /// In pl, this message translates to:
  /// **'Teraz'**
  String get kpiPhotosNow;

  /// On the KPI tiles or overview: photos all sessions.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie sesje'**
  String get kpiPhotosAllSessions;

  /// On the KPI tiles or overview: photos hide.
  ///
  /// In pl, this message translates to:
  /// **'Ukryj'**
  String get kpiPhotosHide;

  /// On the KPI tiles or overview: photos comparison label.
  ///
  /// In pl, this message translates to:
  /// **'{side}: zdjęcie {number} z {date}'**
  String kpiPhotosComparisonLabel(String side, int number, String date);

  /// On the KPI tiles or overview: photos before plan.
  ///
  /// In pl, this message translates to:
  /// **'przed planem'**
  String get kpiPhotosBeforePlan;

  /// On the KPI tiles or overview: photos plan week.
  ///
  /// In pl, this message translates to:
  /// **'tydzień {week}'**
  String kpiPhotosPlanWeek(int week);

  /// On the KPI tiles or overview: photos older.
  ///
  /// In pl, this message translates to:
  /// **'Starsze zdjęcia'**
  String get kpiPhotosOlder;

  /// On the KPI tiles or overview: photos newer.
  ///
  /// In pl, this message translates to:
  /// **'Nowsze zdjęcia'**
  String get kpiPhotosNewer;

  /// On the KPI tiles or overview: photos date label.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcie {number} z {date}'**
  String kpiPhotosDateLabel(int number, String date);

  /// On the KPI tiles or overview: photos hidden label.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia są ukryte ({note}). Przesuń w lewo, aby je pokazać.'**
  String kpiPhotosHiddenLabel(String note);

  /// On the KPI tiles or overview: photos release.
  ///
  /// In pl, this message translates to:
  /// **'Puść'**
  String get kpiPhotosRelease;

  /// On the KPI tiles or overview: photos keep sliding.
  ///
  /// In pl, this message translates to:
  /// **'Dalej'**
  String get kpiPhotosKeepSliding;

  /// On the KPI tiles or overview: photos slide left.
  ///
  /// In pl, this message translates to:
  /// **'Przesuń w lewo, aby pokazać'**
  String get kpiPhotosSlideLeft;

  /// On the KPI tiles or overview: strength title.
  ///
  /// In pl, this message translates to:
  /// **'Siła'**
  String get kpiStrengthTitle;

  /// On the KPI tiles or overview: strength table.
  ///
  /// In pl, this message translates to:
  /// **'Tabela'**
  String get kpiStrengthTable;

  /// On the KPI tiles or overview: strength chart.
  ///
  /// In pl, this message translates to:
  /// **'Wykres'**
  String get kpiStrengthChart;

  /// On the KPI tiles or overview: strength table note.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie serie, od najnowszego treningu'**
  String get kpiStrengthTableNote;

  /// On the KPI tiles or overview: strength chart note.
  ///
  /// In pl, this message translates to:
  /// **'Najwyższy ciężar na treningu i powtórzenia z nim'**
  String get kpiStrengthChartNote;

  /// On the KPI tiles or overview: strength empty.
  ///
  /// In pl, this message translates to:
  /// **'Po pierwszym treningu pojawią się tu wyniki.'**
  String get kpiStrengthEmpty;

  /// On the KPI tiles or overview: strength view.
  ///
  /// In pl, this message translates to:
  /// **'Widok'**
  String get kpiStrengthView;

  /// On the KPI tiles or overview: strength both plans.
  ///
  /// In pl, this message translates to:
  /// **'Oba'**
  String get kpiStrengthBothPlans;

  /// On the KPI tiles or overview: strength chart hint.
  ///
  /// In pl, this message translates to:
  /// **'Dotknij ćwiczenia, aby wyróżnić jego linię i zobaczyć powtórzenia. Przesuń palcem po wykresie, aby odczytać trening.'**
  String get kpiStrengthChartHint;

  /// On the KPI tiles or overview: strength chart label.
  ///
  /// In pl, this message translates to:
  /// **'Najwyższy ciężar na treningach'**
  String get kpiStrengthChartLabel;

  /// On the KPI tiles or overview: strength chart reading.
  ///
  /// In pl, this message translates to:
  /// **'{date}, {plans}: {results}'**
  String kpiStrengthChartReading(String date, String plans, String results);

  /// On the KPI tiles or overview: strength higher weight.
  ///
  /// In pl, this message translates to:
  /// **'ciężar wyższy niż na poprzednim treningu'**
  String get kpiStrengthHigherWeight;

  /// On the KPI tiles or overview: strength exercise.
  ///
  /// In pl, this message translates to:
  /// **'Ćwiczenie'**
  String get kpiStrengthExercise;

  /// On the KPI tiles or overview: strength missing result.
  ///
  /// In pl, this message translates to:
  /// **'brak'**
  String get kpiStrengthMissingResult;

  /// On the KPI tiles or overview: strength improved result.
  ///
  /// In pl, this message translates to:
  /// **'więcej niż poprzednio: {results}'**
  String kpiStrengthImprovedResult(String results);

  /// The short hours unit printed beside a large sleep duration.
  ///
  /// In pl, this message translates to:
  /// **'h'**
  String get commonHourUnit;

  /// The short minutes unit printed beside a large sleep duration.
  ///
  /// In pl, this message translates to:
  /// **'min'**
  String get commonMinuteUnit;

  /// For screen readers on the Home area bar: the area name and its current status.
  ///
  /// In pl, this message translates to:
  /// **'{name}: {status}'**
  String homeAreaState(String name, String status);

  /// Name of the kind of notification that says a rest between sets has ended, as the phone lists it in its notification settings.
  ///
  /// In pl, this message translates to:
  /// **'Koniec przerwy'**
  String get trainingRestChannelName;

  /// Description of the kind of notification that says a rest between sets has ended, shown by the phone in its notification settings.
  ///
  /// In pl, this message translates to:
  /// **'Gdy przerwa między seriami skończy się, kiedy aplikacja jest w tle.'**
  String get trainingRestChannelDescription;

  /// Title of the notification shown when a rest between sets ends while the app is in the background.
  ///
  /// In pl, this message translates to:
  /// **'Koniec przerwy'**
  String get trainingRestNotificationTitle;

  /// Text of the notification shown when a rest between sets ends while the app is in the background: the number of the next set and the exercise's name.
  ///
  /// In pl, this message translates to:
  /// **'Czas na serię {set}: {exercise}.'**
  String trainingRestNotificationBody(int set, String exercise);

  /// Live Activity of a rest, on the iPhone Lock Screen and in the Dynamic Island: the title while the rest goes on, with the exercise's name. One line, shrunk a little when long.
  ///
  /// In pl, this message translates to:
  /// **'Przerwa · {exercise}'**
  String trainingCountdownTitle(String exercise);

  /// Live Activity of a rest: the title once the rest is over, shown by the system even with the app asleep. One line.
  ///
  /// In pl, this message translates to:
  /// **'Koniec przerwy'**
  String get trainingCountdownOver;

  /// Live Activity of a rest: in place of the time left once the rest is over; the next set starts now. Very short: it also sits beside the camera in the Dynamic Island.
  ///
  /// In pl, this message translates to:
  /// **'Teraz'**
  String get trainingCountdownNow;

  /// Live Activity of a rest: small grey label above the set that comes after the rest.
  ///
  /// In pl, this message translates to:
  /// **'Dalej'**
  String get trainingCountdownNext;

  /// Live Activity of a rest: the set that comes after the rest, under the label trainingCountdownNext.
  ///
  /// In pl, this message translates to:
  /// **'Seria {number}'**
  String trainingCountdownSet(int number);

  /// Live Activity of a rest, once the rest is over: the set to do now, in bold above the exercise's name.
  ///
  /// In pl, this message translates to:
  /// **'Czas na serię {number}'**
  String trainingCountdownSetNow(int number);

  /// Live Activity of a rest: what VoiceOver says for the track of sets while the rest goes on.
  ///
  /// In pl, this message translates to:
  /// **'Przerwa przed serią {number} z {count}'**
  String trainingCountdownTrackLabel(int number, int count);

  /// Live Activity of a rest: what VoiceOver says for the track of sets once the rest is over.
  ///
  /// In pl, this message translates to:
  /// **'Czas na serię {number} z {count}'**
  String trainingCountdownTrackOverLabel(int number, int count);

  /// Browser demo: what the app is, in the panel beside the phone on a wide screen.
  ///
  /// In pl, this message translates to:
  /// **'Aplikacja na telefon, która pomaga osiągać wyniki na siłowni. Dzień po dniu prowadzi trening, sen, jedzenie i pomiary ciała.'**
  String get demoFrameAbout;

  /// Browser demo: note in the panel beside the phone that this is a demo with sample data, kept in the browser.
  ///
  /// In pl, this message translates to:
  /// **'To wersja demo z przykładowymi danymi. Wszystko, co zmienisz, zostaje tylko w tej przeglądarce.'**
  String get demoFrameNote;

  /// Browser demo: heading over the choice of phones the app is shown on.
  ///
  /// In pl, this message translates to:
  /// **'Telefon'**
  String get demoFramePhoneTitle;

  /// Browser demo: heading over the choice of the app's language.
  ///
  /// In pl, this message translates to:
  /// **'Język'**
  String get demoFrameLanguageTitle;

  /// Browser demo: link to the source code on GitHub.
  ///
  /// In pl, this message translates to:
  /// **'Kod na GitHubie'**
  String get demoFrameCodeLink;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'pl',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
