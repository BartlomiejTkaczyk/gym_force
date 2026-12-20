import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/features/setting/presentation/formatters/training_plan_format.dart';
import 'package:gym_force/features/setting/presentation/screens/widgets/exercise_photos_field.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/settings/number_stepper.dart';
import 'package:gym_force/shared/ui/settings/settings_text_area.dart';
import 'package:gym_force/shared/ui/settings/settings_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// One exercise of a plan: a row with its number, name, sets and
/// repetitions. Tapped, it opens the fields to edit it.
class PlanExerciseEditor extends StatelessWidget {
  const PlanExerciseEditor({
    super.key,
    required this.exercise,
    required this.number,
    required this.open,
    this.focusName = false,
    required this.onToggled,
    required this.onChanged,
    required this.onMovedUp,
    required this.onMovedDown,
    required this.onRemoved,
    required this.onPhotosAdded,
    required this.onPhotoReplaced,
  });

  final PlanExercise exercise;

  /// The place in the plan, from 1.
  final int number;
  final bool open;

  /// Puts the cursor in the name, e.g. for an exercise just added.
  final bool focusName;
  final VoidCallback onToggled;

  /// Called with the change to make, e.g. `(exercise) => exercise.withSets(4)`.
  final ValueChanged<PlanExercise Function(PlanExercise exercise)> onChanged;

  /// Null for the first exercise.
  final VoidCallback? onMovedUp;

  /// Null for the last exercise.
  final VoidCallback? onMovedDown;
  final VoidCallback onRemoved;

  /// Called to pick photos to add; the exercise has room for one at least.
  final VoidCallback onPhotosAdded;

  /// Called with the id of the photo to swap for another.
  final ValueChanged<String> onPhotoReplaced;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Header(exercise: exercise, number: number, open: open, onTap: onToggled),
      if (open)
        ColoredBox(
          color: const Color(0x59FFFFFF),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: _Fields(
              exercise: exercise,
              focusName: focusName,
              onChanged: onChanged,
              onMovedUp: onMovedUp,
              onMovedDown: onMovedDown,
              onRemoved: onRemoved,
              onPhotosAdded: onPhotosAdded,
              onPhotoReplaced: onPhotoReplaced,
            ),
          ),
        ),
    ],
  );
}

class _Header extends StatelessWidget {
  const _Header({
    required this.exercise,
    required this.number,
    required this.open,
    required this.onTap,
  });

  final PlanExercise exercise;
  final int number;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final name = exercise.name.trim();
    final hasHowTo = exercise.steps.isNotEmpty;
    final hasVideo = exercise.videoUrl != null;

