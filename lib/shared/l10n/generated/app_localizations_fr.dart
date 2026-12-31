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
  String get settingProfileTitle => 'Profil';

  @override
  String get settingProfileSubtitle => 'Tes objectifs et tes programmes';

  @override
  String get settingProfileStartDate =>
      'Je travaille sur mes objectifs depuis le';

  @override
  String settingProfileStartNote(String status) {
    return 'Les jours précédant cette date ne comptent pas. Leurs indicateurs affichent « $status ».';
  }

  @override
  String get settingProfileGoalsTitle => 'Objectifs et réglages';

  @override
  String get settingProfileGoalsNote =>
      'Les modifications apparaissent immédiatement sur l’accueil et pendant l’entraînement.';

  @override
  String get settingTrainingPlansTitle => 'Programmes d’entraînement';

  @override
  String get settingTrainingPlansNote =>
      'Exercices, séries, répétitions, consignes et vidéos.';

  @override
  String commonTrainingPlanName(String letter) {
    return 'Entraînement $letter';
  }

  @override
  String get settingImportPlans => 'Importer un fichier';

  @override
  String get settingImportPlansNote => 'Archive ZIP avec les programmes A et B';

  @override
  String get settingImportOpenFailed => 'Impossible d’ouvrir le fichier.';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remplacer les programmes ?',
      one: 'Remplacer le programme ?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first et $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return 'Le fichier contient $names, avec $exercises et $photos. Les exercices existants de ces programmes seront supprimés avec leurs photos et séries enregistrées.';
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
  String get settingImportReplace => 'Remplacer';

  @override
  String settingImportSucceeded(String names) {
    return 'Import terminé : $names.';
  }

  @override
  String get settingImportFailed => 'Impossible d’importer les programmes.';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, exercice $exercise';
  }

  @override
  String get settingImportFileLocation => 'Fichier plans.json';

  @override
  String get settingImportNotArchive => 'Ce fichier n’est pas une archive ZIP.';

  @override
  String get settingImportNoPlans =>
      'L’archive ne contient pas le fichier plans.json.';

  @override
  String get settingImportUnknownFormat =>
      'Le fichier plans.json ne contient pas de programmes dans un format pris en charge par cette version de l’application.';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location : la valeur « $field » est absente ou non valide.';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location : la photo « $file » manque dans l’archive.';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location : « $file » n’est pas une image JPEG, PNG ou WebP, ou dépasse 5 Mo.';
  }

  @override
  String get settingSleepGoal => 'Objectif de sommeil';

  @override
  String get settingSleepLatency => 'Temps d’endormissement';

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
    return '$goal de sommeil · $latency pour s’endormir';
  }

  @override
  String get settingFoodDailyGoals => 'Objectifs quotidiens';

  @override
  String get settingFoodGlassesPerDay => 'Verres par jour';

  @override
  String get settingFoodGlassSize => 'Contenance d’un verre';

  @override
  String get settingFoodDailyWater => 'Objectif d’eau quotidien';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    String _temp0 = intl.Intl.pluralLogic(
      glasses,
      locale: localeName,
      other: '$glasses verres d’eau',
      one: '$glasses verre d’eau',
    );
    return '$calories kcal · $protein g de protéines · $_temp0';
  }

  @override
  String get settingSupplementLookNote =>
      'Touche l’illustration pour choisir la forme et la couleur.';

  @override
  String get settingSupplementAdd => 'Ajouter un complément';

  @override
  String get settingSupplementNew => 'Nouveau complément';

  @override
  String get settingSupplementName => 'Nom du complément';

  @override
  String get settingName => 'Nom';

  @override
  String get settingSupplementDose => 'Dose';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'Dose : $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'Supprimer : $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'Apparence : $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'Apparence : $name, $shape, $color';
  }

  @override
  String get settingSupplementShape => 'Forme';

  @override
  String get settingSupplementColor => 'Couleur';

  @override
  String get commonDone => 'Terminé';

  @override
  String get settingSupplementReminder => 'Rappel';

  @override
  String get settingSupplementReminderAdd => 'Ajouter un rappel';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'Ajouter un rappel : $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'Rappel : $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'Supprimer le rappel : $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'Cette semaine, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'La semaine prochaine commencera avec les mêmes réglages.';

  @override
  String get settingTrainingCount => 'Nombre d’entraînements';

  @override
  String get settingTrainingCountHint =>
      'Au moins autant que d’entraînements placés sur des jours';

  @override
  String get settingTrainingCountLabel => 'Nombre d’entraînements par semaine';

  @override
  String get settingTrainingTimes => 'Heures de début';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'Heure de début, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entraînements',
      one: '$count entraînement',
    );
    return '$_temp0';
  }

  @override
  String get settingTrainingNoDays => 'aucun jour d’entraînement défini';

  @override
  String get settingPlanFocus => 'Groupes musculaires';

  @override
  String get settingPlanFocusHint => 'p. ex. jambes, dos';

  @override
  String get commonExercises => 'Exercices';

  @override
  String get settingPlanExerciseOrder =>
      'Les exercices s’affichent dans cet ordre sur l’écran d’entraînement.';

  @override
  String get settingPlanExerciseAdd => 'Ajouter un exercice';

  @override
  String commonExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices',
      one: '$count exercice',
    );
    return '$_temp0';
  }

  @override
  String get commonNoExercises => 'aucun exercice';

  @override
  String get settingPlanExerciseRemove => 'Supprimer l’exercice ?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'L’exercice sera supprimé du programme $plan.';
  }

  @override
  String get commonPhotosLoadFailed =>
      'Impossible de charger les photos de la galerie.';

  @override
  String get settingPlanNewExercise => 'Nouvel exercice';

  @override
  String get settingPlanExerciseUnnamed => 'Sans nom';

  @override
  String get settingPlanExerciseHasInstructions => 'avec consignes';

  @override
  String get settingPlanExerciseHasVideo => 'avec vidéo';

  @override
  String get settingPlanExerciseName => 'Nom de l’exercice';

  @override
  String get settingPlanSets => 'Séries';

  @override
  String settingPlanSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '$count série',
    );
    return '$_temp0 × $reps';
  }

  @override
  String get commonReps => 'Répétitions';

  @override
  String get settingPlanRepsPerSet => 'Répétitions par série';

  @override
  String get settingPlanRepsHint => 'p. ex. 8–10';

  @override
  String get settingPlanRest => 'Repos entre les séries';

  @override
  String get settingPlanInstructionsLabel => 'Exécution : une étape par ligne';

  @override
  String get commonExerciseInstructions => 'Exécution';

  @override
  String get settingPlanInstructionsHint =>
      'P. ex. assieds-toi bien au fond, le dos contre le dossier.\nPousse avec toute la plante des pieds.';

  @override
  String get settingPlanVideo => 'Vidéo (lien)';

  @override
  String get settingPlanVideoLink => 'Lien vers la vidéo';

  @override
  String get settingPlanMoveUp => 'Monter';

  @override
  String get settingPlanMoveDown => 'Descendre';

  @override
  String settingPlanPhotoCount(int count, int max) {
    return 'Photos ($count sur $max)';
  }

  @override
  String commonPhotoNumber(int number) {
    return 'Photo $number';
  }

  @override
  String settingPlanPhotoWithCaption(int number, String caption) {
    return 'Photo $number : $caption';
  }

  @override
  String settingPlanPhotoReplaceLabel(String photo) {
    return 'Remplacer : $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'Supprimer : $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'Légende de la photo $number';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'Ajouter des photos : $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'Légende';

  @override
  String get settingKpiPlan => 'Programme';

  @override
  String get settingKpiPlanNote =>
      'KPI suit les 12 semaines du programme à partir de cette date, avec des bilans après les semaines 4, 8 et 12.';

  @override
  String get settingKpiPlanStart => 'Début du programme';

  @override
  String get settingKpiPlanStartHint => 'jour des premières mesures';

  @override
  String get commonWeight => 'Poids';

  @override
  String settingKpiWeightNote(int weeks, String steady, String loss) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semaines',
      one: '$weeks semaine',
    );
    return 'Objectif : maintenir le poids ou en perdre un peu. La moyenne de la semaine est comparée à celle d’il y a $_temp0. Une variation de ±$steady kg au plus est stable. Une baisse jusqu’à $loss kg est légère. Au-delà, elle est « trop rapide ». Une hausse de plus de $steady kg compte comme une prise de poids.';
  }

  @override
  String get settingKpiSteadyWeight => 'Poids stable';

  @override
  String get settingKpiSteadyWeightHint => 'la moyenne varie d’au plus ±';

  @override
  String get settingKpiSlightLoss => 'Légère baisse';

  @override
  String get settingKpiSlightLossHint => 'la moyenne baisse d’au plus';

  @override
  String get settingKpiPeriod => 'Période';

  @override
  String get settingKpiWeightPeriod => 'Période de comparaison du poids';

  @override
  String get settingKpiWeighDays => 'Jours de pesée';

  @override
  String get settingKpiWeighDaysNote =>
      'Pèse-toi de préférence 3 à 4 fois par semaine, les mêmes jours. La tuile te le rappelle ces jours-là.';

  @override
  String get settingKpiWaist => 'Tour de taille';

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
      other: '$weeks semaines',
      one: '$weeks semaine',
    );
    return 'Objectif : perdre $minimum–$maximum cm en $_temp0. En dessous, c’est « trop lent » et au-dessus, « trop rapide ». Un écart inférieur à $threshold cm ne compte pas comme un changement.';
  }

  @override
  String get settingKpiWaistPeriod =>
      'Période de comparaison du tour de taille';

  @override
  String get settingKpiLossMinimum => 'Baisse minimale';

  @override
  String get settingKpiLossMaximum => 'Baisse maximale';

  @override
  String get settingKpiMeasureEvery => 'Mesurer tous les';

  @override
  String get settingKpiMeasurementReminder => 'la tuile te le rappellera';

  @override
  String get settingKpiWaistEvery => 'Fréquence de mesure du tour de taille';

  @override
  String get settingKpiCircumferences => 'Bras, poitrine et cuisse';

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
      other: '$weeks semaines',
      one: '$weeks semaine',
    );
    return 'Objectif : éviter une baisse et gagner idéalement $minimum–$maximum cm en $_temp0. La dernière mesure est comparée à celle de la période choisie, ou à la première si l’historique est plus court. Un écart inférieur à $threshold cm ne compte pas comme un changement.';
  }

  @override
  String get settingKpiGainMinimum => 'Hausse minimale souhaitée';

  @override
  String get settingKpiGainMaximum => 'Hausse maximale souhaitée';

  @override
  String get settingKpiCircumferencesPeriod =>
      'Période de comparaison des mensurations';

  @override
  String get settingKpiCircumferencesEvery =>
      'Fréquence de mesure des mensurations';

  @override
  String get commonProgressPhotos => 'Photos de progression';

  @override
  String get settingKpiProgressPhotosNote =>
      'Désactivé par défaut. Les photos de la vue KPI complète restent masquées jusqu’à ce que tu les affiches.';

  @override
  String get settingKpiShowPhotos => 'Afficher les photos précédentes';

  @override
  String get settingKpiPhotosEvery => 'Prendre des photos tous les';

  @override
  String settingKpiWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '$count semaine',
    );
    return '$_temp0';
  }

  @override
  String settingKpiDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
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
    return 'Poids de −$loss à +$steady kg / $weightPeriod · taille : baisse de $waistMin–$waistMax cm / $waistPeriod · autres mensurations stables';
  }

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
  String get settingAccountTitle => 'Compte';

  @override
  String get settingAccountNote =>
      'Une copie de vos données sur le serveur et les mêmes données sur chacun de vos appareils.';

  @override
  String get settingAccountSignInRow => 'Se connecter';

  @override
  String get settingAccountSignedOut => 'Non connecté';

  @override
  String get settingAccountSignedIn => 'Connecté';

  @override
  String get settingAccountSignOutNote =>
      'Après la déconnexion, vos données restent sur ce téléphone.';

  @override
  String get settingAccountSignOut => 'Se déconnecter';

  @override
  String get settingAccountSignOutFailed => 'Impossible de se déconnecter.';

  @override
  String get settingAccountEmailNote =>
      'Un code de connexion arrivera à cette adresse, sans mot de passe. La première connexion crée le compte. Le compte garde une copie de vos données et les transfère d’un appareil à l’autre.';

  @override
  String get settingAccountEmail => 'E-mail';

  @override
  String get settingAccountEmailField => 'Adresse e-mail';

  @override
  String get settingAccountEmailPlaceholder => 'vous@example.com';

  @override
  String get settingAccountSending => 'Envoi…';

  @override
  String get settingAccountSendCode => 'Envoyer le code';

  @override
  String get settingAccountEnterEmail => 'Saisissez votre adresse e-mail.';

  @override
  String settingAccountCodeSent(String email) {
    return 'Nous avons envoyé le code à $email.';
  }

  @override
  String get settingAccountCode => 'Code reçu par e-mail';

  @override
  String get settingAccountEnterCode => 'Saisissez le code reçu par e-mail.';

  @override
  String get settingAccountSigningIn => 'Connexion…';

  @override
  String get settingAccountSignIn => 'Se connecter';

  @override
  String get settingAccountChangeEmail => 'Changer d’adresse';

  @override
  String get settingSignInCodeInvalid => 'Le code est incorrect ou a expiré.';

  @override
  String get settingSignInEmailInvalid =>
      'Cette adresse e-mail ne semble pas valide.';

  @override
  String get settingSignInTooManyAttempts =>
      'Trop de tentatives. Réessayez dans quelques minutes.';

  @override
  String get settingSignInOffline => 'Pas de connexion Internet.';

  @override
  String get settingSignInFailed => 'Échec. Réessayez.';

  @override
  String get settingSyncTitle => 'Synchronisation';

  @override
  String get settingSyncNote =>
      'Vos données sont enregistrées sur le téléphone. Elles vont sur le compte quand il y a Internet, puis sur vos autres appareils. Pour l’instant, les photos restent uniquement sur le téléphone.';

  @override
  String get settingSyncState => 'État';

  @override
  String get settingSyncNow => 'Synchroniser maintenant';

  @override
  String get settingSyncRunning => 'Synchronisation…';

  @override
  String get settingSyncNever => 'Pas encore synchronisé';

  @override
  String settingSyncDone(String moment) {
    return 'Synchronisé $moment';
  }

  @override
  String settingSyncLast(String moment) {
    return 'Dernière fois $moment';
  }

  @override
  String get settingSyncOffline =>
      'Pas de connexion, les modifications attendent';

  @override
  String get settingSyncSessionExpired =>
      'La session a expiré. Reconnectez-vous';

  @override
  String get settingSyncFailed => 'Échec de la synchronisation';

  @override
  String settingSyncProblemWithLast(String problem, String last) {
    return '$problem. $last';
  }

  @override
  String settingSyncTodayAt(String time) {
    return 'aujourd’hui à $time';
  }

  @override
  String settingSyncYesterdayAt(String time) {
    return 'hier à $time';
  }

  @override
  String settingSyncDateAt(String date, String time) {
    return 'le $date à $time';
  }

  @override
  String get settingDeveloperTitle => 'Mode développeur';

  @override
  String get settingDeveloperRow => 'Développeur';

  @override
  String get settingDeveloperRowValue => 'Outils pour tester l’application';

  @override
  String get settingDeveloperDialogTitle => 'Activer le mode développeur ?';

  @override
  String get settingDeveloperDialogBody =>
      'Dans Profil apparaîtra « Développeur » : des outils pour tester l’application. Le mode se désactivera au prochain lancement de l’application.';

  @override
  String get settingDeveloperDialogConfirm => 'Activer';

  @override
  String get developerTitle => 'Développeur';

  @override
  String get developerActionFailed =>
      'Échec. Les détails sont dans les journaux.';

  @override
  String get developerIslandTitle => 'Dynamic Island';

  @override
  String get developerIslandNote =>
      'Le compte à rebours du repos sur l’écran verrouillé et dans la Dynamic Island, sans entraînement, avec un son à la fin. Fonctionne sur un iPhone avec iOS 16.2 ou ultérieur.';

  @override
  String get developerShowRest => 'Afficher un repos';

  @override
  String developerShowRestValue(String time) {
    return 'Compte à rebours depuis $time';
  }

  @override
  String developerRestStarted(String time) {
    return 'Un repos de $time a commencé. Quittez l’application pour le voir.';
  }

  @override
  String get developerEndRest => 'Terminer le repos';

  @override
  String get developerEndRestValue =>
      'Retire le compte à rebours et la notification';

  @override
  String get developerRestEnded => 'Compte à rebours terminé.';

  @override
  String get developerSampleExercise => 'Presse à cuisses';

  @override
  String get trainingStartTitle => 'Musculation';

  @override
  String get trainingWorkoutLoadFailed =>
      'Impossible de charger l’entraînement.';

  @override
  String get trainingStartResume => 'Reprendre l’entraînement';

  @override
  String get trainingStartBegin => 'Commencer l’entraînement';

  @override
  String get trainingStartNothingPlanned =>
      'Aucun entraînement prévu aujourd’hui.';

  @override
  String trainingStartStartedAt(String time) {
    return 'Commencé à $time';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return 'Terminé à $time';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return 'Terminé à $time · $duration';
  }

  @override
  String get trainingStartFinished => 'Terminé';

  @override
  String trainingStartPlannedAt(String time) {
    return 'Prévu aujourd’hui à $time';
  }

  @override
  String get trainingStartPlanned => 'Prévu aujourd’hui';

  @override
  String get trainingWeekTitle => 'Programme de la semaine';

  @override
  String get trainingWeekLoadFailed =>
      'Impossible de charger le programme de la semaine.';

  @override
  String get trainingWeekRackLabel => 'Entraînements de la semaine';

  @override
  String get trainingWeekMoveToDay =>
      'Déplace le kettlebell au-dessus d’un jour.';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'Déplace le kettlebell au-dessus d’un jour ou ramène-le sur le tapis.';

  @override
  String get trainingWeekDropOnMat =>
      'Relâche pour remettre l’entraînement sur le tapis.';

  @override
  String get trainingWeekDayActive =>
      'Un entraînement est en cours ce jour-là.';

  @override
  String get trainingWeekDayOccupied =>
      'Un entraînement est déjà prévu ce jour-là.';

  @override
  String get trainingWeekSwapDays =>
      'Relâche pour échanger les deux entraînements.';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    return 'Relâche pour programmer l’entraînement le $day.';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day : choisis le statut de l’entraînement.';
  }

  @override
  String get trainingWeekScheduleHint =>
      'Déplace un kettlebell du tapis vers le jour où tu veux t’entraîner. Touche un kettlebell déjà placé pour modifier son statut.';

  @override
  String get trainingWeekRescheduleHint =>
      'Déplace un kettlebell pour changer le jour de l’entraînement. Touche-le pour modifier son statut.';

  @override
  String get trainingWeekAllScheduled =>
      'Tous les entraînements sont programmés';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, aujourd’hui, $status';
  }

  @override
  String get trainingWeekBellSpare => 'entraînement à programmer';

  @override
  String get trainingWeekBellPlanned => 'entraînement prévu';

  @override
  String get trainingWeekBellTodo => 'entraînement à faire';

  @override
  String get trainingWeekBellActive => 'entraînement en cours';

  @override
  String get trainingWeekBellDone => 'entraînement terminé';

  @override
  String get trainingWeekBellMissed => 'entraînement manqué';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'Statut de l’entraînement, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'Prévu';

  @override
  String get trainingWeekStatusDone => 'Terminé';

  @override
  String get trainingWeekStatusMissed => 'Manqué';

  @override
  String get trainingChoiceTitle => 'Quel entraînement fais-tu aujourd’hui ?';

  @override
  String get trainingChoiceLastWorkout => 'Dernier entraînement';

  @override
  String get trainingChoiceToday => 'aujourd’hui';

  @override
  String get trainingChoiceYesterday => 'hier';

  @override
  String trainingChoiceDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a $count jour',
    );
    return '$_temp0';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'dernière fois le $date';
  }

  @override
  String get trainingSessionFinish => 'Terminer l’entraînement';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return 'Exercice $number sur $count';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '$count série',
    );
    return '$_temp0 × $reps rép.';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'Ce programme n’a pas encore d’exercices. Ajoute-les dans Profil → $plan.';
  }

  @override
  String get trainingGalleryMachinePhoto => 'Photo de la machine';

  @override
  String trainingGalleryPhotos(String name) {
    return 'Photos : $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'Photos et vidéo : $name';
  }

  @override
  String trainingGalleryPhotoLabel(String name, String caption) {
    return '$name : $caption';
  }

  @override
  String trainingGalleryShowPhoto(int number, String caption) {
    return 'Afficher la photo $number : $caption';
  }

  @override
  String get trainingGalleryShowVideo => 'Afficher la vidéo';

  @override
  String get trainingGalleryOpenFailed => 'Impossible d’ouvrir la vidéo.';

  @override
  String get trainingGalleryOpenVideo => 'Ouvrir la vidéo d’exécution';

  @override
  String get trainingGalleryVideoTitle => 'Vidéo d’exécution';

  @override
  String get trainingGalleryYouTube => 'Ouvrir sur YouTube';

  @override
  String trainingSessionExerciseName(int number, String name) {
    return '$number. $name';
  }

  @override
  String trainingSessionExerciseProgress(int done, int count) {
    return '$done/$count séries';
  }

  @override
  String trainingSessionSetsCompleted(int done, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '$count série',
    );
    return '$done sur $_temp0';
  }

  @override
  String get trainingSessionCompletedLabel => 'terminé';

  @override
  String get trainingFinishTitle => 'Terminer l’entraînement ?';

  @override
  String trainingFinishMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il te reste $count séries.',
      one: 'Il te reste $count série.',
    );
    return '$_temp0 Tes résultats enregistrés seront conservés.';
  }

  @override
  String get trainingFinishContinue => 'Continuer';

  @override
  String get trainingFinishConfirm => 'Terminer';

  @override
  String get trainingHistoryTitle => 'Entraînements précédents';

  @override
  String get trainingHistoryUnits => 'kg × répétitions';

  @override
  String get trainingHistoryDate => 'Date';

  @override
  String trainingSessionSet(int number) {
    return 'Série $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$set sur $count';
  }

  @override
  String trainingManualTitle(int number) {
    return 'Série $number : saisie manuelle';
  }

  @override
  String get trainingManualWeight => 'Charge';

  @override
  String get trainingSessionRepsUnit => 'rép.';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'Dernière fois : $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'Saisir à la main';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'la dernière fois $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set : comment ça s’est passé ?';
  }

  @override
  String get trainingRatingEasy => 'Facile';

  @override
  String get trainingRatingRight => 'Bien dosée';

  @override
  String get trainingRatingHard => 'Trop lourde';

  @override
  String get trainingRestTitle => 'Repos';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return '$rest avant la série $number';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return 'Il reste $time';
  }

  @override
  String trainingRestShorten(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Raccourcir de $seconds secondes',
      one: 'Raccourcir de $seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String trainingRestExtend(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Prolonger de $seconds secondes',
      one: 'Prolonger de $seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String get trainingRestSkip => 'Passer';

  @override
  String get trainingRestCompleted => 'repos terminé';

  @override
  String trainingWheelWeight(int number) {
    return 'Série $number : charge';
  }

  @override
  String trainingWheelReps(int number) {
    return 'Série $number : répétitions';
  }

  @override
  String get trainingSessionProgress => 'Progression de l’exercice';

  @override
  String get trainingSessionAllExercisesDone =>
      'Tous les exercices sont terminés';

  @override
  String get trainingSessionExerciseDone => 'Exercice terminé';

  @override
  String trainingSessionNextExercise(String name) {
    return 'Ensuite : $name';
  }

  @override
  String get trainingSessionNext => 'Suivant';

  @override
  String get trainingSessionNow => 'Maintenant';

  @override
  String get trainingSessionToday => 'Aujourd’hui';

  @override
  String get kpiMeasurementsTitle => 'Prochaines mesures';

  @override
  String get kpiMeasurementsChoice => 'Que mesures-tu ?';

  @override
  String get kpiMeasurementsWaist => 'Tour de taille';

  @override
  String get kpiMeasurementsCircumferences => 'Bras, poitrine, cuisse';

  @override
  String get kpiMeasurementsSummary => 'Bilan';

  @override
  String get kpiMeasurementsWeightToday => 'Poids aujourd’hui';

  @override
  String get kpiMeasurementsWaistToday => 'Tour de taille aujourd’hui';

  @override
  String get kpiMeasurementsCircumferencesToday =>
      'Bras, poitrine et cuisse aujourd’hui';

  @override
  String kpiMeasurementsPrevious(String amount, String date) {
    return 'Dernière fois : $amount ($date)';
  }

  @override
  String get kpiMeasurementsOptional =>
      'Saisis les mesures que tu prends aujourd’hui. Les champs vides seront ignorés.';

  @override
  String get kpiMeasurementsPreviousHint =>
      'Les chiffres gris indiquent tes dernières mesures.';

  @override
  String get kpiMeasurementsLoadFailed => 'Impossible de charger les mesures.';

  @override
  String get kpiMeasurementsSaveFailed =>
      'Impossible d’enregistrer la mesure. Réessaie.';

  @override
  String get kpiMeasurementsOverdue => 'en retard';

  @override
  String get kpiMeasurementsToday => 'aujourd’hui';

  @override
  String kpiMeasurementsDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'dans $days jours',
      one: 'dans $days jour',
    );
    return '$_temp0';
  }

  @override
  String get kpiMeasurementsNoneScheduled => 'Rien de programmé.';

  @override
  String get kpiMeasurementsAdd => 'Ajouter une mesure';

  @override
  String kpiMeasurementFieldLabel(String name, String unit) {
    return '$name, $unit';
  }

  @override
  String get kpiBodyTitle => 'Corps';

  @override
  String get kpiBodyNow => 'maintenant';

  @override
  String get kpiBodyFirstMeasurement => 'première mesure';

  @override
  String kpiBodyStartDate(String date) {
    return 'début le $date';
  }

  @override
  String get kpiBodyAtStart => 'au début';

  @override
  String get kpiBodyWeight => 'Poids corporel';

  @override
  String get kpiBodyNoMeasurement => 'aucune mesure';

  @override
  String kpiBodyBaseline(String label, String amount) {
    return '$label : $amount';
  }

  @override
  String get kpiBodyWaist => 'Taille';

  @override
  String get kpiBodyArm => 'Bras';

  @override
  String get kpiBodyChest => 'Poitrine';

  @override
  String get kpiBodyThigh => 'Cuisse';

  @override
  String get kpiOverviewTitle => 'Vue KPI complète';

  @override
  String get kpiOverviewSubtitle => 'Tous tes indicateurs sur une page';

  @override
  String get kpiOverviewSetStart =>
      'Définis le début du programme dans Profil, dans les réglages KPI';

  @override
  String kpiOverviewStartsOn(String date) {
    return 'Le programme commence le $date';
  }

  @override
  String kpiOverviewPlanComplete(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semaines du programme terminées',
      one: '$weeks semaine du programme terminée',
    );
    return '$_temp0';
  }

  @override
  String kpiOverviewPlanWeek(int week, int total) {
    return 'Semaine $week sur $total';
  }

  @override
  String get kpiOverviewMeasurement => 'Mesure';

  @override
  String get kpiOverviewLoadFailed => 'Impossible de charger les données KPI.';

  @override
  String get kpiTrainingProgressTitle => 'Progression à l’entraînement';

  @override
  String kpiTrainingProgressLegend(int percent) {
    return 'Vert : au moins $percent % d’exercices améliorés depuis la dernière fois';
  }

  @override
  String get kpiTrainingProgressLoadFailed =>
      'Impossible de charger les entraînements.';

  @override
  String get kpiTrainingSkipped => 'entraînement manqué';

  @override
  String get kpiTrainingFirst => 'premier entraînement : bon début';

  @override
  String kpiTrainingImproved(int better, int total) {
    return 'progression : $better exercices sur $total améliorés';
  }

  @override
  String kpiTrainingNotImproved(int better, int total) {
    return 'pas de progression : $better exercices sur $total améliorés';
  }

  @override
  String kpiTrainingProgressEntry(String date, String status) {
    return '$date : $status';
  }

  @override
  String kpiTrainingProgressEntryPlan(String date, String plan, String status) {
    return '$date, $plan : $status';
  }

  @override
  String get kpiTrainingExtra => 'Entraînement en plus';

  @override
  String kpiTrainingExtraPlan(String plan) {
    return '$plan, en plus';
  }

  @override
  String get kpiTrainingProgressEmpty =>
      'Après ton premier entraînement, son indicateur apparaîtra ici.';

  @override
  String kpiChartSemanticLabel(String name) {
    return '$name : graphique';
  }

  @override
  String get kpiChartAwaitingMeasurement =>
      'Le graphique apparaîtra après ta première mesure.';

  @override
  String get kpiNoMeasurements => 'Aucune mesure';

  @override
  String kpiWeightLatest(String amount, String date) {
    return 'Dernière mesure : $amount, $date';
  }

  @override
  String get kpiReferenceMeasurement => 'mesure de référence';

  @override
  String kpiWeightChangeSince(String amount, String date) {
    return '$amount depuis le $date';
  }

  @override
  String kpiWeightPoint(String date, String amount) {
    return '$date : $amount';
  }

  @override
  String get kpiCircumferencesTitle => 'Mensurations';

  @override
  String kpiCircumferencesLatest(String date) {
    return 'Écart par rapport à la référence · dernière mesure le $date';
  }

  @override
  String get kpiCircumferencesReference => 'référence';

  @override
  String get kpiCircumferencesChart => 'Évolution des mensurations';

  @override
  String kpiCircumferencesReading(String part, String amount, String change) {
    return '$part : $amount, $change';
  }

  @override
  String get kpiCircumferencesWaistLimits => 'seuils du tour de taille';

  @override
  String get kpiCircumferencesOtherLimits =>
      'seuils du bras, de la poitrine et de la cuisse';

  @override
  String get kpiPhotosAddFailed => 'Impossible d’ajouter les photos.';

  @override
  String get kpiPhotosDeleteFailed => 'Impossible de supprimer la photo.';

  @override
  String get kpiPhotosDeleteTitle => 'Supprimer la photo ?';

  @override
  String get kpiPhotosDeleteMessage => 'La photo ne pourra pas être récupérée.';

  @override
  String get commonClose => 'Fermer';

  @override
  String get kpiPhotosTab => 'Photos';

  @override
  String get kpiPhotosDaily => 'Tous les jours';

  @override
  String kpiPhotosEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tous les $days jours',
      one: 'Tous les $days jour',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Toutes les $weeks semaines',
      one: 'Chaque semaine',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosCount(int photos, int sessions) {
    String _temp0 = intl.Intl.pluralLogic(
      photos,
      locale: localeName,
      other: '$photos photos',
      one: '$photos photo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      sessions,
      locale: localeName,
      other: '$sessions séances',
      one: '$sessions séance',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String kpiPhotosFromDate(String date) {
    return 'Photo du $date';
  }

  @override
  String kpiPhotosLast(String date) {
    return 'dernières le $date';
  }

  @override
  String get kpiPhotosEmpty =>
      'La galerie apparaîtra ici après les premières photos.';

  @override
  String get kpiPhotosStart => 'Début';

  @override
  String get kpiPhotosNow => 'Maintenant';

  @override
  String get kpiPhotosAllSessions => 'Toutes les séances';

  @override
  String get kpiPhotosHide => 'Masquer';

  @override
  String kpiPhotosComparisonLabel(String side, int number, String date) {
    return '$side : photo $number du $date';
  }

  @override
  String get kpiPhotosBeforePlan => 'avant le programme';

  @override
  String kpiPhotosPlanWeek(int week) {
    return 'semaine $week';
  }

  @override
  String get kpiPhotosOlder => 'Photos plus anciennes';

  @override
  String get kpiPhotosNewer => 'Photos plus récentes';

  @override
  String kpiPhotosDateLabel(int number, String date) {
    return 'Photo $number du $date';
  }

  @override
  String kpiPhotosHiddenLabel(String note) {
    return 'Les photos sont masquées ($note). Fais glisser vers la gauche pour les afficher.';
  }

  @override
  String get kpiPhotosRelease => 'Relâche';

  @override
  String get kpiPhotosKeepSliding => 'Continue';

  @override
  String get kpiPhotosSlideLeft => 'Fais glisser vers la gauche';

  @override
  String get kpiStrengthTitle => 'Force';

  @override
  String get kpiStrengthTable => 'Tableau';

  @override
  String get kpiStrengthChart => 'Graphique';

  @override
  String get kpiStrengthTableNote =>
      'Toutes les séries, de l’entraînement le plus récent au plus ancien';

  @override
  String get kpiStrengthChartNote =>
      'Charge maximale de chaque entraînement et répétitions à cette charge';

  @override
  String get kpiStrengthEmpty =>
      'Tes résultats apparaîtront ici après le premier entraînement.';

  @override
  String get kpiStrengthView => 'Vue';

  @override
  String get kpiStrengthBothPlans => 'Les deux';

  @override
  String get kpiStrengthChartHint =>
      'Touche un exercice pour mettre sa ligne en évidence et voir les répétitions. Fais glisser sur le graphique pour lire un entraînement.';

  @override
  String get kpiStrengthChartLabel => 'Charge maximale par entraînement';

  @override
  String kpiStrengthChartReading(String date, String plans, String results) {
    return '$date, $plans : $results';
  }

  @override
  String get kpiStrengthHigherWeight =>
      'charge supérieure au dernier entraînement';

  @override
  String get kpiStrengthExercise => 'Exercice';

  @override
  String get kpiStrengthMissingResult => 'pas de résultat';

  @override
  String kpiStrengthImprovedResult(String results) {
    return 'plus que la dernière fois : $results';
  }

  @override
  String get commonHourUnit => 'h';

  @override
  String get commonMinuteUnit => 'min';

  @override
  String homeAreaState(String name, String status) {
    return '$name : $status';
  }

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

  @override
  String trainingCountdownTitle(String exercise) {
    return 'Repos · $exercise';
  }

  @override
  String get trainingCountdownOver => 'Le repos est terminé';

  @override
  String get trainingCountdownNow => 'À vous';

  @override
  String get trainingCountdownNext => 'Ensuite';

  @override
  String trainingCountdownSet(int number) {
    return 'Série $number';
  }

  @override
  String trainingCountdownSetNow(int number) {
    return 'C’est l’heure de la série $number';
  }

  @override
  String trainingCountdownTrackLabel(int number, int count) {
    return 'Repos avant la série $number sur $count';
  }

  @override
  String trainingCountdownTrackOverLabel(int number, int count) {
    return 'C’est l’heure de la série $number sur $count';
  }

  @override
  String get demoFrameAbout =>
      'Une application pour téléphone qui vous aide à obtenir des résultats à la salle de sport. Jour après jour, elle guide l’entraînement, le sommeil, la nutrition et les mensurations.';

  @override
  String get demoFrameNote =>
      'Ceci est une démo avec des données d’exemple. Tout ce que vous modifiez reste uniquement dans ce navigateur.';

  @override
  String get demoFramePhoneTitle => 'Téléphone';

  @override
  String get demoFrameLanguageTitle => 'Langue';

  @override
  String get demoFrameCodeLink => 'Code sur GitHub';
}
