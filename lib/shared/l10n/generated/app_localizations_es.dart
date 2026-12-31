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
      'Como mínimo, tantos como entrenamientos asignados a días';

  @override
  String get settingTrainingCountLabel => 'Número de entrenamientos por semana';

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
  String get commonPhotosLoadFailed =>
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
  String get commonWeight => 'Peso';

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
  String get commonProgressPhotos => 'Fotos de progreso';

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
  String get settingAccountTitle => 'Cuenta';

  @override
  String get settingAccountNote =>
      'Una copia de tus datos en el servidor y los mismos datos en cada uno de tus dispositivos.';

  @override
  String get settingAccountSignInRow => 'Iniciar sesión';

  @override
  String get settingAccountSignedOut => 'Sin iniciar sesión';

  @override
  String get settingAccountSignedIn => 'Sesión iniciada';

  @override
  String get settingAccountSignOutNote =>
      'Al cerrar sesión, tus datos se quedan en este teléfono.';

  @override
  String get settingAccountSignOut => 'Cerrar sesión';

  @override
  String get settingAccountSignOutFailed => 'No se pudo cerrar sesión.';

  @override
  String get settingAccountEmailNote =>
      'A esta dirección llegará un código para iniciar sesión, sin contraseña. El primer inicio de sesión crea la cuenta. La cuenta guarda una copia de tus datos y los lleva de un dispositivo a otro.';

  @override
  String get settingAccountEmail => 'Correo';

  @override
  String get settingAccountEmailField => 'Correo electrónico';

  @override
  String get settingAccountEmailPlaceholder => 'tu@example.com';

  @override
  String get settingAccountSending => 'Enviando…';

  @override
  String get settingAccountSendCode => 'Enviar código';

  @override
  String get settingAccountEnterEmail => 'Escribe tu correo electrónico.';

  @override
  String settingAccountCodeSent(String email) {
    return 'Hemos enviado el código a $email.';
  }

  @override
  String get settingAccountCode => 'Código del correo';

  @override
  String get settingAccountEnterCode => 'Escribe el código del correo.';

  @override
  String get settingAccountSigningIn => 'Iniciando sesión…';

  @override
  String get settingAccountSignIn => 'Iniciar sesión';

  @override
  String get settingAccountChangeEmail => 'Cambiar dirección';

  @override
  String get settingSignInCodeInvalid =>
      'El código es incorrecto o ha caducado.';

  @override
  String get settingSignInEmailInvalid => 'Este correo no parece correcto.';

  @override
  String get settingSignInTooManyAttempts =>
      'Demasiados intentos. Vuelve a intentarlo en unos minutos.';

  @override
  String get settingSignInOffline => 'No hay conexión a internet.';

  @override
  String get settingSignInFailed => 'No ha funcionado. Vuelve a intentarlo.';

  @override
  String get settingSyncTitle => 'Sincronización';

  @override
  String get settingSyncNote =>
      'Tus datos se guardan en el teléfono. Pasan a la cuenta cuando hay internet y de ahí a tus otros dispositivos. Por ahora, las fotos se quedan solo en el teléfono.';

  @override
  String get settingSyncState => 'Estado';

  @override
  String get settingSyncNow => 'Sincronizar ahora';

  @override
  String get settingSyncRunning => 'Sincronizando…';

  @override
  String get settingSyncNever => 'Aún sin sincronizar';

  @override
  String settingSyncDone(String moment) {
    return 'Sincronizado $moment';
  }

  @override
  String settingSyncLast(String moment) {
    return 'Última vez $moment';
  }

  @override
  String get settingSyncOffline => 'Sin conexión, los cambios esperan';

  @override
  String get settingSyncSessionExpired =>
      'La sesión ha caducado. Inicia sesión de nuevo';

  @override
  String get settingSyncFailed => 'No se pudo sincronizar';

  @override
  String settingSyncProblemWithLast(String problem, String last) {
    return '$problem. $last';
  }

  @override
  String settingSyncTodayAt(String time) {
    return 'hoy a las $time';
  }

  @override
  String settingSyncYesterdayAt(String time) {
    return 'ayer a las $time';
  }

  @override
  String settingSyncDateAt(String date, String time) {
    return 'el $date a las $time';
  }

  @override
  String get settingDeveloperTitle => 'Modo desarrollador';

  @override
  String get settingDeveloperRow => 'Desarrollador';

  @override
  String get settingDeveloperRowValue => 'Herramientas para revisar la app';

  @override
  String get settingDeveloperDialogTitle => '¿Activar el modo desarrollador?';

  @override
  String get settingDeveloperDialogBody =>
      'En Perfil aparecerá «Desarrollador»: herramientas para revisar la app. El modo se desactivará al volver a abrir la app.';

  @override
  String get settingDeveloperDialogConfirm => 'Activar';

  @override
  String get developerTitle => 'Desarrollador';

  @override
  String get developerActionFailed =>
      'No ha funcionado. Los detalles están en los registros.';

  @override
  String get developerIslandTitle => 'Dynamic Island';

  @override
  String get developerIslandNote =>
      'La cuenta atrás del descanso en la pantalla de bloqueo y en la Dynamic Island, sin entrenamiento, con un sonido al final. Funciona en un iPhone con iOS 16.2 o posterior.';

  @override
  String get developerShowRest => 'Mostrar un descanso';

  @override
  String developerShowRestValue(String time) {
    return 'Cuenta atrás desde $time';
  }

  @override
  String developerRestStarted(String time) {
    return 'Ha empezado un descanso de $time. Sal de la app para verlo.';
  }

  @override
  String get developerEndRest => 'Terminar el descanso';

  @override
  String get developerEndRestValue => 'Quita la cuenta atrás y la notificación';

  @override
  String get developerRestEnded => 'Cuenta atrás terminada.';

  @override
  String get developerSampleExercise => 'Prensa de piernas';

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
  String get kpiMeasurementsTitle => 'Próximas mediciones';

  @override
  String get kpiMeasurementsChoice => '¿Qué vas a medir?';

  @override
  String get kpiMeasurementsWaist => 'Contorno de cintura';

  @override
  String get kpiMeasurementsCircumferences => 'Brazo, pecho, muslo';

  @override
  String get kpiMeasurementsSummary => 'Resumen';

  @override
  String get kpiMeasurementsWeightToday => 'Peso de hoy';

  @override
  String get kpiMeasurementsWaistToday => 'Contorno de cintura de hoy';

  @override
  String get kpiMeasurementsCircumferencesToday =>
      'Brazo, pecho y muslo de hoy';

  @override
  String kpiMeasurementsPrevious(String amount, String date) {
    return 'Última vez: $amount ($date)';
  }

  @override
  String get kpiMeasurementsOptional =>
      'Introduce las medidas de hoy. Se omitirán los campos vacíos.';

  @override
  String get kpiMeasurementsPreviousHint =>
      'Los números grises son las últimas mediciones.';

  @override
  String get kpiMeasurementsLoadFailed =>
      'No se pudieron cargar las mediciones.';

  @override
  String get kpiMeasurementsSaveFailed =>
      'No se pudo guardar la medición. Inténtalo de nuevo.';

  @override
  String get kpiMeasurementsOverdue => 'atrasado';

  @override
  String get kpiMeasurementsToday => 'hoy';

  @override
  String kpiMeasurementsDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'en $days días',
      one: 'en $days día',
    );
    return '$_temp0';
  }

  @override
  String get kpiMeasurementsNoneScheduled => 'No hay nada programado.';

  @override
  String get kpiMeasurementsAdd => 'Añadir medición';

  @override
  String kpiMeasurementFieldLabel(String name, String unit) {
    return '$name, $unit';
  }

  @override
  String get kpiBodyTitle => 'Cuerpo';

  @override
  String get kpiBodyNow => 'ahora';

  @override
  String get kpiBodyFirstMeasurement => 'primera medición';

  @override
  String kpiBodyStartDate(String date) {
    return 'inicio $date';
  }

  @override
  String get kpiBodyAtStart => 'al inicio';

  @override
  String get kpiBodyWeight => 'Peso corporal';

  @override
  String get kpiBodyNoMeasurement => 'sin medición';

  @override
  String kpiBodyBaseline(String label, String amount) {
    return '$label: $amount';
  }

  @override
  String get kpiBodyWaist => 'Cintura';

  @override
  String get kpiBodyArm => 'Brazo';

  @override
  String get kpiBodyChest => 'Pecho';

  @override
  String get kpiBodyThigh => 'Muslo';

  @override
  String get kpiOverviewTitle => 'Vista completa de KPI';

  @override
  String get kpiOverviewSubtitle => 'Todos los indicadores en una página';

  @override
  String get kpiOverviewSetStart =>
      'Configura el inicio del plan en los ajustes de KPI del Perfil';

  @override
  String kpiOverviewStartsOn(String date) {
    return 'El plan empieza el $date';
  }

  @override
  String kpiOverviewPlanComplete(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semanas del plan completadas',
      one: '$weeks semana del plan completada',
    );
    return '$_temp0';
  }

  @override
  String kpiOverviewPlanWeek(int week, int total) {
    return 'Semana $week de $total';
  }

  @override
  String get kpiOverviewMeasurement => 'Medición';

  @override
  String get kpiOverviewLoadFailed => 'No se pudieron cargar los datos de KPI.';

  @override
  String get kpiTrainingProgressTitle => 'Progreso en el entrenamiento';

  @override
  String kpiTrainingProgressLegend(int percent) {
    return 'Verde: mejora desde la última vez en al menos el $percent % de los ejercicios';
  }

  @override
  String get kpiTrainingProgressLoadFailed =>
      'No se pudieron cargar los entrenamientos.';

  @override
  String get kpiTrainingSkipped => 'entrenamiento no realizado';

  @override
  String get kpiTrainingFirst => 'primer entrenamiento: buen comienzo';

  @override
  String kpiTrainingImproved(int better, int total) {
    return 'progreso: mejora en $better de $total ejercicios';
  }

  @override
  String kpiTrainingNotImproved(int better, int total) {
    return 'sin progreso: mejora en $better de $total ejercicios';
  }

  @override
  String kpiTrainingProgressEntry(String date, String status) {
    return '$date: $status';
  }

  @override
  String kpiTrainingProgressEntryPlan(String date, String plan, String status) {
    return '$date, $plan: $status';
  }

  @override
  String get kpiTrainingExtra => 'Entrenamiento extra';

  @override
  String kpiTrainingExtraPlan(String plan) {
    return '$plan, extra';
  }

  @override
  String get kpiTrainingProgressEmpty =>
      'Tras tu primer entrenamiento aparecerá aquí su indicador.';

  @override
  String kpiChartSemanticLabel(String name) {
    return '$name: gráfico';
  }

  @override
  String get kpiChartAwaitingMeasurement =>
      'El gráfico aparecerá después de tu primera medición.';

  @override
  String get kpiNoMeasurements => 'Sin mediciones';

  @override
  String kpiWeightLatest(String amount, String date) {
    return 'Última medición: $amount, $date';
  }

  @override
  String get kpiReferenceMeasurement => 'medición de referencia';

  @override
  String kpiWeightChangeSince(String amount, String date) {
    return '$amount desde el $date';
  }

  @override
  String kpiWeightPoint(String date, String amount) {
    return '$date: $amount';
  }

  @override
  String get kpiCircumferencesTitle => 'Contornos';

  @override
  String kpiCircumferencesLatest(String date) {
    return 'Cambio respecto a la referencia · última medición el $date';
  }

  @override
  String get kpiCircumferencesReference => 'referencia';

  @override
  String get kpiCircumferencesChart => 'Cambios de contorno';

  @override
  String kpiCircumferencesReading(String part, String amount, String change) {
    return '$part $amount, $change';
  }

  @override
  String get kpiCircumferencesWaistLimits => 'límites de cintura';

  @override
  String get kpiCircumferencesOtherLimits => 'límites de brazo, pecho y muslo';

  @override
  String get kpiPhotosAddFailed => 'No se pudieron añadir las fotos.';

  @override
  String get kpiPhotosDeleteFailed => 'No se pudo eliminar la foto.';

  @override
  String get kpiPhotosDeleteTitle => '¿Eliminar la foto?';

  @override
  String get kpiPhotosDeleteMessage => 'No se podrá recuperar la foto.';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get kpiPhotosTab => 'Fotos';

  @override
  String get kpiPhotosDaily => 'A diario';

  @override
  String kpiPhotosEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cada $days días',
      one: 'Cada $days día',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Cada $weeks semanas',
      one: 'Cada semana',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosCount(int photos, int sessions) {
    String _temp0 = intl.Intl.pluralLogic(
      photos,
      locale: localeName,
      other: '$photos fotos',
      one: '$photos foto',
    );
    String _temp1 = intl.Intl.pluralLogic(
      sessions,
      locale: localeName,
      other: '$sessions sesiones',
      one: '$sessions sesión',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String kpiPhotosFromDate(String date) {
    return 'Foto del $date';
  }

  @override
  String kpiPhotosLast(String date) {
    return 'últimas el $date';
  }

  @override
  String get kpiPhotosEmpty =>
      'La galería aparecerá aquí después de las primeras fotos.';

  @override
  String get kpiPhotosStart => 'Inicio';

  @override
  String get kpiPhotosNow => 'Ahora';

  @override
  String get kpiPhotosAllSessions => 'Todas las sesiones';

  @override
  String get kpiPhotosHide => 'Ocultar';

  @override
  String kpiPhotosComparisonLabel(String side, int number, String date) {
    return '$side: foto $number del $date';
  }

  @override
  String get kpiPhotosBeforePlan => 'antes del plan';

  @override
  String kpiPhotosPlanWeek(int week) {
    return 'semana $week';
  }

  @override
  String get kpiPhotosOlder => 'Fotos anteriores';

  @override
  String get kpiPhotosNewer => 'Fotos más recientes';

  @override
  String kpiPhotosDateLabel(int number, String date) {
    return 'Foto $number del $date';
  }

  @override
  String kpiPhotosHiddenLabel(String note) {
    return 'Las fotos están ocultas ($note). Desliza hacia la izquierda para verlas.';
  }

  @override
  String get kpiPhotosRelease => 'Suelta';

  @override
  String get kpiPhotosKeepSliding => 'Sigue deslizando';

  @override
  String get kpiPhotosSlideLeft => 'Desliza a la izquierda para ver';

  @override
  String get kpiStrengthTitle => 'Fuerza';

  @override
  String get kpiStrengthTable => 'Tabla';

  @override
  String get kpiStrengthChart => 'Gráfico';

  @override
  String get kpiStrengthTableNote =>
      'Todas las series, desde el entrenamiento más reciente';

  @override
  String get kpiStrengthChartNote =>
      'Peso máximo por entrenamiento y repeticiones con ese peso';

  @override
  String get kpiStrengthEmpty =>
      'Tus resultados aparecerán aquí tras el primer entrenamiento.';

  @override
  String get kpiStrengthView => 'Vista';

  @override
  String get kpiStrengthBothPlans => 'Ambos';

  @override
  String get kpiStrengthChartHint =>
      'Toca un ejercicio para destacar su línea y ver las repeticiones. Desliza el dedo por el gráfico para ver un entrenamiento.';

  @override
  String get kpiStrengthChartLabel => 'Peso máximo por entrenamiento';

  @override
  String kpiStrengthChartReading(String date, String plans, String results) {
    return '$date, $plans: $results';
  }

  @override
  String get kpiStrengthHigherWeight =>
      'más peso que en el último entrenamiento';

  @override
  String get kpiStrengthExercise => 'Ejercicio';

  @override
  String get kpiStrengthMissingResult => 'sin resultado';

  @override
  String kpiStrengthImprovedResult(String results) {
    return 'más que la última vez: $results';
  }

  @override
  String get commonHourUnit => 'h';

  @override
  String get commonMinuteUnit => 'min';

  @override
  String homeAreaState(String name, String status) {
    return '$name: $status';
  }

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

  @override
  String trainingCountdownTitle(String exercise) {
    return 'Descanso · $exercise';
  }

  @override
  String get trainingCountdownOver => 'Se acabó el descanso';

  @override
  String get trainingCountdownNow => 'Ahora';

  @override
  String get trainingCountdownNext => 'Siguiente';

  @override
  String trainingCountdownSet(int number) {
    return 'Serie $number';
  }

  @override
  String trainingCountdownSetNow(int number) {
    return 'Es hora de la serie $number';
  }

  @override
  String trainingCountdownTrackLabel(int number, int count) {
    return 'Descanso antes de la serie $number de $count';
  }

  @override
  String trainingCountdownTrackOverLabel(int number, int count) {
    return 'Es hora de la serie $number de $count';
  }

  @override
  String get demoFrameAbout =>
      'Una app para el teléfono que te ayuda a conseguir resultados en el gimnasio. Día a día guía tu entreno, tu sueño, tu nutrición y tus medidas corporales.';

  @override
  String get demoFrameNote =>
      'Esta es una demo con datos de ejemplo. Todo lo que cambies se queda solo en este navegador.';

  @override
  String get demoFramePhoneTitle => 'Teléfono';

  @override
  String get demoFrameLanguageTitle => 'Idioma';

  @override
  String get demoFrameCodeLink => 'Código en GitHub';
}
