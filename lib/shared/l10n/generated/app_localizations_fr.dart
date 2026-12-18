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
  String get commonRemove => 'Supprimer';

  @override
  String get commonChoose => 'Choisir';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonSettingsLoadFailed =>
      'Impossible de charger les paramètres.';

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
