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
