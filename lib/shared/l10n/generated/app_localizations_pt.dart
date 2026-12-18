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
}
