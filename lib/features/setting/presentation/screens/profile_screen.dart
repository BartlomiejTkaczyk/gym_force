import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/food_settings_format.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/kpi_settings_format.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/sleep_settings_format.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/training_plan_format.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/training_week_format.dart';
import 'package:health_force_mockup/features/setting/presentation/screens/layouts/profile/profile_layout.dart';
import 'package:health_force_mockup/features/setting/presentation/view_models/food_settings_view_model.dart';
import 'package:health_force_mockup/features/setting/presentation/view_models/kpi_settings_view_model.dart';
import 'package:health_force_mockup/features/setting/presentation/view_models/sleep_settings_view_model.dart';
import 'package:health_force_mockup/features/setting/presentation/view_models/training_plan_view_model.dart';
import 'package:health_force_mockup/features/setting/presentation/view_models/training_week_view_model.dart';
import 'package:health_force_mockup/features/setting/presentation/view_models/user_profile_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Profile: who the user is, since when they work on themselves, and the way
/// to the settings of each Area and to the training plans.
///
/// The callbacks open the settings screens and the plans; [onBack] leaves
/// the screen.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({
    super.key,
    required this.onSleepSettingsOpened,
    required this.onFoodSettingsOpened,
    required this.onTrainingSettingsOpened,
    required this.onKpiSettingsOpened,
    required this.onPlanOpened,
    required this.onBack,
  });

  final VoidCallback onSleepSettingsOpened;
  final VoidCallback onFoodSettingsOpened;
  final VoidCallback onTrainingSettingsOpened;
  final VoidCallback onKpiSettingsOpened;
  final ValueChanged<TrainingPlanId> onPlanOpened;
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
        onBack: onBack,
      ),
    );
  }
}
