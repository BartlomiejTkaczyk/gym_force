import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/training_settings/training_settings_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/training_week_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The training settings, opened from Profile: the plan of the current week.
/// Each change is stored at once.
///
/// [onBack] leaves the screen.
class TrainingSettingsScreen extends ConsumerWidget {
  const TrainingSettingsScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final week = ref.watch(trainingWeekViewModelProvider);
    final viewModel = ref.read(trainingWeekViewModelProvider.notifier);

    // The change is already on screen; only a failure needs a word.
    Future<void> store(Future<Result<void>> change) async {
      if (await change is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: TrainingSettingsLayout(
        // A plan that was read once stays on screen if reading it again fails.
        week: week.value,
        failed: week.hasError && !week.hasValue,
        onTrainingCountChanged: (count) =>
            store(viewModel.changeTrainingCount(count)),
        onDayToggled: (weekday) => store(viewModel.toggleDay(weekday)),
        onStartTimeChanged: (weekday, minuteOfDay) =>
            store(viewModel.changeStartTime(weekday, minuteOfDay)),
        onRetry: () => ref.invalidate(trainingWeekViewModelProvider),
        onBack: onBack,
      ),
    );
  }
}
