import 'package:gym_force/core/values/stepped_range.dart';
import 'package:gym_force/features/setting/domain/entities/food_settings.dart';
import 'package:gym_force/features/setting/domain/entities/supplement.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/daily_water_row.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/supplement_row.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/add_row.dart';
import 'package:gym_force/shared/ui/settings/number_field.dart';
import 'package:gym_force/shared/ui/settings/number_stepper.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_load_error.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of the food settings: the daily goals, the water and the
/// supplements.
///
/// Shows only the header while the [settings] or the [supplements] are being
/// read, and a way to try again when reading them [failed].
class FoodSettingsLayout extends StatelessWidget {
  const FoodSettingsLayout({
    super.key,
    required this.settings,
    required this.supplements,
    this.failed = false,
    this.addedSupplementId,
    required this.onCaloriesChanged,
    required this.onProteinChanged,
    required this.onCarbsChanged,
    required this.onFatChanged,
    required this.onWaterGlassesChanged,
    required this.onGlassChanged,
    required this.onSupplementAdded,
    required this.onSupplementNameChanged,
    required this.onSupplementDoseChanged,
    required this.onSupplementReminderChanged,
    required this.onSupplementLookOpened,
    required this.onSupplementDeleted,
    required this.onRetry,
    required this.onBack,
  });

  final FoodSettings? settings;
  final List<Supplement>? supplements;
  final bool failed;

  /// The supplement added last; its name takes the cursor.
  final String? addedSupplementId;

  final ValueChanged<int> onCaloriesChanged;
  final ValueChanged<int> onProteinChanged;
  final ValueChanged<int> onCarbsChanged;
  final ValueChanged<int> onFatChanged;
  final ValueChanged<int> onWaterGlassesChanged;
  final ValueChanged<int> onGlassChanged;
  final VoidCallback onSupplementAdded;
  final void Function(String id, String name) onSupplementNameChanged;
  final void Function(String id, String dose) onSupplementDoseChanged;

  /// Gets the minutes from midnight, or null when the reminder is removed.
  final void Function(String id, int? minuteOfDay) onSupplementReminderChanged;
  final ValueChanged<String> onSupplementLookOpened;
  final ValueChanged<String> onSupplementDeleted;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final settings = this.settings;
    final supplements = this.supplements;

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 4, bottom: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ScreenHeader(title: context.l10n.foodAreaName, onBack: onBack),
                if (settings != null && supplements != null) ...[
                  SettingsGroup(
                    title: context.l10n.settingFoodDailyGoals,
                    children: [
                      _goal(
                        context.l10n.foodCalories,
                        settings.caloriesKcal,
                        FoodSettings.caloriesRange,
                        'kcal',
                        onCaloriesChanged,
                      ),
                      _goal(
                        context.l10n.foodMacroProtein,
                        settings.proteinGrams,
                        FoodSettings.macroRange,
                        'g',
                        onProteinChanged,
                      ),
                      _goal(
                        context.l10n.foodMacroCarbs,
                        settings.carbsGrams,
                        FoodSettings.macroRange,
                        'g',
                        onCarbsChanged,
                      ),
                      _goal(
                        context.l10n.foodMacroFat,
                        settings.fatGrams,
                        FoodSettings.macroRange,
                        'g',
                        onFatChanged,
                      ),
                    ],
                  ),
                  SettingsGroup(
                    title: context.l10n.foodWaterTileTitle,
                    children: [
                      SettingsRow(
                        label: context.l10n.settingFoodGlassesPerDay,
                        child: NumberStepper(
                          label: context.l10n.settingFoodGlassesPerDay,
                          value: settings.waterGlasses,
                          range: FoodSettings.waterGlassesRange,
                          format: (glasses) => '$glasses',
                          onChanged: onWaterGlassesChanged,
                        ),
                      ),
                      SettingsRow(
                        label: context.l10n.settingFoodGlassSize,
                        child: NumberStepper(
                          label: context.l10n.settingFoodGlassSize,
                          value: settings.glassMl,
                          range: FoodSettings.glassRange,
                          format: (ml) => '$ml ml',
                          onChanged: onGlassChanged,
                        ),
                      ),
                      DailyWaterRow(
                        glasses: settings.waterGlasses,
                        glassMl: settings.glassMl,
                      ),
                    ],
                  ),
                  SettingsGroup(
                    title: context.l10n.foodSupplementsTileTitle,
                    note: context.l10n.settingSupplementLookNote,
                    children: [
                      for (final supplement in supplements)
                        SupplementRow(
                          key: ValueKey(supplement.id),
                          supplement: supplement,
                          autofocus: supplement.id == addedSupplementId,
                          onLookOpened: () =>
                              onSupplementLookOpened(supplement.id),
                          onNameChanged: (name) =>
                              onSupplementNameChanged(supplement.id, name),
                          onDoseChanged: (dose) =>
                              onSupplementDoseChanged(supplement.id, dose),
                          onReminderChanged: (minuteOfDay) =>
                              onSupplementReminderChanged(
                                supplement.id,
                                minuteOfDay,
                              ),
                          onDeleted: () => onSupplementDeleted(supplement.id),
                        ),
                      AddRow(
                        label: context.l10n.settingSupplementAdd,
                        onTap: onSupplementAdded,
                      ),
                    ],
                  ),
                ] else if (failed)
                  SettingsLoadError(onRetry: onRetry),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _goal(
    String label,
    int value,
    SteppedRange range,
    String unit,
    ValueChanged<int> onChanged,
  ) => SettingsRow(
    label: label,
    child: NumberField(
      label: label,
      value: value,
      range: range,
      unit: unit,
      onChanged: onChanged,
    ),
  );
}
