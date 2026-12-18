// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get commonBack => 'Retour';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonUndo => 'Annuler';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonRemove => 'Supprimer';

  @override
  String get commonChoose => 'Choisir';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonSettingsLoadFailed =>
      'Impossible de charger les paramètres.';

  @override
  String get commonChangeSaveFailed =>
      'Impossible d’enregistrer la modification.';

  @override
  String commonStepperLess(String label) {
    return '$label : moins';
  }

  @override
  String commonStepperMore(String label) {
    return '$label : plus';
  }

  @override
  String get commonWeekdayShortMonday => 'Lu';

  @override
  String get commonWeekdayShortTuesday => 'Ma';

  @override
  String get commonWeekdayShortWednesday => 'Me';

  @override
  String get commonWeekdayShortThursday => 'Je';

  @override
  String get commonWeekdayShortFriday => 'Ve';

  @override
  String get commonWeekdayShortSaturday => 'Sa';

  @override
  String get commonWeekdayShortSunday => 'Di';

  @override
  String get sleepAreaName => 'Sommeil';

  @override
  String get foodAreaName => 'Nutrition';

  @override
  String get trainingAreaName => 'Entraînement';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'Violet';

  @override
  String get supplementColorFuchsia => 'Fuchsia';

  @override
  String get supplementColorRose => 'Rouge';

  @override
  String get supplementColorOrange => 'Orange';

  @override
  String get supplementColorAmber => 'Jaune';

  @override
  String get supplementColorGreen => 'Vert';

  @override
  String get supplementColorTeal => 'Turquoise';

  @override
  String get supplementColorSky => 'Bleu';

  @override
  String get supplementShapeCapsule => 'Gélule';

  @override
  String get supplementShapeSoftgel => 'Capsule molle';

  @override
  String get supplementShapeTablet => 'Comprimé';

  @override
  String get supplementShapeCaplet => 'Comprimé oblong';

  @override
  String get supplementShapeGummy => 'Gomme';

  @override
  String get supplementShapeScoop => 'Poudre';

  @override
  String get supplementShapeDrop => 'Gouttes';

  @override
  String get homeGreeting => 'Bonjour';

  @override
  String get homeProfileButton => 'Votre profil';

  @override
  String get homeAreasLabel => 'Domaines de la journée';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed objectifs',
      one: '$needed objectif',
    );
    return '$day : $met sur $_temp0';
  }

  @override
  String get homeDayEnded =>
      'Cette journée est terminée, son résultat est définitif.';

  @override
  String get homeBackToToday => 'Revenir à aujourd’hui';

  @override
  String get homePebbleNothingNeeded => 'Aucune action requise';

  @override
  String get homePebbleNothingToDo => 'Rien à faire';

  @override
  String get homePebbleNeedsAction => 'Action requise';

  @override
  String get homePebbleInProgress => 'En cours';

  @override
  String get homePebbleJustDone => 'Tout juste terminé';

  @override
  String get homePebbleDone => 'Terminé';

  @override
  String get homePebblePostponed => 'Reporté';

  @override
  String get homePebbleMissed => 'Manqué';

  @override
  String get sleepNightsLoadFailed => 'Impossible de charger les nuits.';

  @override
  String sleepNightTitle(String days) {
    return 'Nuit $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return 'réveil le $date';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return 'réveil le $date, nuit en cours';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'Endormissement';

  @override
  String get sleepNightEntryWokeLabel => 'Réveil';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'prévu $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'Sans heure de réveil, la nuit continue. Vous la terminez avec le bouton « $button ».';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return 'Au total $duration, $percent % de l’objectif.';
  }

  @override
  String get sleepNightEntryWakeMissing => 'Indiquez l’heure de réveil.';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'Le réveil doit venir après l’endormissement.';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'Cela fait plus de $duration de sommeil. Vérifiez les deux heures.';
  }

  @override
  String get sleepNightEntryWakeAhead =>
      'Le réveil ne peut pas être plus tard que maintenant.';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'Endormissement à $time enregistré';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'Nuit $days enregistrée : $duration';
  }

  @override
  String get sleepNoTime => 'non défini';

  @override
  String get sleepNoEntry => 'aucune entrée';

  @override
  String get sleepTypeInHint => 'Saisissez-la à la main.';

  @override
  String sleepNightTileGoal(String duration) {
    return 'objectif : $duration de sommeil';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'Le temps de sommeil commence à compter à $time.';
  }

  @override
  String get sleepNightTileSleepingCaption =>
      'C’est votre temps de sommeil jusqu’ici.';

  @override
  String sleepNightTileGoalReached(String duration) {
    return 'Objectif de $duration atteint.';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'En vous couchant maintenant, vous aurez assez dormi à $time.';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'Cette nuit n’a pas encore d’entrée. Touchez une heure pour la saisir.';

  @override
  String get sleepNightTileBedButton => 'Je vais dormir';

  @override
  String get sleepNightTileWakeButton => 'Je me lève';

  @override
  String get sleepNightTileRatingQuestion => 'Comment avez-vous dormi ?';

  @override
  String get sleepRatingBad => 'Mal';

  @override
  String get sleepRatingNormal => 'Normalement';

  @override
  String get sleepRatingGood => 'Bien';

  @override
  String get sleepNightTileAsleepLabel => 's’endormir';

  @override
  String get sleepNightTileWokeLabel => 'réveil';

  @override
  String get sleepNightTilePlannedLabel => 'prévu';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'Heure d’endormissement : $time.';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'Heure de réveil : $time.';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'Heure de réveil prévue : $time.';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'Endormez-vous d’abord.';

  @override
  String sleepNightTileCountdown(String time) {
    return 'vous dormirez dans $time';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'Vous dormirez dans $minutes min';
  }

  @override
  String get sleepNightTileSoonerButton =>
      'Je m’endormirai plus tôt : 10 minutes de moins';

  @override
  String get sleepNightTileLaterButton =>
      'Je m’endormirai plus tard : 10 minutes de plus';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dernières nuits',
      one: 'Dernière nuit',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'moy. $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'objectif $duration';
  }

  @override
  String get sleepRecentNightsChartLabel =>
      'Heures de sommeil des dernières nuits';

  @override
  String get sleepRecentNightsHint =>
      'Touchez une colonne pour saisir ou corriger une nuit.';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night : $value.';
  }

  @override
  String foodGoalOf(String amount) {
    return 'sur $amount';
  }

  @override
  String get foodNutritionTileTitle => 'Calories et macros';

  @override
  String get foodNutritionLoadFailed =>
      'Impossible de charger les calories et les macronutriments.';

  @override
  String get foodCalories => 'Calories';

  @override
  String get foodCaloriesEatenLabel => 'Calories consommées';

  @override
  String foodCaloriesEaten(String amount) {
    return 'Calories consommées : $amount';
  }

  @override
  String get foodMacroProtein => 'Protéines';

  @override
  String get foodMacroFat => 'Lipides';

  @override
  String get foodMacroCarbs => 'Glucides';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, grammes consommés';
  }

  @override
  String get foodNutritionMetButton => 'Objectifs atteints';

  @override
  String get foodNutritionGoalSet =>
      'Calories et macros réglés sur l’objectif.';

  @override
  String get foodNutritionEditButton => 'Modifier à la main';

  @override
  String get foodNutritionEditSubtitle => 'Consommé aujourd’hui jusqu’ici';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'objectif $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, objectif $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return 'Saisissez un nombre entier jusqu’à $max';
  }

  @override
  String get foodSupplementsTileTitle => 'Compléments';

  @override
  String get foodSupplementsEmpty =>
      'Vous n’avez pas de compléments. Ajoutez-les dans le Profil.';

  @override
  String get foodSupplementsLoadFailed =>
      'Impossible de charger les compléments.';

  @override
  String foodSupplementsTakenOf(int count) {
    return 'sur $count pris';
  }

  @override
  String foodSupplementsTaken(int done, int count) {
    return '$done sur $count pris';
  }

  @override
  String get foodSupplementTaken => 'pris';

  @override
  String foodSupplementReminder(String time) {
    return 'rappel à $time';
  }

  @override
  String get foodWaterTileTitle => 'Eau';

  @override
  String get foodWaterLoadFailed => 'Impossible de charger l’eau.';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return '$drunk bus sur $goal';
  }

  @override
  String get foodWaterGlassesLabel => 'Verres bus';

  @override
  String foodWaterGlass(int number) {
    return 'Verre $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal verres',
      one: '$goal verre',
    );
    return '$drunk sur $_temp0';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return '$amount chacun';
  }

  @override
  String get foodWaterAddLabel => 'Quantité d’eau à ajouter';

  @override
  String get foodWaterLiters => 'Litres';

  @override
  String get foodWaterMilliliters => 'Millilitres';

  @override
  String get settingLanguageTitle => 'Langue';

  @override
  String get settingLanguageSystem => 'Langue du système';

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
      'Si l’application n’existe pas dans la langue du téléphone, elle s’affiche en anglais.';

  @override
  String get trainingRestChannelName => 'Fin du repos';

  @override
  String get trainingRestChannelDescription =>
      'Quand un repos entre deux séries se termine alors que l’application est en arrière-plan.';

  @override
  String get trainingRestNotificationTitle => 'Le repos est terminé';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'C’est l’heure de la série $set : $exercise.';
  }
}
