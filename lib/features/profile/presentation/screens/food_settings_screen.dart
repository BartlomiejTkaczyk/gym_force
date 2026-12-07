import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/presentation/screens/layouts/food_settings/food_settings_layout.dart';
import 'package:health_force_mockup/features/profile/presentation/screens/widgets/supplement_look_dialog.dart';
import 'package:health_force_mockup/features/profile/presentation/view_models/food_settings_view_model.dart';
import 'package:health_force_mockup/features/profile/presentation/view_models/supplements_view_model.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The food settings, opened from Profile: the daily goals, the water and the
/// supplements. Each change is stored at once.
///
/// [onBack] leaves the screen.
class FoodSettingsScreen extends HookConsumerWidget {
  const FoodSettingsScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(foodSettingsViewModelProvider);
    final supplements = ref.watch(supplementsViewModelProvider);
    final settingsViewModel = ref.read(foodSettingsViewModelProvider.notifier);
    final supplementsViewModel = ref.read(
      supplementsViewModelProvider.notifier,
    );
    final addedSupplementId = useState<String?>(null);

    void showStoreFailure() => ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
    );

    // The change is already on screen; only a failure needs a word.
    Future<void> store(Future<Result<void>> change) async {
      if (await change is Err<void> && context.mounted) showStoreFailure();
    }

    Future<void> addSupplement() async {
      final result = await supplementsViewModel.create();
      if (!context.mounted) return;
      switch (result) {
        case Ok(:final value):
          addedSupplementId.value = value;
        case Err():
          showStoreFailure();
      }
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: FoodSettingsLayout(
        // What was read once stays on screen if reading it again fails.
        settings: settings.value,
        supplements: supplements.value,
        failed:
            (settings.hasError && !settings.hasValue) ||
            (supplements.hasError && !supplements.hasValue),
        addedSupplementId: addedSupplementId.value,
        onCaloriesChanged: (kcal) =>
            store(settingsViewModel.changeCalories(kcal)),
        onProteinChanged: (grams) =>
            store(settingsViewModel.changeProtein(grams)),
        onCarbsChanged: (grams) => store(settingsViewModel.changeCarbs(grams)),
        onFatChanged: (grams) => store(settingsViewModel.changeFat(grams)),
        onWaterGlassesChanged: (glasses) =>
            store(settingsViewModel.changeWaterGlasses(glasses)),
        onGlassChanged: (ml) => store(settingsViewModel.changeGlass(ml)),
        onSupplementAdded: addSupplement,
        onSupplementNameChanged: (id, name) =>
            store(supplementsViewModel.changeName(id, name)),
        onSupplementDoseChanged: (id, dose) =>
            store(supplementsViewModel.changeDose(id, dose)),
        onSupplementReminderChanged: (id, minuteOfDay) =>
            store(supplementsViewModel.changeReminder(id, minuteOfDay)),
        onSupplementLookOpened: (id) =>
            showSupplementLookDialog(context, supplementId: id),
        onSupplementDeleted: (id) => store(supplementsViewModel.delete(id)),
        onRetry: () => ref
          ..invalidate(foodSettingsViewModelProvider)
          ..invalidate(supplementsViewModelProvider),
        onBack: onBack,
      ),
    );
  }
}
