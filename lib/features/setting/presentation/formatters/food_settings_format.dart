import 'package:gym_force/features/setting/domain/entities/food_settings.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';

/// The daily calorie, protein and water goals on the Profile screen.
String formatFoodSettings(FoodSettings settings, AppLocalizations l10n) {
  return l10n.settingFoodSummary(
    formatWhole(settings.caloriesKcal, l10n.localeName),
    formatWhole(settings.proteinGrams, l10n.localeName),
    settings.waterGlasses,
  );
}
