// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonUndo => 'Desfazer';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonRemove => 'Excluir';

  @override
  String get commonChoose => 'Escolher';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get commonSettingsLoadFailed =>
      'Não foi possível carregar as configurações.';

  @override
  String get commonChangeSaveFailed => 'Não foi possível salvar a alteração.';

  @override
  String commonStepperLess(String label) {
    return '$label: menos';
  }

  @override
  String commonStepperMore(String label) {
    return '$label: mais';
  }

  @override
  String get commonWeekdayShortMonday => 'Seg';

  @override
  String get commonWeekdayShortTuesday => 'Ter';

  @override
  String get commonWeekdayShortWednesday => 'Qua';

  @override
  String get commonWeekdayShortThursday => 'Qui';

  @override
  String get commonWeekdayShortFriday => 'Sex';

  @override
  String get commonWeekdayShortSaturday => 'Sáb';

  @override
  String get commonWeekdayShortSunday => 'Dom';

  @override
  String get sleepAreaName => 'Sono';

  @override
  String get foodAreaName => 'Nutrição';

  @override
  String get trainingAreaName => 'Treino';

  @override
  String get kpiAreaName => 'KPI';

  @override
  String get supplementColorViolet => 'Violeta';

  @override
  String get supplementColorFuchsia => 'Fúcsia';

  @override
  String get supplementColorRose => 'Vermelho';

  @override
  String get supplementColorOrange => 'Laranja';

  @override
  String get supplementColorAmber => 'Amarelo';

  @override
  String get supplementColorGreen => 'Verde';

  @override
  String get supplementColorTeal => 'Turquesa';

  @override
  String get supplementColorSky => 'Azul';

  @override
  String get supplementShapeCapsule => 'Cápsula';

  @override
  String get supplementShapeSoftgel => 'Cápsula mole';

  @override
  String get supplementShapeTablet => 'Comprimido';

  @override
  String get supplementShapeCaplet => 'Comprimido oblongo';

  @override
  String get supplementShapeGummy => 'Goma';

  @override
  String get supplementShapeScoop => 'Pó';

  @override
  String get supplementShapeDrop => 'Gotas';

  @override
  String get homeGreeting => 'Olá';

  @override
  String get homeProfileButton => 'Seu perfil';

  @override
  String get homeAreasLabel => 'Áreas do dia';

  @override
  String homeWeekDayGoals(String day, int met, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      needed,
      locale: localeName,
      other: '$needed metas',
      one: '$needed meta',
    );
    return '$day: $met de $_temp0';
  }

  @override
  String get homeDayEnded =>
      'Este dia terminou, e seu resultado já está definido.';

  @override
  String get homeBackToToday => 'Voltar para hoje';

  @override
  String get homePebbleNothingNeeded => 'Não é preciso fazer nada';

  @override
  String get homePebbleNothingToDo => 'Nada a fazer';

  @override
  String get homePebbleNeedsAction => 'Requer ação';

  @override
  String get homePebbleInProgress => 'Em andamento';

  @override
  String get homePebbleJustDone => 'Recém-concluído';

  @override
  String get homePebbleDone => 'Concluído';

  @override
  String get homePebblePostponed => 'Adiado';

  @override
  String get homePebbleMissed => 'Não concluído';

  @override
  String get sleepNightsLoadFailed => 'Não foi possível carregar as noites.';

  @override
  String sleepNightTitle(String days) {
    return 'Noite $days';
  }

  @override
  String sleepNightWakeDate(String date) {
    return 'despertar em $date';
  }

  @override
  String sleepNightEntryCurrentWakeDate(String date) {
    return 'despertar em $date, noite atual';
  }

  @override
  String get sleepNightEntryAsleepLabel => 'Adormecer';

  @override
  String get sleepNightEntryWokeLabel => 'Despertar';

  @override
  String sleepNightEntryPlannedHint(String time) {
    return 'previsto $time';
  }

  @override
  String sleepNightEntryNoWake(String button) {
    return 'Sem horário de despertar, a noite continua. Você a encerra com o botão “$button”.';
  }

  @override
  String sleepNightEntryTotal(String duration, int percent) {
    return 'No total $duration, $percent% da meta.';
  }

  @override
  String get sleepNightEntryWakeMissing => 'Informe o horário de despertar.';

  @override
  String get sleepNightEntryWakeNotAfterAsleep =>
      'O despertar precisa ser depois de adormecer.';

  @override
  String sleepNightEntryTooLong(String duration) {
    return 'Isso dá mais de $duration de sono. Confira os dois horários.';
  }

  @override
  String get sleepNightEntryWakeAhead =>
      'O despertar não pode ser depois de agora.';

  @override
  String sleepNightSavedAsleep(String time) {
    return 'Horário de adormecer salvo: $time';
  }

  @override
  String sleepNightSaved(String days, String duration) {
    return 'Noite $days salva: $duration';
  }

  @override
  String get sleepNoTime => 'sem horário';

  @override
  String get sleepNoEntry => 'sem registro';

  @override
  String get sleepTypeInHint => 'Informe manualmente.';

  @override
  String sleepNightTileGoal(String duration) {
    return 'meta: $duration de sono';
  }

  @override
  String sleepNightTileFallingCaption(String time) {
    return 'O tempo de sono começa a contar às $time.';
  }

  @override
  String get sleepNightTileSleepingCaption => 'É o quanto você já dormiu.';

  @override
  String sleepNightTileGoalReached(String duration) {
    return 'Meta de $duration atingida.';
  }

  @override
  String sleepNightTileBedNowCaption(String time) {
    return 'Indo dormir agora, você terá dormido o suficiente às $time.';
  }

  @override
  String get sleepNightTileEmptyCaption =>
      'Esta noite ainda não tem registro. Toque em um horário para informá-lo.';

  @override
  String get sleepNightTileBedButton => 'Vou dormir';

  @override
  String get sleepNightTileWakeButton => 'Acordei';

  @override
  String get sleepNightTileRatingQuestion => 'Como você dormiu?';

  @override
  String get sleepRatingBad => 'Mal';

  @override
  String get sleepRatingNormal => 'Normal';

  @override
  String get sleepRatingGood => 'Bem';

  @override
  String get sleepNightTileAsleepLabel => 'adormecer';

  @override
  String get sleepNightTileWokeLabel => 'despertar';

  @override
  String get sleepNightTilePlannedLabel => 'previsto';

  @override
  String sleepNightTileAsleepTime(String time) {
    return 'Horário de adormecer: $time.';
  }

  @override
  String sleepNightTileWokeTime(String time) {
    return 'Horário de despertar: $time.';
  }

  @override
  String sleepNightTilePlannedWokeTime(String time) {
    return 'Horário de despertar previsto: $time.';
  }

  @override
  String get sleepNightTileFallAsleepFirst => 'Primeiro adormeça.';

  @override
  String sleepNightTileCountdown(String time) {
    return 'você dorme em $time';
  }

  @override
  String sleepNightTileCountdownSpoken(int minutes) {
    return 'Você adormece em $minutes min';
  }

  @override
  String get sleepNightTileSoonerButton =>
      'Vou adormecer antes: 10 minutos a menos';

  @override
  String get sleepNightTileLaterButton =>
      'Vou adormecer depois: 10 minutos a mais';

  @override
  String sleepRecentNightsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Últimas $count noites',
      one: 'Última noite',
    );
    return '$_temp0';
  }

  @override
  String sleepRecentNightsAverage(String duration) {
    return 'média $duration';
  }

  @override
  String sleepRecentNightsGoal(String duration) {
    return 'meta $duration';
  }

  @override
  String get sleepRecentNightsChartLabel => 'Horas de sono das últimas noites';

  @override
  String get sleepRecentNightsHint =>
      'Toque em uma coluna para informar ou corrigir uma noite.';

  @override
  String sleepRecentNightsColumn(String night, String value) {
    return '$night: $value.';
  }

  @override
  String foodGoalOf(String amount) {
    return 'de $amount';
  }

  @override
  String get foodNutritionTileTitle => 'Calorias e macros';

  @override
  String get foodNutritionLoadFailed =>
      'Não foi possível carregar as calorias e os macronutrientes.';

  @override
  String get foodCalories => 'Calorias';

  @override
  String get foodCaloriesEatenLabel => 'Calorias consumidas';

  @override
  String foodCaloriesEaten(String amount) {
    return 'Calorias consumidas: $amount';
  }

  @override
  String get foodMacroProtein => 'Proteínas';

  @override
  String get foodMacroFat => 'Gorduras';

  @override
  String get foodMacroCarbs => 'Carboidratos';

  @override
  String foodMacroEatenLabel(String macro) {
    return '$macro, gramas consumidos';
  }

  @override
  String get foodNutritionMetButton => 'Metas cumpridas';

  @override
  String get foodNutritionGoalSet => 'Calorias e macros ajustados para a meta.';

  @override
  String get foodNutritionEditButton => 'Editar manualmente';

  @override
  String get foodNutritionEditSubtitle => 'Consumido hoje até agora';

  @override
  String foodNutritionEditGoal(String amount) {
    return 'meta $amount';
  }

  @override
  String foodNutritionEditFieldLabel(String name, String amount) {
    return '$name, meta $amount';
  }

  @override
  String foodNutritionEditWholeHint(String max) {
    return 'Informe um número inteiro até $max';
  }

  @override
  String get foodSupplementsTileTitle => 'Suplementos';

  @override
  String get foodSupplementsEmpty =>
      'Você não tem suplementos. Adicione-os no Perfil.';

  @override
  String get foodSupplementsLoadFailed =>
      'Não foi possível carregar os suplementos.';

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
    return 'lembrete às $time';
  }

  @override
  String get foodWaterTileTitle => 'Água';

  @override
  String get foodWaterLoadFailed => 'Não foi possível carregar a água.';

  @override
  String foodWaterDrunk(String drunk, String goal) {
    return 'Bebidos $drunk de $goal';
  }

  @override
  String get foodWaterGlassesLabel => 'Copos bebidos';

  @override
  String foodWaterGlass(int number) {
    return 'Copo $number';
  }

  @override
  String foodWaterGlassesOf(String drunk, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal copos',
      one: '$goal copo',
    );
    return '$drunk de $_temp0';
  }

  @override
  String foodWaterGlassSize(String amount) {
    return '$amount cada';
  }

  @override
  String get foodWaterAddLabel => 'Quanta água adicionar';

  @override
  String get foodWaterLiters => 'Litros';

  @override
  String get foodWaterMilliliters => 'Mililitros';

  @override
  String get settingProfileTitle => 'Perfil';

  @override
  String get settingProfileSubtitle => 'Suas metas e planos de treino';

  @override
  String get settingProfileStartDate => 'Trabalho nas minhas metas desde';

  @override
  String settingProfileStartNote(String status) {
    return 'Os dias anteriores a essa data não contam. Seus indicadores mostram “$status”.';
  }

  @override
  String get settingProfileGoalsTitle => 'Metas e configurações';

  @override
  String get settingProfileGoalsNote =>
      'As alterações aparecem imediatamente no Início e durante o treino.';

  @override
  String get settingTrainingPlansTitle => 'Planos de treino';

  @override
  String get settingTrainingPlansNote =>
      'Exercícios, séries, repetições, instruções e vídeos.';

  @override
  String commonTrainingPlanName(String letter) {
    return 'Treino $letter';
  }

  @override
  String get settingImportPlans => 'Importar de um arquivo';

  @override
  String get settingImportPlansNote => 'Arquivo ZIP com os planos A e B';

  @override
  String get settingImportOpenFailed => 'Não foi possível abrir o arquivo.';

  @override
  String settingImportReplaceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Substituir os planos?',
      one: 'Substituir o plano?',
    );
    return '$_temp0';
  }

  @override
  String settingImportPlanPair(String first, String second) {
    return '$first e $second';
  }

  @override
  String settingImportReplaceMessage(
    String names,
    String exercises,
    String photos,
  ) {
    return 'Do arquivo: $names, com $exercises e $photos. Os exercícios atuais desses planos serão removidos junto com as fotos e as séries registradas.';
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
  String get settingImportReplace => 'Substituir';

  @override
  String settingImportSucceeded(String names) {
    return 'Importação concluída: $names.';
  }

  @override
  String get settingImportFailed => 'Não foi possível importar os planos.';

  @override
  String settingImportExerciseLocation(String plan, int exercise) {
    return '$plan, exercício $exercise';
  }

  @override
  String get settingImportFileLocation => 'Arquivo plans.json';

  @override
  String get settingImportNotArchive => 'Este arquivo não é um arquivo ZIP.';

  @override
  String get settingImportNoPlans =>
      'O arquivo ZIP não contém o arquivo plans.json.';

  @override
  String get settingImportUnknownFormat =>
      'O arquivo plans.json não contém planos em um formato compatível com esta versão do app.';

  @override
  String settingImportInvalidData(String location, String field) {
    return '$location: “$field” está ausente ou é inválido.';
  }

  @override
  String settingImportMissingPhoto(String location, String file) {
    return '$location: a foto “$file” não está no arquivo ZIP.';
  }

  @override
  String settingImportInvalidPhoto(String location, String file) {
    return '$location: “$file” não é uma imagem JPEG, PNG ou WebP ou tem mais de 5 MB.';
  }

  @override
  String get settingSleepGoal => 'Meta de sono';

  @override
  String get settingSleepLatency => 'Tempo para adormecer';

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
    return '$goal de sono · $latency para adormecer';
  }

  @override
  String get settingFoodDailyGoals => 'Metas diárias';

  @override
  String get settingFoodGlassesPerDay => 'Copos por dia';

  @override
  String get settingFoodGlassSize => 'Volume do copo';

  @override
  String get settingFoodDailyWater => 'Meta diária de água';

  @override
  String settingFoodSummary(String calories, String protein, int glasses) {
    String _temp0 = intl.Intl.pluralLogic(
      glasses,
      locale: localeName,
      other: '$glasses copos de água',
      one: '$glasses copo de água',
    );
    return '$calories kcal · $protein g de proteína · $_temp0';
  }

  @override
  String get settingSupplementLookNote =>
      'Toque na ilustração para escolher a forma e a cor.';

  @override
  String get settingSupplementAdd => 'Adicionar suplemento';

  @override
  String get settingSupplementNew => 'Novo suplemento';

  @override
  String get settingSupplementName => 'Nome do suplemento';

  @override
  String get settingName => 'Nome';

  @override
  String get settingSupplementDose => 'Dose';

  @override
  String settingSupplementDoseLabel(String name) {
    return 'Dose: $name';
  }

  @override
  String settingSupplementRemoveLabel(String name) {
    return 'Excluir: $name';
  }

  @override
  String settingSupplementLookTitle(String name) {
    return 'Aparência: $name';
  }

  @override
  String settingSupplementLookLabel(String name, String shape, String color) {
    return 'Aparência: $name, $shape, $color';
  }

  @override
  String get settingSupplementShape => 'Forma';

  @override
  String get settingSupplementColor => 'Cor';

  @override
  String get commonDone => 'Concluído';

  @override
  String get settingSupplementReminder => 'Lembrete';

  @override
  String get settingSupplementReminderAdd => 'Adicionar lembrete';

  @override
  String settingSupplementReminderAddLabel(String name) {
    return 'Adicionar lembrete: $name';
  }

  @override
  String settingSupplementReminderLabel(String name, String time) {
    return 'Lembrete: $name, $time';
  }

  @override
  String settingSupplementReminderRemoveLabel(String name) {
    return 'Excluir lembrete: $name';
  }

  @override
  String settingTrainingThisWeek(String range) {
    return 'Esta semana, $range';
  }

  @override
  String get settingTrainingNextWeekNote =>
      'A próxima semana começa com as mesmas configurações.';

  @override
  String get settingTrainingCount => 'Número de treinos';

  @override
  String get settingTrainingCountHint =>
      'Pelo menos o número de treinos marcados em dias';

  @override
  String get settingTrainingCountLabel => 'Número de treinos por semana';

  @override
  String get settingTrainingTimes => 'Horários de início';

  @override
  String settingTrainingDayTime(String weekday) {
    return 'Horário de início, $weekday';
  }

  @override
  String settingTrainingWorkoutCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treinos',
      one: '$count treino',
    );
    return '$_temp0';
  }

  @override
  String get settingTrainingNoDays => 'nenhum dia de treino definido';

  @override
  String get settingPlanFocus => 'Grupos musculares';

  @override
  String get settingPlanFocusHint => 'ex.: pernas, costas';

  @override
  String get commonExercises => 'Exercícios';

  @override
  String get settingPlanExerciseOrder =>
      'Os exercícios aparecem nesta ordem na tela de treino.';

  @override
  String get settingPlanExerciseAdd => 'Adicionar exercício';

  @override
  String commonExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercícios',
      one: '$count exercício',
    );
    return '$_temp0';
  }

  @override
  String get commonNoExercises => 'sem exercícios';

  @override
  String get settingPlanExerciseRemove => 'Excluir exercício?';

  @override
  String settingPlanExerciseRemoveNamed(String name) {
    return 'Excluir “$name”?';
  }

  @override
  String settingPlanExerciseRemoveNote(String plan) {
    return 'O exercício será removido de $plan.';
  }

  @override
  String get commonPhotosLoadFailed =>
      'Não foi possível carregar as fotos da galeria.';

  @override
  String get settingPlanNewExercise => 'Novo exercício';

  @override
  String get settingPlanExerciseUnnamed => 'Sem nome';

  @override
  String get settingPlanExerciseHasInstructions => 'com instruções';

  @override
  String get settingPlanExerciseHasVideo => 'com vídeo';

  @override
  String get settingPlanExerciseName => 'Nome do exercício';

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
  String get commonReps => 'Repetições';

  @override
  String get settingPlanRepsPerSet => 'Repetições por série';

  @override
  String get settingPlanRepsHint => 'ex.: 8–10';

  @override
  String get settingPlanRest => 'Descanso entre séries';

  @override
  String get settingPlanInstructionsLabel => 'Como fazer — um passo por linha';

  @override
  String get commonExerciseInstructions => 'Como fazer';

  @override
  String get settingPlanInstructionsHint =>
      'Ex.: sente-se bem ao fundo, com as costas apoiadas.\nEmpurre com toda a planta dos pés.';

  @override
  String get settingPlanVideo => 'Vídeo (link)';

  @override
  String get settingPlanVideoLink => 'Link do vídeo';

  @override
  String get settingPlanMoveUp => 'Mover para cima';

  @override
  String get settingPlanMoveDown => 'Mover para baixo';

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
    return 'Substituir: $photo';
  }

  @override
  String settingPlanPhotoRemoveLabel(String photo) {
    return 'Excluir: $photo';
  }

  @override
  String settingPlanPhotoCaptionLabel(int number) {
    return 'Legenda da foto $number';
  }

  @override
  String settingPlanPhotosAddLabel(String exercise) {
    return 'Adicionar fotos: $exercise';
  }

  @override
  String get settingPlanPhotoCaption => 'Legenda';

  @override
  String get settingKpiPlan => 'Plano';

  @override
  String get settingKpiPlanNote =>
      'A partir desta data, o KPI acompanha as 12 semanas do plano, com resumos após as semanas 4, 8 e 12.';

  @override
  String get settingKpiPlanStart => 'Início do plano';

  @override
  String get settingKpiPlanStartHint => 'dia das primeiras medições';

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
    return 'Meta: manter o peso ou perder um pouco. A média da semana é comparada à de $_temp0 atrás. Uma variação de até ±$steady kg é estável. Uma perda de até $loss kg é leve. Acima disso, é “rápida demais”. Um aumento superior a $steady kg conta como ganho.';
  }

  @override
  String get settingKpiSteadyWeight => 'Peso estável';

  @override
  String get settingKpiSteadyWeightHint => 'a média varia no máximo ±';

  @override
  String get settingKpiSlightLoss => 'Perda leve';

  @override
  String get settingKpiSlightLossHint => 'a média cai no máximo';

  @override
  String get settingKpiPeriod => 'Período';

  @override
  String get settingKpiWeightPeriod => 'Período de comparação de peso';

  @override
  String get settingKpiWeighDays => 'Dias de pesagem';

  @override
  String get settingKpiWeighDaysNote =>
      'Procure se pesar de 3 a 4 vezes por semana, em dias fixos. O cartão lembra você nesses dias.';

  @override
  String get settingKpiWaist => 'Circunferência da cintura';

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
    return 'Meta: reduzir $minimum–$maximum cm em $_temp0. Menos é “lento demais” e mais é “rápido demais”. Uma diferença inferior a $threshold cm não conta como mudança.';
  }

  @override
  String get settingKpiWaistPeriod => 'Período de comparação da cintura';

  @override
  String get settingKpiLossMinimum => 'Redução mínima';

  @override
  String get settingKpiLossMaximum => 'Redução máxima';

  @override
  String get settingKpiMeasureEvery => 'Medir a cada';

  @override
  String get settingKpiMeasurementReminder => 'o cartão vai lembrar você';

  @override
  String get settingKpiWaistEvery => 'Intervalo de medição da cintura';

  @override
  String get settingKpiCircumferences => 'Braço, peito e coxa';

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
    return 'Meta: não reduzir as medidas e, de preferência, ganhar $minimum–$maximum cm em $_temp0. A última medição é comparada à de um intervalo atrás ou à primeira, se o histórico for mais curto. Uma diferença inferior a $threshold cm não conta como mudança.';
  }

  @override
  String get settingKpiGainMinimum => 'Ganho mínimo desejado';

  @override
  String get settingKpiGainMaximum => 'Ganho máximo desejado';

  @override
  String get settingKpiCircumferencesPeriod =>
      'Período de comparação de circunferências';

  @override
  String get settingKpiCircumferencesEvery =>
      'Intervalo de medição de circunferências';

  @override
  String get commonProgressPhotos => 'Fotos de progresso';

  @override
  String get settingKpiProgressPhotosNote =>
      'Desativado por padrão. As fotos da visualização completa do KPI ficam ocultas até você revelá-las.';

  @override
  String get settingKpiShowPhotos => 'Mostrar fotos anteriores';

  @override
  String get settingKpiPhotosEvery => 'Tirar fotos a cada';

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
      other: '$count dias',
      one: '$count dia',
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
    return 'Peso de −$loss a +$steady kg / $weightPeriod · cintura: reduzir $waistMin–$waistMax cm / $waistPeriod · manter as outras medidas';
  }

  @override
  String get settingLanguageTitle => 'Idioma';

  @override
  String get settingLanguageSystem => 'Idioma do sistema';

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
      'Se o app não tiver o idioma do celular, ele aparece em inglês.';

  @override
  String get settingAccountTitle => 'Conta';

  @override
  String get settingAccountNote =>
      'Uma cópia dos seus dados no servidor e os mesmos dados em cada um dos seus aparelhos.';

  @override
  String get settingAccountSignInRow => 'Entrar';

  @override
  String get settingAccountSignedOut => 'Não conectado';

  @override
  String get settingAccountSignedIn => 'Conectado';

  @override
  String get settingAccountSignOutNote =>
      'Depois de sair, seus dados ficam neste celular.';

  @override
  String get settingAccountSignOut => 'Sair';

  @override
  String get settingAccountSignOutFailed => 'Não foi possível sair.';

  @override
  String get settingAccountEmailNote =>
      'Um código de acesso chegará a este endereço, sem senha. O primeiro acesso cria a conta. A conta guarda uma cópia dos seus dados e os leva de um aparelho para outro.';

  @override
  String get settingAccountEmail => 'E-mail';

  @override
  String get settingAccountEmailField => 'Endereço de e-mail';

  @override
  String get settingAccountEmailPlaceholder => 'voce@example.com';

  @override
  String get settingAccountSending => 'Enviando…';

  @override
  String get settingAccountSendCode => 'Enviar código';

  @override
  String get settingAccountEnterEmail => 'Digite seu endereço de e-mail.';

  @override
  String settingAccountCodeSent(String email) {
    return 'Enviamos o código para $email.';
  }

  @override
  String get settingAccountCode => 'Código do e-mail';

  @override
  String get settingAccountEnterCode => 'Digite o código do e-mail.';

  @override
  String get settingAccountSigningIn => 'Entrando…';

  @override
  String get settingAccountSignIn => 'Entrar';

  @override
  String get settingAccountChangeEmail => 'Alterar endereço';

  @override
  String get settingSignInCodeInvalid => 'O código está errado ou expirou.';

  @override
  String get settingSignInEmailInvalid =>
      'Este endereço de e-mail não parece correto.';

  @override
  String get settingSignInTooManyAttempts =>
      'Tentativas demais. Tente de novo em alguns minutos.';

  @override
  String get settingSignInOffline => 'Sem conexão com a internet.';

  @override
  String get settingSignInFailed => 'Não deu certo. Tente de novo.';

  @override
  String get settingSyncTitle => 'Sincronização';

  @override
  String get settingSyncNote =>
      'Seus dados ficam salvos no celular. Vão para a conta quando há internet e de lá para seus outros aparelhos. Por enquanto, as fotos ficam só no celular.';

  @override
  String get settingSyncState => 'Status';

  @override
  String get settingSyncNow => 'Sincronizar agora';

  @override
  String get settingSyncRunning => 'Sincronizando…';

  @override
  String get settingSyncNever => 'Ainda não sincronizado';

  @override
  String settingSyncDone(String moment) {
    return 'Sincronizado $moment';
  }

  @override
  String settingSyncLast(String moment) {
    return 'Última vez $moment';
  }

  @override
  String get settingSyncOffline => 'Sem conexão, as alterações aguardam';

  @override
  String get settingSyncSessionExpired => 'A sessão expirou. Entre de novo';

  @override
  String get settingSyncFailed => 'Não foi possível sincronizar';

  @override
  String settingSyncProblemWithLast(String problem, String last) {
    return '$problem. $last';
  }

  @override
  String settingSyncTodayAt(String time) {
    return 'hoje às $time';
  }

  @override
  String settingSyncYesterdayAt(String time) {
    return 'ontem às $time';
  }

  @override
  String settingSyncDateAt(String date, String time) {
    return 'em $date às $time';
  }

  @override
  String get settingDeveloperTitle => 'Modo desenvolvedor';

  @override
  String get settingDeveloperRow => 'Desenvolvedor';

  @override
  String get settingDeveloperRowValue => 'Ferramentas para testar o app';

  @override
  String get settingDeveloperDialogTitle => 'Ativar o modo desenvolvedor?';

  @override
  String get settingDeveloperDialogBody =>
      'Em Perfil aparecerá “Desenvolvedor”: ferramentas para testar o app. O modo será desativado quando o app for aberto de novo.';

  @override
  String get settingDeveloperDialogConfirm => 'Ativar';

  @override
  String get developerTitle => 'Desenvolvedor';

  @override
  String get developerActionFailed =>
      'Não deu certo. Os detalhes estão nos logs.';

  @override
  String get developerIslandTitle => 'Dynamic Island';

  @override
  String get developerIslandNote =>
      'A contagem regressiva do descanso na tela de bloqueio e na Dynamic Island, sem treino, com um som no final. Funciona em iPhone com iOS 16.2 ou mais recente.';

  @override
  String get developerShowRest => 'Mostrar um descanso';

  @override
  String developerShowRestValue(String time) {
    return 'Contagem a partir de $time';
  }

  @override
  String developerRestStarted(String time) {
    return 'Um descanso de $time começou. Saia do app para vê-lo.';
  }

  @override
  String get developerEndRest => 'Encerrar o descanso';

  @override
  String get developerEndRestValue => 'Remove a contagem e a notificação';

  @override
  String get developerRestEnded => 'Contagem encerrada.';

  @override
  String get developerSampleExercise => 'Leg press';

  @override
  String get trainingStartTitle => 'Treino de força';

  @override
  String get trainingWorkoutLoadFailed => 'Não foi possível carregar o treino.';

  @override
  String get trainingStartResume => 'Retomar treino';

  @override
  String get trainingStartBegin => 'Iniciar treino';

  @override
  String get trainingStartNothingPlanned =>
      'Você não tem treino planejado para hoje.';

  @override
  String trainingStartStartedAt(String time) {
    return 'Iniciado às $time';
  }

  @override
  String trainingStartFinishedAt(String time) {
    return 'Concluído às $time';
  }

  @override
  String trainingStartFinishedAtWithDuration(String time, String duration) {
    return 'Concluído às $time · $duration';
  }

  @override
  String get trainingStartFinished => 'Concluído';

  @override
  String trainingStartPlannedAt(String time) {
    return 'Planejado para hoje às $time';
  }

  @override
  String get trainingStartPlanned => 'Planejado para hoje';

  @override
  String get trainingWeekTitle => 'Plano desta semana';

  @override
  String get trainingWeekLoadFailed =>
      'Não foi possível carregar o plano semanal.';

  @override
  String get trainingWeekRackLabel => 'Treinos desta semana';

  @override
  String get trainingWeekMoveToDay => 'Mova o kettlebell para cima de um dia.';

  @override
  String get trainingWeekMoveToDayOrMat =>
      'Mova o kettlebell para um dia ou de volta para o tapete.';

  @override
  String get trainingWeekDropOnMat => 'Solte para devolver o treino ao tapete.';

  @override
  String get trainingWeekDayActive => 'Há um treino em andamento nesse dia.';

  @override
  String get trainingWeekDayOccupied => 'Já há um treino nesse dia.';

  @override
  String get trainingWeekSwapDays => 'Solte para trocar os treinos de dia.';

  @override
  String trainingWeekDropOnDay(String weekday, String day) {
    return 'Solte para agendar o treino para $day.';
  }

  @override
  String trainingWeekChooseStatusHint(String day) {
    return '$day: escolha o status do treino.';
  }

  @override
  String get trainingWeekScheduleHint =>
      'Mova um kettlebell do tapete para o dia em que quer treinar. Toque em um já colocado para mudar seu status.';

  @override
  String get trainingWeekRescheduleHint =>
      'Arraste um kettlebell para mudar o dia do treino. Toque nele para mudar seu status.';

  @override
  String get trainingWeekAllScheduled => 'Todos os treinos agendados';

  @override
  String trainingWeekBellWithDay(String day, String status) {
    return '$day, $status';
  }

  @override
  String trainingWeekBellToday(String day, String status) {
    return '$day, hoje, $status';
  }

  @override
  String get trainingWeekBellSpare => 'treino a agendar';

  @override
  String get trainingWeekBellPlanned => 'treino planejado';

  @override
  String get trainingWeekBellTodo => 'treino a fazer';

  @override
  String get trainingWeekBellActive => 'treino em andamento';

  @override
  String get trainingWeekBellDone => 'treino concluído';

  @override
  String get trainingWeekBellMissed => 'treino perdido';

  @override
  String trainingWeekStatusPicker(String day) {
    return 'Status do treino, $day';
  }

  @override
  String get trainingWeekStatusPlanned => 'Planejado';

  @override
  String get trainingWeekStatusDone => 'Feito';

  @override
  String get trainingWeekStatusMissed => 'Perdido';

  @override
  String get trainingChoiceTitle => 'Qual treino você vai fazer hoje?';

  @override
  String get trainingChoiceLastWorkout => 'Último treino';

  @override
  String get trainingChoiceToday => 'hoje';

  @override
  String get trainingChoiceYesterday => 'ontem';

  @override
  String trainingChoiceDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há $count dia',
    );
    return '$_temp0';
  }

  @override
  String trainingChoiceLastDate(String date) {
    return 'última vez em $date';
  }

  @override
  String get trainingSessionFinish => 'Encerrar treino';

  @override
  String trainingSessionExerciseOf(int number, int count) {
    return 'Exercício $number de $count';
  }

  @override
  String trainingSessionSetTarget(int count, String reps) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '$count série',
    );
    return '$_temp0 × $reps rep.';
  }

  @override
  String trainingSessionEmpty(String plan) {
    return 'Este plano ainda não tem exercícios. Adicione em Perfil → $plan.';
  }

  @override
  String get trainingGalleryMachinePhoto => 'Foto do aparelho';

  @override
  String trainingGalleryPhotos(String name) {
    return 'Fotos: $name';
  }

  @override
  String trainingGalleryPhotosAndVideo(String name) {
    return 'Fotos e vídeo: $name';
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
  String get trainingGalleryOpenFailed => 'Não foi possível abrir o vídeo.';

  @override
  String get trainingGalleryOpenVideo => 'Abrir vídeo: como fazer';

  @override
  String get trainingGalleryVideoTitle => 'Vídeo: como fazer';

  @override
  String get trainingGalleryYouTube => 'Abrir no YouTube';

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
    return '$done de $_temp0';
  }

  @override
  String get trainingSessionCompletedLabel => 'concluído';

  @override
  String get trainingFinishTitle => 'Encerrar o treino?';

  @override
  String trainingFinishMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count séries.',
      one: 'Falta $count série.',
    );
    return '$_temp0 Seus resultados registrados serão mantidos.';
  }

  @override
  String get trainingFinishContinue => 'Continuar o treino';

  @override
  String get trainingFinishConfirm => 'Encerrar';

  @override
  String get trainingHistoryTitle => 'Treinos anteriores';

  @override
  String get trainingHistoryUnits => 'kg × repetições';

  @override
  String get trainingHistoryDate => 'Data';

  @override
  String trainingSessionSet(int number) {
    return 'Série $number';
  }

  @override
  String trainingSessionSetOf(String set, int count) {
    return '$set de $count';
  }

  @override
  String trainingManualTitle(int number) {
    return 'Série $number: entrada manual';
  }

  @override
  String get trainingManualWeight => 'Carga';

  @override
  String get trainingSessionRepsUnit => 'rep.';

  @override
  String trainingManualLastResult(String weight, int reps) {
    return 'Última vez: $weight kg × $reps';
  }

  @override
  String get trainingManualButton => 'Inserir manualmente';

  @override
  String trainingSessionPreviousResult(String result) {
    return 'última vez $result';
  }

  @override
  String trainingRatingPrompt(String set) {
    return '$set: como foi?';
  }

  @override
  String get trainingRatingEasy => 'Fácil';

  @override
  String get trainingRatingRight => 'Na medida';

  @override
  String get trainingRatingHard => 'Pesada demais';

  @override
  String get trainingRestTitle => 'Descanso';

  @override
  String trainingRestBeforeSet(String rest, int number) {
    return '$rest antes da série $number';
  }

  @override
  String trainingRestTimeLeft(String time) {
    return 'Restam $time';
  }

  @override
  String trainingRestShorten(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Reduzir em $seconds segundos',
      one: 'Reduzir em $seconds segundo',
    );
    return '$_temp0';
  }

  @override
  String trainingRestExtend(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Aumentar em $seconds segundos',
      one: 'Aumentar em $seconds segundo',
    );
    return '$_temp0';
  }

  @override
  String get trainingRestSkip => 'Pular';

  @override
  String get trainingRestCompleted => 'descanso concluído';

  @override
  String trainingWheelWeight(int number) {
    return 'Série $number: carga';
  }

  @override
  String trainingWheelReps(int number) {
    return 'Série $number: repetições';
  }

  @override
  String get trainingSessionProgress => 'Progresso do exercício';

  @override
  String get trainingSessionAllExercisesDone =>
      'Todos os exercícios concluídos';

  @override
  String get trainingSessionExerciseDone => 'Exercício concluído';

  @override
  String trainingSessionNextExercise(String name) {
    return 'A seguir: $name';
  }

  @override
  String get trainingSessionNext => 'Avançar';

  @override
  String get trainingSessionNow => 'Agora';

  @override
  String get trainingSessionToday => 'Hoje';

  @override
  String get kpiMeasurementsTitle => 'Próximas medições';

  @override
  String get kpiMeasurementsChoice => 'O que você vai medir?';

  @override
  String get kpiMeasurementsWaist => 'Circunferência da cintura';

  @override
  String get kpiMeasurementsCircumferences => 'Braço, peito, coxa';

  @override
  String get kpiMeasurementsSummary => 'Resumo';

  @override
  String get kpiMeasurementsWeightToday => 'Peso de hoje';

  @override
  String get kpiMeasurementsWaistToday => 'Circunferência da cintura de hoje';

  @override
  String get kpiMeasurementsCircumferencesToday => 'Braço, peito e coxa hoje';

  @override
  String kpiMeasurementsPrevious(String amount, String date) {
    return 'Última vez: $amount ($date)';
  }

  @override
  String get kpiMeasurementsOptional =>
      'Insira as medições de hoje. Os campos em branco serão ignorados.';

  @override
  String get kpiMeasurementsPreviousHint =>
      'Os números em cinza são suas últimas medições.';

  @override
  String get kpiMeasurementsLoadFailed =>
      'Não foi possível carregar as medições.';

  @override
  String get kpiMeasurementsSaveFailed =>
      'Não foi possível salvar a medição. Tente novamente.';

  @override
  String get kpiMeasurementsOverdue => 'atrasado';

  @override
  String get kpiMeasurementsToday => 'hoje';

  @override
  String kpiMeasurementsDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'em $days dias',
      one: 'em $days dia',
    );
    return '$_temp0';
  }

  @override
  String get kpiMeasurementsNoneScheduled => 'Nada agendado.';

  @override
  String get kpiMeasurementsAdd => 'Adicionar medição';

  @override
  String kpiMeasurementFieldLabel(String name, String unit) {
    return '$name, $unit';
  }

  @override
  String get kpiBodyTitle => 'Corpo';

  @override
  String get kpiBodyNow => 'agora';

  @override
  String get kpiBodyFirstMeasurement => 'primeira medição';

  @override
  String kpiBodyStartDate(String date) {
    return 'início em $date';
  }

  @override
  String get kpiBodyAtStart => 'no início';

  @override
  String get kpiBodyWeight => 'Peso corporal';

  @override
  String get kpiBodyNoMeasurement => 'sem medição';

  @override
  String kpiBodyBaseline(String label, String amount) {
    return '$label: $amount';
  }

  @override
  String get kpiBodyWaist => 'Cintura';

  @override
  String get kpiBodyArm => 'Braço';

  @override
  String get kpiBodyChest => 'Peito';

  @override
  String get kpiBodyThigh => 'Coxa';

  @override
  String get kpiOverviewTitle => 'Visão completa do KPI';

  @override
  String get kpiOverviewSubtitle => 'Todos os indicadores em uma página';

  @override
  String get kpiOverviewSetStart =>
      'Defina o início do plano em Perfil, nas configurações de KPI';

  @override
  String kpiOverviewStartsOn(String date) {
    return 'O plano começa em $date';
  }

  @override
  String kpiOverviewPlanComplete(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semanas do plano concluídas',
      one: '$weeks semana do plano concluída',
    );
    return '$_temp0';
  }

  @override
  String kpiOverviewPlanWeek(int week, int total) {
    return 'Semana $week de $total';
  }

  @override
  String get kpiOverviewMeasurement => 'Medição';

  @override
  String get kpiOverviewLoadFailed =>
      'Não foi possível carregar os dados de KPI.';

  @override
  String get kpiTrainingProgressTitle => 'Progresso no treino';

  @override
  String kpiTrainingProgressLegend(int percent) {
    return 'Verde: melhor do que da última vez em pelo menos $percent% dos exercícios';
  }

  @override
  String get kpiTrainingProgressLoadFailed =>
      'Não foi possível carregar os treinos.';

  @override
  String get kpiTrainingSkipped => 'treino perdido';

  @override
  String get kpiTrainingFirst => 'primeiro treino: bom começo';

  @override
  String kpiTrainingImproved(int better, int total) {
    return 'progresso: melhora em $better de $total exercícios';
  }

  @override
  String kpiTrainingNotImproved(int better, int total) {
    return 'sem progresso: melhora em $better de $total exercícios';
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
  String get kpiTrainingExtra => 'Treino extra';

  @override
  String kpiTrainingExtraPlan(String plan) {
    return '$plan, extra';
  }

  @override
  String get kpiTrainingProgressEmpty =>
      'Após o primeiro treino, o indicador vai aparecer aqui.';

  @override
  String kpiChartSemanticLabel(String name) {
    return '$name: gráfico';
  }

  @override
  String get kpiChartAwaitingMeasurement =>
      'O gráfico aparecerá após a primeira medição.';

  @override
  String get kpiNoMeasurements => 'Sem medições';

  @override
  String kpiWeightLatest(String amount, String date) {
    return 'Última medição: $amount, $date';
  }

  @override
  String get kpiReferenceMeasurement => 'medição de referência';

  @override
  String kpiWeightChangeSince(String amount, String date) {
    return '$amount desde $date';
  }

  @override
  String kpiWeightPoint(String date, String amount) {
    return '$date: $amount';
  }

  @override
  String get kpiCircumferencesTitle => 'Circunferências';

  @override
  String kpiCircumferencesLatest(String date) {
    return 'Variação em relação à referência · última medição em $date';
  }

  @override
  String get kpiCircumferencesReference => 'referência';

  @override
  String get kpiCircumferencesChart => 'Mudanças nas circunferências';

  @override
  String kpiCircumferencesReading(String part, String amount, String change) {
    return '$part $amount, $change';
  }

  @override
  String get kpiCircumferencesWaistLimits => 'limites para a cintura';

  @override
  String get kpiCircumferencesOtherLimits => 'limites para braço, peito e coxa';

  @override
  String get kpiPhotosAddFailed => 'Não foi possível adicionar as fotos.';

  @override
  String get kpiPhotosDeleteFailed => 'Não foi possível excluir a foto.';

  @override
  String get kpiPhotosDeleteTitle => 'Excluir foto?';

  @override
  String get kpiPhotosDeleteMessage => 'A foto não poderá ser recuperada.';

  @override
  String get commonClose => 'Fechar';

  @override
  String get kpiPhotosTab => 'Fotos';

  @override
  String get kpiPhotosDaily => 'Diariamente';

  @override
  String kpiPhotosEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'A cada $days dias',
      one: 'A cada $days dia',
    );
    return '$_temp0';
  }

  @override
  String kpiPhotosEveryWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'A cada $weeks semanas',
      one: 'Toda semana',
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
      other: '$sessions sessões',
      one: '$sessions sessão',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String kpiPhotosFromDate(String date) {
    return 'Foto de $date';
  }

  @override
  String kpiPhotosLast(String date) {
    return 'últimas em $date';
  }

  @override
  String get kpiPhotosEmpty =>
      'A galeria aparecerá aqui após as primeiras fotos.';

  @override
  String get kpiPhotosStart => 'Início';

  @override
  String get kpiPhotosNow => 'Agora';

  @override
  String get kpiPhotosAllSessions => 'Todas as sessões';

  @override
  String get kpiPhotosHide => 'Ocultar';

  @override
  String kpiPhotosComparisonLabel(String side, int number, String date) {
    return '$side: foto $number de $date';
  }

  @override
  String get kpiPhotosBeforePlan => 'antes do plano';

  @override
  String kpiPhotosPlanWeek(int week) {
    return 'semana $week';
  }

  @override
  String get kpiPhotosOlder => 'Fotos mais antigas';

  @override
  String get kpiPhotosNewer => 'Fotos mais recentes';

  @override
  String kpiPhotosDateLabel(int number, String date) {
    return 'Foto $number de $date';
  }

  @override
  String kpiPhotosHiddenLabel(String note) {
    return 'As fotos estão ocultas ($note). Deslize para a esquerda para mostrá-las.';
  }

  @override
  String get kpiPhotosRelease => 'Solte';

  @override
  String get kpiPhotosKeepSliding => 'Continue deslizando';

  @override
  String get kpiPhotosSlideLeft => 'Deslize à esquerda para mostrar';

  @override
  String get kpiStrengthTitle => 'Força';

  @override
  String get kpiStrengthTable => 'Tabela';

  @override
  String get kpiStrengthChart => 'Gráfico';

  @override
  String get kpiStrengthTableNote =>
      'Todas as séries, do treino mais recente em diante';

  @override
  String get kpiStrengthChartNote =>
      'Maior carga de cada treino e repetições com essa carga';

  @override
  String get kpiStrengthEmpty =>
      'Seus resultados aparecerão aqui após o primeiro treino.';

  @override
  String get kpiStrengthView => 'Visualização';

  @override
  String get kpiStrengthBothPlans => 'Ambos';

  @override
  String get kpiStrengthChartHint =>
      'Toque em um exercício para destacar a linha e ver as repetições. Arraste pelo gráfico para ver um treino.';

  @override
  String get kpiStrengthChartLabel => 'Maior carga por treino';

  @override
  String kpiStrengthChartReading(String date, String plans, String results) {
    return '$date, $plans: $results';
  }

  @override
  String get kpiStrengthHigherWeight => 'carga maior que no treino anterior';

  @override
  String get kpiStrengthExercise => 'Exercício';

  @override
  String get kpiStrengthMissingResult => 'sem resultado';

  @override
  String kpiStrengthImprovedResult(String results) {
    return 'mais que da última vez: $results';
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
  String get trainingRestChannelName => 'Fim do descanso';

  @override
  String get trainingRestChannelDescription =>
      'Quando um descanso entre séries termina com o app em segundo plano.';

  @override
  String get trainingRestNotificationTitle => 'O descanso acabou';

  @override
  String trainingRestNotificationBody(int set, String exercise) {
    return 'Hora da série $set: $exercise.';
  }

  @override
  String trainingCountdownTitle(String exercise) {
    return 'Descanso · $exercise';
  }

  @override
  String get trainingCountdownOver => 'O descanso acabou';

  @override
  String get trainingCountdownNow => 'Agora';

  @override
  String get trainingCountdownNext => 'A seguir';

  @override
  String trainingCountdownSet(int number) {
    return 'Série $number';
  }

  @override
  String trainingCountdownSetNow(int number) {
    return 'Hora da série $number';
  }

  @override
  String trainingCountdownTrackLabel(int number, int count) {
    return 'Descanso antes da série $number de $count';
  }

  @override
  String trainingCountdownTrackOverLabel(int number, int count) {
    return 'Hora da série $number de $count';
  }

  @override
  String get demoFrameAbout =>
      'Um app para celular que ajuda você a alcançar resultados na academia. Dia após dia, ele orienta o treino, o sono, a nutrição e as medidas do corpo.';

  @override
  String get demoFrameNote =>
      'Esta é uma demo com dados de exemplo. Tudo o que você alterar fica só neste navegador.';

  @override
  String get demoFramePhoneTitle => 'Celular';

  @override
  String get demoFrameLanguageTitle => 'Idioma';

  @override
  String get demoFrameCodeLink => 'Código no GitHub';
}