    return Semantics(
      button: true,
      expanded: open,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              spacing: 12,
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0x12292B26),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$number',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name.isEmpty
                            ? context.l10n.settingPlanExerciseUnnamed
                            : name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.ink,
                        ),
                      ),
                      Semantics(
                        label: [
                          formatSetsAndReps(exercise, context.l10n),
                          if (hasHowTo)
                            context.l10n.settingPlanExerciseHasInstructions,
                          if (hasVideo)
                            context.l10n.settingPlanExerciseHasVideo,
                        ].join(', '),
                        excludeSemantics: true,
                        child: Row(
                          spacing: 6,
                          children: [
                            Text(
                              formatSetsAndReps(exercise, context.l10n),
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.inkMuted,
                              ),
                            ),
                            if (hasHowTo)
                              const Icon(
                                Icons.menu_book_outlined,
                                size: 13,
                                color: AppColors.inkMuted,
                              ),
                            if (hasVideo)
                              const Icon(
                                Icons.play_arrow_rounded,
                                size: 15,
                                color: AppColors.inkMuted,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedRotation(
                  turns: open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: const Icon(
                    Icons.expand_more,
                    size: 20,
                    color: AppColors.inkSubtle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Fields extends StatelessWidget {
  const _Fields({
    required this.exercise,
    required this.focusName,
    required this.onChanged,
    required this.onMovedUp,
    required this.onMovedDown,
    required this.onRemoved,
    required this.onPhotosAdded,
    required this.onPhotoReplaced,
  });

  final PlanExercise exercise;
  final bool focusName;
  final ValueChanged<PlanExercise Function(PlanExercise exercise)> onChanged;
  final VoidCallback? onMovedUp;
  final VoidCallback? onMovedDown;
  final VoidCallback onRemoved;
  final VoidCallback onPhotosAdded;
  final ValueChanged<String> onPhotoReplaced;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 12,
    children: [
      _Labeled(
        label: context.l10n.settingName,
        child: SettingsTextField(
          label: context.l10n.settingPlanExerciseName,
          value: exercise.name,
          placeholder: context.l10n.settingPlanExerciseName,
          autofocus: focusName,
          onChanged: (name) => onChanged((e) => e.withName(name)),
        ),
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 12,
        children: [
          _Labeled(
            label: context.l10n.settingPlanSets,
            child: NumberStepper(
              label: context.l10n.settingPlanSets,
              value: exercise.sets,
              range: PlanExercise.setsRange,
              format: (sets) => '$sets',
              onChanged: (sets) => onChanged((e) => e.withSets(sets)),
            ),
          ),
          Expanded(
            child: _Labeled(
              label: context.l10n.commonReps,
              child: SettingsTextField(
                label: context.l10n.settingPlanRepsPerSet,
                value: exercise.reps,
                placeholder: context.l10n.settingPlanRepsHint,
                onChanged: (reps) => onChanged((e) => e.withReps(reps)),
              ),
            ),
          ),
        ],
      ),
      _Labeled(
        label: context.l10n.settingPlanRest,
        child: NumberStepper(
          label: context.l10n.settingPlanRest,
          value: exercise.restSeconds,
          range: PlanExercise.restRange,
          format: (seconds) => formatTimer(seconds, context.l10n.localeName),
          onChanged: (seconds) => onChanged((e) => e.withRest(seconds)),
        ),
      ),
      ExercisePhotosField(
        exerciseName: exercise.name.trim().isEmpty
            ? context.l10n.settingPlanExerciseUnnamed
            : exercise.name,
        photos: exercise.photos,
        onAdded: onPhotosAdded,
        onReplaced: onPhotoReplaced,
        onCaptionChanged: (photoId, caption) =>
            onChanged((e) => e.withPhotoCaption(photoId, caption)),
        onRemoved: (photoId) => onChanged((e) => e.withPhotoRemoved(photoId)),
      ),
      _Labeled(
        label: context.l10n.settingPlanInstructionsLabel,
        child: SettingsTextArea(
          label: context.l10n.commonExerciseInstructions,
          value: exercise.howTo,
          placeholder: context.l10n.settingPlanInstructionsHint,
          onChanged: (howTo) => onChanged((e) => e.withHowTo(howTo)),
        ),
      ),
      _Labeled(
        label: context.l10n.settingPlanVideo,
        child: SettingsTextField(
          label: context.l10n.settingPlanVideoLink,
          value: exercise.videoUrl ?? '',
          placeholder: 'https://youtube.com/…',
          keyboardType: TextInputType.url,
          onChanged: (url) => onChanged((e) => e.withVideoUrl(url)),
        ),
      ),
      Row(
        spacing: 6,
        children: [
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _SmallButton(
                  icon: Icons.arrow_upward,
                  label: context.l10n.settingPlanMoveUp,
                  onTap: onMovedUp,
                ),
                _SmallButton(
                  icon: Icons.arrow_downward,
                  label: context.l10n.settingPlanMoveDown,
                  onTap: onMovedDown,
                ),
              ],
            ),
          ),
          _SmallButton(
            icon: Icons.delete_outline,
            label: context.l10n.commonRemove,
            danger: true,
            onTap: onRemoved,
          ),
        ],
      ),
    ],
  );
}

/// A field with its name above it.
class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});

  final String label;
  final Widget child;

  // Not stretched: in a row the width is not bounded.
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
    children: [
      ExcludeSemantics(
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.inkMuted,
          ),
        ),
      ),
      child,
    ],
  );
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({
    required this.icon,
    required this.label,
    this.danger = false,
    required this.onTap,
  });

  final IconData icon;
  final String label;

  /// Red text and no box.
  final bool danger;

  /// Null disables the button.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = danger ? AppColors.dangerInk : AppColors.ink;

    return Semantics(
      button: true,
      enabled: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null ? 0.3 : 1,
          child: Container(
            constraints: const BoxConstraints(minHeight: 40),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: danger
                ? null
                : BoxDecoration(
                    color: const Color(0xB3FFFFFF),
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                    border: Border.all(color: const Color(0x1A292B26)),
                  ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                Icon(icon, size: 16, color: color),
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
