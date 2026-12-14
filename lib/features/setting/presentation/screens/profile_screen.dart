import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/domain/entities/training_plans_import.dart';
import 'package:gym_force/features/setting/presentation/formatters/food_settings_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/kpi_settings_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/sleep_settings_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/training_plan_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/training_week_format.dart';
import 'package:gym_force/features/setting/presentation/mappers/training_plans_import_message.dart';
import 'package:gym_force/features/setting/presentation/providers/account_available_provider.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/profile/profile_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/account_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/food_settings_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/kpi_settings_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/sleep_settings_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/training_plan_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/training_plans_import_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/training_week_view_model.dart';
import 'package:gym_force/features/setting/presentation/view_models/user_profile_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/plural.dart';
import 'package:gym_force/shared/ui/pick_file.dart';
import 'package:gym_force/shared/ui/remove_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// Profile: who the user is, since when they work on themselves, and the way
/// to the settings of each Area and to the training plans.
///
/// The callbacks open the settings screens, the plans and the account;
/// [onBack] leaves the screen. The plans can also be imported here from a
/// ZIP file.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({
    super.key,
    required this.onSleepSettingsOpened,
    required this.onFoodSettingsOpened,
    required this.onTrainingSettingsOpened,
    required this.onKpiSettingsOpened,
    required this.onPlanOpened,
    required this.onAccountOpened,
    required this.onBack,
  });

  final VoidCallback onSleepSettingsOpened;
  final VoidCallback onFoodSettingsOpened;
  final VoidCallback onTrainingSettingsOpened;
  final VoidCallback onKpiSettingsOpened;
  final ValueChanged<TrainingPlanId> onPlanOpened;
  final VoidCallback onAccountOpened;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileViewModelProvider);
    // A profile that was read once stays on screen if reading it again fails.
    final known = profile.value;
    final sleepSettings = ref.watch(sleepSettingsViewModelProvider).value;
    final foodSettings = ref.watch(foodSettingsViewModelProvider).value;
    final trainingWeek = ref.watch(trainingWeekViewModelProvider).value;
    final kpiSettings = ref.watch(kpiSettingsViewModelProvider).value;
    final planSummaries = {
      for (final id in TrainingPlanId.values)
        id: switch (ref.watch(trainingPlanViewModelProvider(id)).value) {
          final plan? => formatTrainingPlan(plan),
          null => null,
        },
    };

    Future<void> store(Future<Result<void>> change) async {
      if (await change is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
      );
    }

    final importing = ref.watch(trainingPlansImportViewModelProvider);

    Future<void> importPlans() async {
      final messenger = ScaffoldMessenger.of(context);
      void say(String text) =>
          messenger.showSnackBar(SnackBar(content: Text(text)));
      final viewModel = ref.read(trainingPlansImportViewModelProvider.notifier);

      final Uint8List? bytes;
      switch (await pickFile(extensions: const ['zip'])) {
        case Ok(:final value):
          bytes = value;
        case Err():
          say('Nie udało się otworzyć pliku.');
          return;
      }
      if (bytes == null) return;

      final TrainingPlansImport plans;
      switch (await viewModel.read(bytes)) {
        case Ok(:final value):
          plans = value;
        case Err(:final error):
          say(trainingPlansImportMessage(error));
          return;
      }
      if (!context.mounted) return;

      final names = plans.plans.map((plan) => plan.id.planName).join(' i ');
      final confirmed = await showRemoveDialog(
        context,
        title: plans.plans.length == 1 ? 'Zastąpić plan?' : 'Zastąpić plany?',
        message:
            '$names z pliku: ${_count(plans.exerciseCount, 'ćwiczenie', 'ćwiczenia', 'ćwiczeń')}, '
            '${_count(plans.photoCount, 'zdjęcie', 'zdjęcia', 'zdjęć')}. '
            'Obecne ćwiczenia tych planów znikną razem ze zdjęciami '
            'i zapisanymi seriami.',
        confirmLabel: 'Zastąp',
      );
      if (!confirmed) return;

      switch (await viewModel.store(plans)) {
        case Ok():
          say('Zaimportowano: $names.');
        case Err(:final error):
          say(trainingPlansImportMessage(error));
      }
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: ProfileLayout(
        profile: known,
        profileMissing: known == null && (profile.hasValue || profile.hasError),
        today: ref.watch(todayProvider),
        onStartDateChanged: (date) => store(
          ref.read(userProfileViewModelProvider.notifier).changeStartDate(date),
        ),
        sleepSummary: sleepSettings == null
            ? null
            : formatSleepSettings(sleepSettings),
        foodSummary: foodSettings == null
            ? null
            : formatFoodSettings(foodSettings),
        trainingSummary: trainingWeek == null
            ? null
            : formatTrainingWeek(trainingWeek),
        kpiSummary: kpiSettings == null ? null : formatKpiSettings(kpiSettings),
        onSleepSettingsOpened: onSleepSettingsOpened,
        onFoodSettingsOpened: onFoodSettingsOpened,
        planSummaries: planSummaries,
        onTrainingSettingsOpened: onTrainingSettingsOpened,
        onKpiSettingsOpened: onKpiSettingsOpened,
        onPlanOpened: onPlanOpened,
        onPlansImported: importing ? null : importPlans,
        accountShown: ref.watch(accountAvailableProvider),
        accountEmail: ref.watch(accountViewModelProvider).value?.email,
        onAccountOpened: onAccountOpened,
        onBack: onBack,
      ),
    );
  }
}

String _count(int count, String one, String few, String many) =>
    '$count ${plural(count, one, few, many)}';
