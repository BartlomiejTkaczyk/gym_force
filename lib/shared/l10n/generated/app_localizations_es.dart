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
  String get commonSave => 'Guardar';

  @override
  String get commonUndo => 'Deshacer';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get commonRemove => 'Eliminar';

  @override
  String get commonChoose => 'Elegir';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonSettingsLoadFailed => 'No se pudo cargar la configuración.';

  @override
  String get commonChangeSaveFailed => 'No se pudo guardar el cambio.';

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
  String get sleepNightsLoadFailed => 'No se pudieron cargar las noches.';

  @override
  String sleepNightTitle(String days) {
    return 'Noche $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return 'despertar el $date';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return 'despertar el $date, noche actual';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'Dormirse';

  @override
  String get sleepNightEntryWokeLabel => 'Despertar';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'previsto $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'Sin hora de despertar, la noche continúa. La terminas con el botón «$button».';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return 'En total $duration, $percent % del objetivo.';
  }

  @override
  String get sleepNightEntryWakeMissing => 'Indica la hora de despertar.';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'El despertar debe ser después de dormirse.';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'Eso da más de $duration de sueño. Revisa las dos horas.';
  }

  @override
  String get sleepNightEntryWakeAhead =>
      'El despertar no puede ser más tarde que ahora.';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'Hora de dormirse guardada: $time';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'Noche $days guardada: $duration';
  }

  @override
  String get sleepNoTime => 'sin hora';

  @override
  String get sleepNoEntry => 'sin registro';

  @override
  String get sleepTypeInHint => 'Introdúcela a mano.';

  @override
  String sleepNightTileGoal(String duration) {
    return 'objetivo: $duration de sueño';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'El tiempo de sueño empieza a contar a las $time.';
  }

  @override
  String get sleepNightTileSleepingCaption =>
      'Esto es lo que llevas durmiendo.';

  @override
  String sleepNightTileGoalReached(String duration) {
    return 'Objetivo de $duration alcanzado.';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'Si te acuestas ahora, habrás dormido lo suficiente a las $time.';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'Esta noche aún no tiene registro. Toca una hora para introducirla.';

  @override
  String get sleepNightTileBedButton => 'Me voy a dormir';

  @override
  String get sleepNightTileWakeButton => 'Me levanto';

  @override
  String get sleepNightTileRatingQuestion => '¿Qué tal dormiste?';

  @override
  String get sleepRatingBad => 'Mal';

  @override
  String get sleepRatingNormal => 'Normal';

  @override
  String get sleepRatingGood => 'Bien';

  @override
  String get sleepNightTileAsleepLabel => 'dormirse';

  @override
  String get sleepNightTileWokeLabel => 'despertar';

  @override
  String get sleepNightTilePlannedLabel => 'previsto';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'Hora de dormirse: $time.';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'Hora de despertar: $time.';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'Hora de despertar prevista: $time.';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'Primero duérmete.';

  @override
  String sleepNightTileCountdown(String time) {
    return 'te dormirás en $time';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'Te dormirás en $minutes min';
  }

  @override
  String get sleepNightTileSoonerButton => 'Me dormiré antes: 10 minutos menos';

  @override
  String get sleepNightTileLaterButton =>
      'Me dormiré más tarde: 10 minutos más';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Últimas $count noches',
      one: 'Última noche',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'media $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'objetivo $duration';
  }

  @override
  String get sleepRecentNightsChartLabel =>
      'Horas de sueño de las últimas noches';

  @override
  String get sleepRecentNightsHint =>
      'Toca una columna para introducir o corregir una noche.';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night: $value.';
  }

  @override
  String foodGoalOf(String amount) {
    return 'de $amount';
  }

  @override
  String get foodNutritionTileTitle => 'Calorías y macros';

  @override
  String get foodNutritionLoadFailed =>
      'No se pudieron cargar las calorías y los macronutrientes.';

  @override
  String get foodCalories => 'Calorías';

  @override
  String get foodCaloriesEatenLabel => 'Calorías consumidas';

  @override
  String foodCaloriesEaten(String amount) {
    return 'Calorías consumidas: $amount';
  }

  @override
  String get foodMacroProtein => 'Proteínas';

  @override
  String get foodMacroFat => 'Grasas';

  @override
  String get foodMacroCarbs => 'Carbohidratos';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, gramos consumidos';
  }

  @override
  String get foodNutritionMetButton => 'Objetivos cumplidos';

  @override
  String get foodNutritionGoalSet => 'Calorías y macros ajustados al objetivo.';

  @override
  String get foodNutritionEditButton => 'Editar a mano';

  @override
  String get foodNutritionEditSubtitle => 'Consumido hoy hasta ahora';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'objetivo $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, objetivo $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return 'Introduce un número entero hasta $max';
  }

  @override
  String get foodSupplementsTileTitle => 'Suplementos';

  @override
  String get foodSupplementsEmpty =>
      'No tienes suplementos. Puedes añadirlos en el Perfil.';

  @override
  String get foodSupplementsLoadFailed =>
      'No se pudieron cargar los suplementos.';

  @override
  String foodSupplementsTakenOf(int count) {
    return 'de $count tomados';
  }

  @override
  String foodSupplementsTaken(int done, int count) {
    return '$done de $count tomados';
  }

  @override
  String get foodSupplementTaken => 'tomado';

  @override
  String foodSupplementReminder(String time) {
    return 'recordatorio a las $time';
  }

  @override
  String get foodWaterTileTitle => 'Agua';

  @override
  String get foodWaterLoadFailed => 'No se pudo cargar el agua.';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return 'Bebidos $drunk de $goal';
  }

  @override
  String get foodWaterGlassesLabel => 'Vasos bebidos';

  @override
  String foodWaterGlass(int number) {
    return 'Vaso $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal vasos',
      one: '$goal vaso',
    );
    return '$drunk de $_temp0';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return '$amount cada uno';
  }

  @override
  String get foodWaterAddLabel => 'Cuánta agua añadir';

  @override
  String get foodWaterLiters => 'Litros';

  @override
  String get foodWaterMilliliters => 'Mililitros';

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
