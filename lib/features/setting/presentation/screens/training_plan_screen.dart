import 'dart:typed_data';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/screens/layouts/training_plan/training_plan_layout.dart';
import 'package:gym_force/features/setting/presentation/view_models/training_plan_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/pick_photos.dart';
import 'package:gym_force/shared/ui/remove_dialog.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A training plan, opened from Profile: its muscle groups and exercises.
/// Each change is stored at once.
///
/// [onBack] leaves the screen.
class TrainingPlanScreen extends HookConsumerWidget {
  const TrainingPlanScreen({
    super.key,
    required this.planId,
    required this.onBack,
  });

  final TrainingPlanId planId;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planName = context.l10n.commonTrainingPlanName(planId.letter);
    final provider = trainingPlanViewModelProvider(planId);
    final plan = ref.watch(provider);
    final viewModel = ref.read(provider.notifier);
    final openExerciseId = useState<String?>(null);
    final addedExerciseId = useState<String?>(null);

    // The change is already on screen; only a failure needs a word.
    Future<void> store(Future<Result<void>> change) async {
      if (await change is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
      );
    }

    Future<void> remove(PlanExercise exercise) async {
      final name = exercise.name.trim();
      final confirmed = await showRemoveDialog(
        context,
        title: name.isEmpty
            ? context.l10n.settingPlanExerciseRemove
            : context.l10n.settingPlanExerciseRemoveNamed(name),
        message: context.l10n.settingPlanExerciseRemoveNote(planName),
      );
      if (!confirmed) return;
      await store(viewModel.removeExercise(exercise.id));
    }

    // The picked photos; none when cancelled, or when the gallery failed,
    // which is said.
    Future<List<Uint8List>> pick(int limit) async {
      switch (await pickPhotos(limit: limit)) {
        case Ok(value: final images):
          return images;
        case Err():
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.settingPlanGalleryLoadFailed),
              ),
            );
          }
          return const [];
      }
    }

    Future<void> addPhotos(PlanExercise exercise) async {
      if (exercise.photosLeft < 1) return;
      final images = await pick(exercise.photosLeft);
      if (images.isEmpty) return;
      await store(viewModel.addPhotos(exercise.id, images));
    }

    Future<void> replacePhoto(String exerciseId, String photoId) async {
      final images = await pick(1);
      if (images.isEmpty) return;
      await store(viewModel.replacePhoto(exerciseId, photoId, images.first));
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: TrainingPlanLayout(
        title: planName,
        // A plan that was read once stays on screen if reading it again fails.
        plan: plan.value,
        failed: plan.hasError && !plan.hasValue,
        openExerciseId: openExerciseId.value,
        addedExerciseId: addedExerciseId.value,
        onFocusChanged: (focus) => store(viewModel.changeFocus(focus)),
        onExerciseToggled: (id) {
          openExerciseId.value = openExerciseId.value == id ? null : id;
          addedExerciseId.value = null;
        },
        onExerciseChanged: (id, change) =>
            store(viewModel.changeExercise(id, change)),
        onExerciseMoved: (id, by) => store(viewModel.moveExercise(id, by)),
        onExerciseRemoved: remove,
        onExerciseAdded: () {
          final added = viewModel.addExercise(
            name: context.l10n.settingPlanNewExercise,
          );
          openExerciseId.value = added.id;
          addedExerciseId.value = added.id;
          store(added.saved);
        },
        onPhotosAdded: addPhotos,
        onPhotoReplaced: replacePhoto,
        onRetry: () => ref.invalidate(provider),
        onBack: onBack,
      ),
    );
  }
}
