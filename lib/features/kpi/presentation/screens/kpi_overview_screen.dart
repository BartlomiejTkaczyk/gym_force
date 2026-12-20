import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/kpi/presentation/providers/measurement_plan_provider.dart';
import 'package:gym_force/features/kpi/presentation/providers/training_history_provider.dart';
import 'package:gym_force/features/kpi/presentation/screens/layouts/kpi_overview/kpi_overview_layout.dart';
import 'package:gym_force/features/kpi/presentation/view_models/circumference_measurements_view_model.dart';
import 'package:gym_force/features/kpi/presentation/view_models/progress_photos_view_model.dart';
import 'package:gym_force/features/kpi/presentation/view_models/weight_measurements_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The full view of KPI, opened from the KPI Area on Home: the week of the
/// plan, then the weight, the strength, the circumferences and the body
/// photos, one at a time.
///
/// [onBack] leaves the screen.
class KpiOverviewScreen extends ConsumerWidget {
  const KpiOverviewScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final plan = ref.watch(measurementPlanProvider);
    final weights = ref.watch(weightMeasurementsViewModelProvider);
    final circumferences = ref.watch(
      circumferenceMeasurementsViewModelProvider,
    );
    final history = ref.watch(trainingHistoryProvider);
    final photos = ref.watch(progressPhotosViewModelProvider);

    // What was read once stays on screen if reading it again fails.
    final planValue = plan.value;
    final weightList = weights.value;
    final circumferenceList = circumferences.value;
    final historyValue = history.value;
    final photoList = photos.value;
    final data =
        planValue == null ||
            weightList == null ||
            circumferenceList == null ||
            historyValue == null ||
            photoList == null
        ? null
        : KpiOverviewData(
            planStartDate: planValue.planStartDate,
            showPreviousPhotos: planValue.showPreviousPhotos,
            photosEveryDays: planValue.photosEveryDays,
            weights: weightList,
            circumferences: circumferenceList,
            history: historyValue,
            photos: photoList,
          );

    Future<void> removePhoto(String photoId) async {
      final result = await ref
          .read(progressPhotosViewModelProvider.notifier)
          .remove(photoId);
      if (result is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.kpiPhotosDeleteFailed)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: KpiOverviewLayout(
        today: today,
        data: data,
        failed:
            data == null &&
            [
              plan,
              weights,
              circumferences,
              history,
              photos,
            ].any((part) => part.hasError),
        onPhotoRemoved: removePhoto,
        onRetry: () => ref
          ..invalidate(measurementPlanProvider)
          ..invalidate(weightMeasurementsViewModelProvider)
          ..invalidate(circumferenceMeasurementsViewModelProvider)
          ..invalidate(trainingHistoryProvider)
          ..invalidate(progressPhotosViewModelProvider),
        onBack: onBack,
      ),
    );
  }
}
