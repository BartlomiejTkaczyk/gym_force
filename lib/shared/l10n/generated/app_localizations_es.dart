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
  String get settingProfileTitle => 'Perfil';

  @override
  String get settingProfileSubtitle =>
      'Tus objetivos y planes de entrenamiento';

  @override
  String get settingProfileStartDate => 'Trabajo en mis objetivos desde';

  @override
  String settingProfileStartNote(String status) {
    return 'Los días anteriores no cuentan. Sus indicadores muestran «$status».';
  }

  @override
  String get settingProfileGoalsTitle => 'Objetivos y ajustes';

  @override
  String get settingProfileGoalsNote =>
      'Los cambios aparecen de inmediato en Inicio y en el entrenamiento.';

  @override
  String get settingTrainingPlansTitle => 'Planes de entrenamiento';

  @override
  String get settingTrainingPlansNote =>
      'Ejercicios, series, repeticiones, instrucciones y vídeos.';

  @override
  String commonTrainingPlanName(String letter) {
    return 'Entrenamiento $letter';
  }

  @override
  String get settingImportPlans => 'Importar desde archivo';

  @override
  String get settingImportPlansNote => 'Archivo ZIP con los planes A y B';

  @override
  String get settingImportOpenFailed => 'No se pudo abrir el archivo.';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Reemplazar los planes?',
      one: '¿Reemplazar el plan?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first y $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return 'Del archivo: $names, con $exercises y $photos. Se eliminarán los ejercicios actuales de estos planes, junto con sus fotos y las series registradas.';
  }

  @override
  String settingImportPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get settingImportReplace => 'Reemplazar';

  @override
  String settingImportSucceeded(String names) {
    return 'Se importó: $names.';
  }

  @override
  String get settingImportFailed => 'No se pudieron importar los planes.';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, ejercicio $exercise';
  }

  @override
  String get settingImportFileLocation => 'Archivo plans.json';

  @override
  String get settingImportNotArchive => 'Este archivo no es un archivo ZIP.';

  @override
  String get settingImportNoPlans =>
      'El archivo no contiene el fichero plans.json.';

  @override
  String get settingImportUnknownFormat =>
      'El archivo plans.json no contiene planes de entrenamiento en un formato compatible con esta versión de la aplicación.';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location: falta «$field» o su valor no es válido.';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location: no se encuentra la foto «$file» en el archivo.';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location: «$file» no es una imagen JPEG, PNG o WebP, o supera los 5 MB.';
  }

  @override
  String get settingSleepGoal => 'Objetivo de sueño';

  @override
  String get settingSleepLatency => 'Tiempo para conciliar el sueño';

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
    return '$goal de sueño · $latency para dormirte';
  }

  @override
  String get settingFoodDailyGoals => 'Objetivos diarios';

  @override
  String get settingFoodGlassesPerDay => 'Vasos al día';

  @override
  String get settingFoodGlassSize => 'Tamaño del vaso';

  @override
  String get settingFoodDailyWater => 'Meta diaria de agua';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    String _temp0 = intl.Intl.pluralLogic(
      glasses,
      locale: localeName,
      other: '$glasses vasos de agua',
      one: '$glasses vaso de agua',
    );
    return '$calories kcal · $protein g de proteína · $_temp0';
  }

  @override
  String get settingSupplementLookNote =>
      'Toca la ilustración para elegir una forma y un color.';

  @override
  String get settingSupplementAdd => 'Añadir suplemento';

  @override
  String get settingSupplementNew => 'Nuevo suplemento';

  @override
  String get settingSupplementName => 'Nombre del suplemento';

  @override
  String get settingName => 'Nombre';

  @override
  String get settingSupplementDose => 'Dosis';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'Dosis: $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'Eliminar: $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'Aspecto: $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'Aspecto: $name, $shape, $color';
  }

  @override
  String get settingSupplementShape => 'Forma';

  @override
  String get settingSupplementColor => 'Color';

  @override
  String get commonDone => 'Listo';

  @override
  String get settingSupplementReminder => 'Recordatorio';

  @override
  String get settingSupplementReminderAdd => 'Añadir recordatorio';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'Añadir recordatorio: $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'Recordatorio: $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'Eliminar recordatorio: $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'Esta semana, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'La próxima semana empezará con los mismos ajustes.';

  @override
  String get settingTrainingCount => 'Número de entrenamientos';

  @override
  String get settingTrainingCountHint =>
      'Como mínimo, tantos como días seleccionados';

  @override
  String get settingTrainingCountLabel => 'Número de entrenamientos por semana';

  @override
  String get settingTrainingDays => 'Días de entrenamiento';

  @override
  String get settingTrainingTimes => 'Horas de inicio';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'Hora de inicio, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrenamientos',
      one: '$count entrenamiento',
    );
    return '$_temp0';
  }

  @override
  String get settingTrainingNoDays => 'sin días de entrenamiento';

  @override
  String get settingPlanFocus => 'Grupos musculares';

  @override
  String get settingPlanFocusHint => 'p. ej., piernas, espalda';

  @override
  String get commonExercises => 'Ejercicios';

  @override
  String get settingPlanExerciseOrder =>
      'Los ejercicios aparecen en este orden en la pantalla de entrenamiento.';

  @override
  String get settingPlanExerciseAdd => 'Añadir ejercicio';

  @override
  String commonExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '$count ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get commonNoExercises => 'sin ejercicios';

  @override
  String get settingPlanExerciseRemove => '¿Eliminar el ejercicio?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'El ejercicio se eliminará de $plan.';
  }

  @override
  String get settingPlanGalleryLoadFailed =>
      'No se pudieron cargar las fotos de la galería.';

  @override
  String get settingPlanNewExercise => 'Nuevo ejercicio';

  @override
  String get settingPlanExerciseUnnamed => 'Sin nombre';

  @override
  String get settingPlanExerciseHasInstructions => 'con instrucciones';

  @override
  String get settingPlanExerciseHasVideo => 'con vídeo';

  @override
  String get settingPlanExerciseName => 'Nombre del ejercicio';

  @override
  String get settingPlanSets => 'Series';

  @override
  String settingPlanSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '$count serie',
    );
    return '$_temp0 × $reps';
  }

  @override
  String get commonReps => 'Repeticiones';

  @override
  String get settingPlanRepsPerSet => 'Repeticiones por serie';

  @override
  String get settingPlanRepsHint => 'p. ej., 8–10';

  @override
  String get settingPlanRest => 'Descanso entre series';

  @override
  String get settingPlanInstructionsLabel => 'Cómo hacerlo: un paso por línea';

  @override
  String get commonExerciseInstructions => 'Cómo hacerlo';

  @override
  String get settingPlanInstructionsHint =>
      'P. ej., siéntate con la espalda apoyada.\nEmpuja con toda la planta del pie.';

  @override
  String get settingPlanVideo => 'Vídeo (enlace)';

  @override
  String get settingPlanVideoLink => 'Enlace al vídeo';

  @override
  String get settingPlanMoveUp => 'Subir';

  @override
  String get settingPlanMoveDown => 'Bajar';

  @override
  String settingPlanPhotoCount(int count, int max) {
    return 'Fotos ($count de $max)';
  }

  @override
  String commonPhotoNumber(int number) {
    return 'Foto $number';
  }

  @override
  String settingPlanPhotoWithCaption(int number, String caption) {
    return 'Foto $number: $caption';
  }

  @override
  String settingPlanPhotoReplaceLabel(String photo) {
    return 'Cambiar: $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'Eliminar: $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'Descripción de la foto $number';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'Añadir fotos: $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'Descripción';

  @override
  String get settingKpiPlan => 'Plan';

  @override
  String get settingKpiPlanNote =>
      'Desde esta fecha, KPI cuenta 12 semanas de plan, con resúmenes tras las semanas 4, 8 y 12.';

  @override
  String get settingKpiPlanStart => 'Inicio del plan';

  @override
  String get settingKpiPlanStartHint => 'día de las primeras mediciones';

  @override
  String get settingKpiWeight => 'Peso';

  @override
  String settingKpiWeightNote(int weeks, String steady, String loss) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semanas',
      one: '$weeks semana',
    );
    return 'Objetivo: mantener el peso o perder un poco. Se compara la media semanal con la de hace $_temp0. Un cambio dentro de ±$steady kg es estable. Una pérdida de hasta $loss kg es leve. Una mayor es «demasiado rápida» y un aumento superior a $steady kg se considera una subida.';
  }

  @override
  String get settingKpiSteadyWeight => 'Peso estable';

  @override
  String get settingKpiSteadyWeightHint => 'la media varía como máximo en ±';

  @override
  String get settingKpiSlightLoss => 'Pérdida leve';

  @override
  String get settingKpiSlightLossHint => 'la media baja como máximo';

  @override
  String get settingKpiPeriod => 'Período';

  @override
  String get settingKpiWeightPeriod => 'Período de comparación del peso';

  @override
  String get settingKpiWeighDays => 'Días de pesaje';

  @override
  String get settingKpiWeighDaysNote =>
      'Pésate 3–4 veces a la semana, los mismos días. La tarjeta te avisa esos días.';

  @override
  String get settingKpiWaist => 'Contorno de cintura';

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
      other: '$weeks semanas',
      one: '$weeks semana',
    );
    return 'Objetivo: reducir $minimum–$maximum cm en $_temp0. Menos es «demasiado lento» y más es «demasiado rápido». Una diferencia inferior a $threshold cm no cuenta como cambio.';
  }

  @override
  String get settingKpiWaistPeriod => 'Período de comparación de la cintura';

  @override
  String get settingKpiLossMinimum => 'Reducción mínima';

  @override
  String get settingKpiLossMaximum => 'Reducción máxima';

  @override
  String get settingKpiMeasureEvery => 'Medir cada';

  @override
  String get settingKpiMeasurementReminder => 'la tarjeta te lo recordará';

  @override
  String get settingKpiWaistEvery => 'Intervalo de medición de la cintura';

  @override
  String get settingKpiCircumferences => 'Brazo, pecho y muslo';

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
      other: '$weeks semanas',
      one: '$weeks semana',
    );
    return 'Objetivo: no reducir las medidas, idealmente ganar $minimum–$maximum cm en $_temp0. Se compara la última medición con la de hace ese período o con la primera si el historial es más corto. Una diferencia inferior a $threshold cm no cuenta como cambio.';
  }

  @override
  String get settingKpiGainMinimum => 'Aumento mínimo deseado';

  @override
  String get settingKpiGainMaximum => 'Aumento máximo deseado';

  @override
  String get settingKpiCircumferencesPeriod =>
      'Período de comparación de contornos';

  @override
  String get settingKpiCircumferencesEvery =>
      'Intervalo de medición de contornos';

  @override
  String get settingKpiProgressPhotos => 'Fotos de progreso';

  @override
  String get settingKpiProgressPhotosNote =>
      'Desactivado por defecto. Las fotos de la vista completa de KPI permanecen tapadas hasta que las muestres.';

  @override
  String get settingKpiShowPhotos => 'Mostrar fotos anteriores';

  @override
  String get settingKpiPhotosEvery => 'Hacer fotos cada';

  @override
  String settingKpiWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '$count semana',
    );
    return '$_temp0';
  }

  @override
  String settingKpiDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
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
    return 'Peso de −$loss a +$steady kg / $weightPeriod · cintura: reducir $waistMin–$waistMax cm / $waistPeriod · mantener los demás contornos';
  }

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
  String get trainingStartTitle => 'Entrenamiento de fuerza';

  @override
  String get trainingWorkoutLoadFailed => 'No se pudo cargar el entrenamiento.';

  @override
  String get trainingStartResume => 'Reanudar entrenamiento';

  @override
  String get trainingStartBegin => 'Empezar entrenamiento';

  @override
  String get trainingStartNothingPlanned =>
      'No tienes ningún entrenamiento previsto para hoy.';

  @override
  String trainingStartStartedAt(String time) {
    return 'Empezó a las $time';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return 'Terminó a las $time';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return 'Terminó a las $time · $duration';
  }

  @override
  String get trainingStartFinished => 'Completado';

  @override
  String trainingStartPlannedAt(String time) {
    return 'Previsto para hoy a las $time';
  }

  @override
  String get trainingStartPlanned => 'Previsto para hoy';

  @override
  String get trainingWeekTitle => 'Plan de esta semana';

  @override
  String get trainingWeekLoadFailed => 'No se pudo cargar el plan semanal.';

  @override
  String get trainingWeekRackLabel => 'Entrenamientos de esta semana';

  @override
  String get trainingWeekMoveToDay => 'Mueve la pesa sobre el día que quieras.';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'Mueve la pesa sobre un día o devuélvela a la esterilla.';

  @override
  String get trainingWeekDropOnMat =>
      'Suelta la pesa para devolver el entrenamiento a la esterilla.';

  @override
  String get trainingWeekDayActive => 'Hay un entrenamiento en curso ese día.';

  @override
  String get trainingWeekDayOccupied => 'Ya hay un entrenamiento ese día.';

  @override
  String get trainingWeekSwapDays =>
      'Suelta la pesa para intercambiar los entrenamientos.';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    return 'Suelta la pesa para programar el entrenamiento el $day.';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day: elige el estado del entrenamiento.';
  }

  @override
  String get trainingWeekScheduleHint =>
      'Mueve una pesa de la esterilla al día que quieras entrenar. Toca una pesa asignada para cambiar su estado.';

  @override
  String get trainingWeekRescheduleHint =>
      'Arrastra una pesa para cambiar el día del entrenamiento. Tócala para cambiar su estado.';

  @override
  String get trainingWeekAllScheduled => 'Todos los entrenamientos programados';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, hoy, $status';
  }

  @override
  String get trainingWeekBellSpare => 'entrenamiento por programar';

  @override
  String get trainingWeekBellPlanned => 'entrenamiento programado';

  @override
  String get trainingWeekBellTodo => 'entrenamiento pendiente';

  @override
  String get trainingWeekBellActive => 'entrenamiento en curso';

  @override
  String get trainingWeekBellDone => 'entrenamiento completado';

  @override
  String get trainingWeekBellMissed => 'entrenamiento no realizado';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'Estado del entrenamiento, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'Previsto';

  @override
  String get trainingWeekStatusDone => 'Hecho';

  @override
  String get trainingWeekStatusMissed => 'Perdido';

  @override
  String get trainingChoiceTitle => '¿Qué entrenamiento harás hoy?';

  @override
  String get trainingChoiceLastWorkout => 'Último entrenamiento';

  @override
  String get trainingChoiceToday => 'hoy';

  @override
  String get trainingChoiceYesterday => 'ayer';

  @override
  String trainingChoiceDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace $count día',
    );
    return '$_temp0';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'última vez el $date';
  }

  @override
  String get trainingSessionFinish => 'Finalizar entrenamiento';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return 'Ejercicio $number de $count';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '$count serie',
    );
    return '$_temp0 × $reps rep.';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'Este plan aún no tiene ejercicios. Añádelos en Perfil → $plan.';
  }

  @override
  String get trainingGalleryMachinePhoto => 'Foto de la máquina';

  @override
  String trainingGalleryPhotos(String name) {
    return 'Fotos: $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'Fotos y vídeo: $name';
  }

  @override
  String trainingGalleryPhotoLabel(String name, String caption) {
    return '$name: $caption';
  }

  @override
  String trainingGalleryShowPhoto(int number, String caption) {
    return 'Mostrar foto $number: $caption';
  }

  @override
  String get trainingGalleryShowVideo => 'Mostrar vídeo';

  @override
  String get trainingGalleryOpenFailed => 'No se pudo abrir el vídeo.';

  @override
  String get trainingGalleryOpenVideo => 'Abrir vídeo: cómo hacerlo';

  @override
  String get trainingGalleryVideoTitle => 'Vídeo: cómo hacerlo';

  @override
  String get trainingGalleryYouTube => 'Abrir en YouTube';

  @override
  String trainingSessionExerciseName(int number, String name) {
    return '$number. $name';
  }

  @override
  String trainingSessionExerciseProgress(int done, int count) {
    return '$done/$count series';
  }

  @override
  String trainingSessionSetsCompleted(int done, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '$count serie',
    );
    return '$done de $_temp0';
  }

  @override
  String get trainingSessionCompletedLabel => 'completado';

  @override
  String get trainingFinishTitle => '¿Finalizar el entrenamiento?';

  @override
  String trainingFinishMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te quedan $count series.',
      one: 'Te queda $count serie.',
    );
    return '$_temp0 Se conservarán los resultados registrados.';
  }

  @override
  String get trainingFinishContinue => 'Seguir entrenando';

  @override
  String get trainingFinishConfirm => 'Finalizar';

  @override
  String get trainingHistoryTitle => 'Entrenamientos anteriores';

  @override
  String get trainingHistoryUnits => 'kg × repeticiones';

  @override
  String get trainingHistoryDate => 'Fecha';

  @override
  String trainingSessionSet(int number) {
    return 'Serie $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$set de $count';
  }

  @override
  String trainingManualTitle(int number) {
    return 'Serie $number: entrada manual';
  }

  @override
  String get trainingManualWeight => 'Peso';

  @override
  String get trainingSessionRepsUnit => 'rep.';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'Última vez: $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'Introducir a mano';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'última vez $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set: ¿qué tal?';
  }

  @override
  String get trainingRatingEasy => 'Fácil';

  @override
  String get trainingRatingRight => 'Adecuada';

  @override
  String get trainingRatingHard => 'Demasiado pesada';

  @override
  String get trainingRestTitle => 'Descanso';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return '$rest antes de la serie $number';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String trainingRestShorten(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Acortar $seconds segundos',
      one: 'Acortar $seconds segundo',
    );
    return '$_temp0';
  }

  @override
  String trainingRestExtend(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Alargar $seconds segundos',
      one: 'Alargar $seconds segundo',
    );
    return '$_temp0';
  }

  @override
  String get trainingRestSkip => 'Omitir';

  @override
  String get trainingRestCompleted => 'descanso completado';

  @override
  String trainingWheelWeight(int number) {
    return 'Serie $number: peso';
  }

  @override
  String trainingWheelReps(int number) {
    return 'Serie $number: repeticiones';
  }

  @override
  String get trainingSessionProgress => 'Progreso del ejercicio';

  @override
  String get trainingSessionAllExercisesDone =>
      'Todos los ejercicios completados';

  @override
  String get trainingSessionExerciseDone => 'Ejercicio completado';

  @override
  String trainingSessionNextExercise(String name) {
    return 'Siguiente: $name';
  }

  @override
  String get trainingSessionNext => 'Siguiente';

  @override
  String get trainingSessionNow => 'Ahora';

  @override
  String get trainingSessionToday => 'Hoy';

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
