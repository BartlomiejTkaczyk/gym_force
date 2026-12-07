import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/features/profile/presentation/formatters/food_formats.dart';
import 'package:health_force_mockup/features/profile/presentation/view_models/food_settings_view_model.dart';

/// The food settings in one line, e.g. "2200 kcal · 140 g białka · 8 szklanek
/// wody".
///
/// Takes its look from the surrounding text style. Shows nothing until the
/// settings are read.
class FoodSettingsSummary extends ConsumerWidget {
  const FoodSettingsSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(foodSettingsViewModelProvider).value;
    if (settings == null) return const SizedBox.shrink();

    return Text(
      '${settings.caloriesKcal} kcal · ${settings.proteinGrams} g białka · '
      '${formatGlasses(settings.waterGlasses)} wody',
    );
  }
}
