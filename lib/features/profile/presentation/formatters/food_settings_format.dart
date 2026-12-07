import 'package:health_force_mockup/features/profile/domain/entities/food_settings.dart';
import 'package:health_force_mockup/features/profile/presentation/formatters/food_formats.dart';

/// The food settings in one line, e.g. "2200 kcal · 140 g białka · 8 szklanek
/// wody".
String formatFoodSettings(FoodSettings settings) =>
    '${settings.caloriesKcal} kcal · ${settings.proteinGrams} g białka · '
    '${formatGlasses(settings.waterGlasses)} wody';
