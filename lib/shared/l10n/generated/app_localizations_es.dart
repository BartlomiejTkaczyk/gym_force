// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get commonBack => 'Volver';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonRemove => 'Eliminar';

  @override
  String get commonChoose => 'Elegir';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonSettingsLoadFailed => 'No se pudo cargar la configuración.';

  @override
  String commonStepperLess(String label) {
    return '$label: menos';
  }

  @override
  String commonStepperMore(String label) {
    return '$label: más';
  }

  @override
  String get commonWeekdayShortMonday => 'Lu';

  @override
  String get commonWeekdayShortTuesday => 'Ma';

  @override
  String get commonWeekdayShortWednesday => 'Mi';

  @override
  String get commonWeekdayShortThursday => 'Ju';

  @override
  String get commonWeekdayShortFriday => 'Vi';

  @override
  String get commonWeekdayShortSaturday => 'Sá';

  @override
  String get commonWeekdayShortSunday => 'Do';

  @override
  String get sleepAreaName => 'Sueño';

  @override
  String get foodAreaName => 'Nutrición';

  @override
  String get trainingAreaName => 'Entreno';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'Violeta';

  @override
  String get supplementColorFuchsia => 'Fucsia';

  @override
  String get supplementColorRose => 'Rojo';

  @override
  String get supplementColorOrange => 'Naranja';

  @override
  String get supplementColorAmber => 'Amarillo';

  @override
  String get supplementColorGreen => 'Verde';

  @override
  String get supplementColorTeal => 'Turquesa';

  @override
  String get supplementColorSky => 'Azul';

  @override
  String get supplementShapeCapsule => 'Cápsula';

  @override
  String get supplementShapeSoftgel => 'Cápsula blanda';

  @override
  String get supplementShapeTablet => 'Tableta';

  @override
  String get supplementShapeCaplet => 'Tableta alargada';

  @override
  String get supplementShapeGummy => 'Gomita';

  @override
  String get supplementShapeScoop => 'Polvo';

  @override
  String get supplementShapeDrop => 'Gotas';

  @override
  String get homeGreeting => 'Hola';

  @override
  String get homeProfileButton => 'Tu perfil';

  @override
  String get homeAreasLabel => 'Áreas del día';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed objetivos',
      one: '$needed objetivo',
    );
    return '$day: $met de $_temp0';
  }

  @override
  String get homeDayEnded =>
      'Este día ya terminó y su resultado es definitivo.';

  @override
  String get homeBackToToday => 'Volver a hoy';

  @override
  String get homePebbleNothingNeeded => 'No hay que hacer nada';

  @override
  String get homePebbleNothingToDo => 'Nada que hacer';

  @override
  String get homePebbleNeedsAction => 'Requiere acción';

  @override
  String get homePebbleInProgress => 'En curso';

  @override
  String get homePebbleJustDone => 'Recién completado';

  @override
  String get homePebbleDone => 'Completado';

  @override
  String get homePebblePostponed => 'Pospuesto';

  @override
  String get homePebbleMissed => 'No completado';

  @override
  String get settingLanguageTitle => 'Idioma';

  @override
  String get settingLanguageSystem => 'Idioma del sistema';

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
      'Si la app no tiene el idioma del teléfono, se muestra en inglés.';

  @override
  String get trainingRestChannelName => 'Fin del descanso';

  @override
  String get trainingRestChannelDescription =>
      'Cuando un descanso entre series termina mientras la app está en segundo plano.';

  @override
  String get trainingRestNotificationTitle => 'Se acabó el descanso';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'Es hora de la serie $set: $exercise.';
  }
}
