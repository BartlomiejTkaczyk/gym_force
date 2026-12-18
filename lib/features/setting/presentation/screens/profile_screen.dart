import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/domain/entities/training_plans_import.dart';
import 'package:gym_force/features/setting/presentation/formatters/food_settings_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/kpi_settings_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/sleep_settings_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/training_plan_format.dart';
import 'package:gym_force/features/setting/presentation/formatters/training_week_format.dart';
import 'package:gym_force/features/setting/presentation/mappers/training_plans_import_message.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/profile/profile_layout.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/developer_mode_dialog.dart';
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
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Profile: who the user is, since when they work on themselves, and the way
/// to the settings of each Area and to the training plans.
///
/// The callbacks open the settings screens and the plans; [onBack] leaves
/// the screen. The plans can also be imported here from a ZIP file.
///
/// A few quick taps on the title "Profil" ask whether to turn developer
/// mode on, when [onDeveloperModeTurnedOn] is given; [onDeveloperOpened],
/// given with the mode on, adds the "Deweloper" row.
class ProfileScreen extends HookConsumerWidget {
  const ProfileScreen({
    super.key,
    required this.onSleepSettingsOpened,
    required this.onFoodSettingsOpened,
    required this.onTrainingSettingsOpened,
    required this.onKpiSettingsOpened,
    required this.onPlanOpened,
    required this.onBack,
    this.onDeveloperModeTurnedOn,
    this.onDeveloperOpened,
  });

  final VoidCallback onSleepSettingsOpened;
  final VoidCallback onFoodSettingsOpened;
  final VoidCallback onTrainingSettingsOpened;
  final VoidCallback onKpiSettingsOpened;
  final ValueChanged<TrainingPlanId> onPlanOpened;
  final VoidCallback onBack;
  final VoidCallback? onDeveloperModeTurnedOn;
  final VoidCallback? onDeveloperOpened;

  /// How many taps on the title ask about developer mode.
  static const _developerTaps = 5;

  /// How close to the last one each of those taps must come.
  static const _developerTapGap = Duration(milliseconds: 500);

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

    // The quick taps on the title so far; a pause counts them anew.
    final titleTaps = useRef(0);
    final tapPause = useRef<Timer?>(null);
    useEffect(
      () =>
          () => tapPause.value?.cancel(),
      const [],
    );

    Future<void> tapTitle() async {
      final turnOn = onDeveloperModeTurnedOn;
      if (turnOn == null) return;
      tapPause.value?.cancel();
      titleTaps.value++;
      if (titleTaps.value < _developerTaps) {
        tapPause.value = Timer(_developerTapGap, () => titleTaps.value = 0);
        return;
      }
      titleTaps.value = 0;
      if (await showDeveloperModeDialog(context)) turnOn();
    }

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
        onBack: onBack,
        onTitleTapped: tapTitle,
        onDeveloperOpened: onDeveloperOpened,
      ),
    );
  }
}

String _count(int count, String one, String few, String many) =>
    '$count ${plural(count, one, few, many)}';
