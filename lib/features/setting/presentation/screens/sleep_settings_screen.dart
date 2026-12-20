import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/sleep_settings/sleep_settings_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/sleep_settings_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The sleep settings, opened from Profile. Each change is stored at once.
///
/// [onBack] leaves the screen.
class SleepSettingsScreen extends ConsumerWidget {
  const SleepSettingsScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(sleepSettingsViewModelProvider);
    final viewModel = ref.read(sleepSettingsViewModelProvider.notifier);

    // The change is already on screen; only a failure needs a word.
    Future<void> store(Future<Result<void>> change) async {
      if (await change is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: SleepSettingsLayout(
        // Settings that were read once stay on screen if reading them again
        // fails.
        settings: settings.value,
        failed: settings.hasError && !settings.hasValue,
        onGoalChanged: (minutes) => store(viewModel.changeGoal(minutes)),
        onFallAsleepChanged: (minutes) =>
            store(viewModel.changeFallAsleep(minutes)),
        onRetry: () => ref.invalidate(sleepSettingsViewModelProvider),
        onBack: onBack,
      ),
    );
  }
}
