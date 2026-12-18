import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/entities/training_session.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/photo_placeholder.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_photo_image.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// "Ćwiczenia": the exercises of the training side by side, each with its
/// first photo and its sets done; a finished one has a tick. A tap opens the exercise. The
/// open one slides into view when it changes.
class ExerciseTiles extends HookWidget {
  const ExerciseTiles({
    super.key,
    required this.session,
    required this.onOpened,
  });

  final TrainingSession session;

  /// Called with the id of the exercise tapped.
  final ValueChanged<String> onOpened;

  static const _width = 96.0;
  static const _gap = 8.0;
  static const _side = 20.0;

  @override
  Widget build(BuildContext context) {
    final list = useScrollController();
    final open = session.openIndex;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    useEffect(() {
      // After layout, so it works on opening too.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!list.hasClients) return;
        final left = _side + open * (_width + _gap);
        final position = list.position;
        final hidden =
            left - _side < position.pixels ||
            left + _width > position.pixels + position.viewportDimension;
        if (!hidden) return;
        final target = (left - _side).clamp(0.0, position.maxScrollExtent);
        if (reduceMotion) {
          list.jumpTo(target);
        } else {
          list.animateTo(
            target,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
          );
        }
      });
      return null;
    }, [open]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: _side),
          child: Semantics(
            header: true,
            child: Text(
              context.l10n.commonExercises,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
                color: AppColors.ink,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          controller: list,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: _side, vertical: 4),
          // The tiles as high as the highest, which grows with the text.
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _gap,
              children: [
                for (final (index, exercise) in session.plan.exercises.indexed)
                  _ExerciseTile(
                    number: index + 1,
                    exercise: exercise,
                    log: session.logOf(exercise),
                    current: index == open,
                    onTap: () => onOpened(exercise.id),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  const _ExerciseTile({
    required this.number,
    required this.exercise,
    required this.log,
    required this.current,
    required this.onTap,
  });

  final int number;
  final SessionExercise exercise;
  final ExerciseLog log;
  final bool current;
  final VoidCallback onTap;

  static const _radius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final finished = log.isFinished;

    return Semantics(
      button: true,
      selected: current,
      label: [
        context.l10n.trainingSessionExerciseName(number, exercise.name),
        context.l10n.trainingSessionSetsCompleted(log.doneCount, exercise.sets),
        if (finished) context.l10n.trainingSessionCompletedLabel,
      ].join(', '),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: ExerciseTiles._width,
          foregroundDecoration: BoxDecoration(
            borderRadius: _radius,
            border: current
                ? Border.all(color: AppColors.night900, width: 2)
                : Border.all(color: const Color(0x1A292B26)),
          ),
          decoration: BoxDecoration(
            color: current ? const Color(0xFFFFFFFF) : const Color(0x8CFFFFFF),
            borderRadius: _radius,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 64,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    SessionPhotoImage(
                      photoId: exercise.photos.firstOrNull?.id,
                      width: ExerciseTiles._width,
                      placeholder: const PhotoPlaceholder(iconSize: 18),
                    ),
                    if (finished)
                      const Positioned(
                        top: 6,
                        right: 6,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFFF),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: SessionColors.doneDark,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                child: Text(
                  context.l10n.trainingSessionExerciseName(
                    number,
                    exercise.name,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                child: Text(
                  context.l10n.trainingSessionExerciseProgress(
                    log.doneCount,
                    exercise.sets,
                  ),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkMuted,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
