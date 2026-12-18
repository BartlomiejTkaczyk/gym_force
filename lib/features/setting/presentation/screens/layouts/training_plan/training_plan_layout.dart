import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/plan_exercise_editor.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/add_row.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_load_error.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:gym_force/shared/ui/settings/settings_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of a training plan: its muscle groups and its exercises
/// in their order, one of them open for editing.
///
/// Shows only the header while the [plan] is being read, and a way to try
/// again when it [failed].
class TrainingPlanLayout extends StatelessWidget {
  const TrainingPlanLayout({
    super.key,
    required this.title,
    required this.plan,
    this.failed = false,
    required this.openExerciseId,
    required this.addedExerciseId,
    required this.onFocusChanged,
    required this.onExerciseToggled,
    required this.onExerciseChanged,
    required this.onExerciseMoved,
    required this.onExerciseRemoved,
    required this.onExerciseAdded,
    required this.onPhotosAdded,
    required this.onPhotoReplaced,
    required this.onRetry,
    required this.onBack,
  });

  /// The plan's name, shown also before the plan is read.
  final String title;
  final TrainingPlan? plan;
  final bool failed;

  /// The exercise whose fields are shown; null when none is.
  final String? openExerciseId;

  /// The exercise just added, whose name gets the cursor.
  final String? addedExerciseId;
  final ValueChanged<String> onFocusChanged;

  /// Called with the id of the exercise tapped.
  final ValueChanged<String> onExerciseToggled;

  /// Called with the exercise's id and the change to make.
  final void Function(
    String exerciseId,
    PlanExercise Function(PlanExercise exercise) change,
  )
  onExerciseChanged;

  /// Called with the exercise's id and -1 to move it up or 1 to move it down.
  final void Function(String exerciseId, int by) onExerciseMoved;

  /// Called with the exercise to remove; asking first is up to the caller.
  final ValueChanged<PlanExercise> onExerciseRemoved;
  final VoidCallback onExerciseAdded;

  /// Called with the exercise to pick photos for.
  final ValueChanged<PlanExercise> onPhotosAdded;

  /// Called with the exercise's id and the id of the photo to swap.
  final void Function(String exerciseId, String photoId) onPhotoReplaced;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final plan = this.plan;

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 4, bottom: 32),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ScreenHeader(title: title, onBack: onBack),
                if (plan != null)
                  ..._planGroups(context.l10n, plan)
                else if (failed)
                  SettingsLoadError(onRetry: onRetry),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _planGroups(AppLocalizations l10n, TrainingPlan plan) {
    final exercises = plan.exercises;

    return [
      SettingsGroup(
        children: [
          SettingsRow(
            label: l10n.settingPlanFocus,
            child: SizedBox(
              width: 176,
              child: SettingsTextField(
                label: l10n.settingPlanFocus,
                value: plan.focus,
                placeholder: l10n.settingPlanFocusHint,
                onChanged: onFocusChanged,
              ),
            ),
          ),
        ],
      ),
      SettingsGroup(
        title: l10n.settingPlanExercises,
        note: l10n.settingPlanExerciseOrder,
        children: [
          for (final (index, exercise) in exercises.indexed)
            PlanExerciseEditor(
              key: ValueKey(exercise.id),
              exercise: exercise,
              number: index + 1,
              open: exercise.id == openExerciseId,
              focusName: exercise.id == addedExerciseId,
              onToggled: () => onExerciseToggled(exercise.id),
              onChanged: (change) => onExerciseChanged(exercise.id, change),
              onMovedUp: index > 0
                  ? () => onExerciseMoved(exercise.id, -1)
                  : null,
              onMovedDown: index < exercises.length - 1
                  ? () => onExerciseMoved(exercise.id, 1)
                  : null,
              onRemoved: () => onExerciseRemoved(exercise),
              onPhotosAdded: () => onPhotosAdded(exercise),
              onPhotoReplaced: (photoId) =>
                  onPhotoReplaced(exercise.id, photoId),
            ),
          AddRow(label: l10n.settingPlanExerciseAdd, onTap: onExerciseAdded),
        ],
      ),
    ];
  }
}
