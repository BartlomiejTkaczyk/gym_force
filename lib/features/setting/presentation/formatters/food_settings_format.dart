import 'package:gym_force/features/setting/domain/entities/food_settings.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:intl/intl.dart';

/// The daily calorie, protein and water goals on the Profile screen.
String formatFoodSettings(FoodSettings settings, AppLocalizations l10n) {
  final whole = NumberFormat.decimalPattern(l10n.localeName);
  return l10n.settingFoodSummary(
    whole.format(settings.caloriesKcal),
    whole.format(settings.proteinGrams),
    settings.waterGlasses,
  );
}
