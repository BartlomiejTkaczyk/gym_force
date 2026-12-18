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
  String get commonRemove => 'Excluir';

  @override
  String get commonChoose => 'Escolher';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get commonSettingsLoadFailed =>
      'Não foi possível carregar as configurações.';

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
