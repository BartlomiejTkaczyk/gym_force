import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/entities/training_session.dart';
import 'package:gym_force/features/training/domain/enums/set_rating.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/exercise_gallery.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/exercise_tiles.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/history_card.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/how_to.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/manual_entry_dialog.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_bar.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/today_card.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// The training going on: the exercises as small tiles and the open
/// exercise: photos, how to do it, today's sets and rests, where the set to
/// do is entered and the rest counts down, and the last three times. Once
/// the exercise is done, a bar at the bottom shows the way on.
class TrainingSessionLayout extends HookWidget {
  const TrainingSessionLayout({
    super.key,
    required this.session,
    required this.now,
    required this.onBack,
    required this.onFinish,
    required this.onExerciseOpened,
    required this.onSetSaved,
    required this.onRated,
    required this.onRestChanged,
    required this.onRestSkipped,
  });

  final TrainingSession session;

  /// The moment the screen shows; rests are counted from it.
  final DateTime now;
  final VoidCallback onBack;

  /// Called on "Zakończ trening"; asking first is up to the caller.
  final VoidCallback onFinish;
  final ValueChanged<String> onExerciseOpened;

  /// Called with the id of the exercise, the index of the set in it and
  /// its result. The exercise is the one the result was entered for, also
  /// when another is open by then.
  final void Function(String exerciseId, int index, SetResult result)
  onSetSaved;
  final void Function(String exerciseId, int index, SetRating rating) onRated;

  /// Called with the id of the exercise, the index of the set the rest
  /// follows and the seconds to add, or to take away when below zero.
  final void Function(String exerciseId, int index, int seconds) onRestChanged;
  final void Function(String exerciseId, int index) onRestSkipped;

  @override
  Widget build(BuildContext context) {
    final scroll = useScrollController();
    final barHeight = useState(0.0);
    final exercise = session.openExercise;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final log = exercise == null ? null : session.logOf(exercise);
    final showBar = log != null && log.isFinished;

    void openNext(String exerciseId) {
      onExerciseOpened(exerciseId);
      if (!scroll.hasClients) return;
      if (reduceMotion) {
        scroll.jumpTo(0);
      } else {
        scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
        );
      }
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            controller: scroll,
            padding: EdgeInsets.only(
              top: 4,
              bottom: (showBar ? barHeight.value + 12 : 0) + bottomInset + 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(plan: session.plan, onBack: onBack, onFinish: onFinish),
                if (exercise == null)
                  _NoExercises(
                    planName: context.l10n.commonTrainingPlanName(
                      session.plan.letter,
                    ),
                  )
                else ...[
                  const SizedBox(height: 16),
                  ExerciseTiles(session: session, onOpened: onExerciseOpened),
                  const SizedBox(height: 12),
                  KeyedSubtree(
                    key: ValueKey(exercise.id),
                    child: _OpenExercise(
                      exercise: exercise,
                      number: session.openIndex + 1,
                      count: session.plan.exercises.length,
                      log: log!,
                      now: now,
                      startOf: (index) => session.startOf(exercise, index),
                      onSetSaved: (index, result) =>
                          onSetSaved(exercise.id, index, result),
                      onRated: (index, rating) =>
                          onRated(exercise.id, index, rating),
                      onRestChanged: (index, seconds) =>
                          onRestChanged(exercise.id, index, seconds),
                      onRestSkipped: (index) =>
                          onRestSkipped(exercise.id, index),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (showBar)
          Positioned(
            left: 12,
            right: 12,
            bottom: 12 + bottomInset,
            child: _HeightReporter(
              onHeight: (height) {
                if (context.mounted) barHeight.value = height;
              },
              child: _Bar(
                session: session,
                onNext: openNext,
                onFinish: onFinish,
              ),
            ),
          ),
      ],
    );
  }
}

/// "Wróć" and "Zakończ trening", then which plan it is.
class _Header extends StatelessWidget {
  const _Header({
    required this.plan,
    required this.onBack,
    required this.onFinish,
  });

  final SessionPlan plan;
  final VoidCallback onBack;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8,
          children: [
            BackLink(onTap: onBack),
            Flexible(
              child: Semantics(
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onFinish,
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 44),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      context.l10n.trainingSessionFinish,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.brand600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (plan.focus.isNotEmpty)
          Text(
            plan.focus,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.inkMuted,
            ),
          ),
        Semantics(
          header: true,
          child: Text(
            context.l10n.commonTrainingPlanName(plan.letter),
            style: const TextStyle(
              fontSize: 28,
              height: 1.25,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.7,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    ),
  );
}

/// The open exercise and its cards, one under another.
class _OpenExercise extends StatelessWidget {
  const _OpenExercise({
    required this.exercise,
    required this.number,
    required this.count,
    required this.log,
    required this.now,
    required this.startOf,
    required this.onSetSaved,
    required this.onRated,
    required this.onRestChanged,
    required this.onRestSkipped,
  });

  final SessionExercise exercise;
  final int number;
  final int count;
  final ExerciseLog log;
  final DateTime now;
  final SetResult Function(int index) startOf;
  final void Function(int index, SetResult result) onSetSaved;
  final void Function(int index, SetRating rating) onRated;
  final void Function(int index, int seconds) onRestChanged;
  final ValueChanged<int> onRestSkipped;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExerciseGallery(
                name: exercise.name,
                photos: exercise.photos,
                videoUrl: exercise.videoUrl,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      context.l10n.trainingSessionExerciseOf(number, count),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Semantics(
                      header: true,
                      child: Text(
                        exercise.name,
                        style: const TextStyle(
                          fontSize: 20,
                          height: 1.25,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.4,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.trainingSessionSetTarget(
                        exercise.sets,
                        exercise.reps,
                      ),
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    if (exercise.steps.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      HowTo(steps: exercise.steps),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        TodayCard(
          exercise: exercise,
          log: log,
          now: now,
          startOf: startOf,
          onSetSaved: onSetSaved,
          onRated: onRated,
          onRestChanged: onRestChanged,
          onRestSkipped: onRestSkipped,
        ),
        if (exercise.history.isNotEmpty) HistoryCard(history: exercise.history),
      ],
    ),
  );
}

/// The bar's panel once the exercise is done: on to the next exercise, or
/// the end of the training.
class _Bar extends StatelessWidget {
  const _Bar({
    required this.session,
    required this.onNext,
    required this.onFinish,
  });

  final TrainingSession session;

  /// Called with the id of the exercise to go on to.
  final ValueChanged<String> onNext;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final next = session.nextExercise;
    return SessionBar(
      panelKey: const ValueKey('done'),
      child: DonePanel(
        next: next,
        onNext: () => onNext(next!.id),
        onFinished: onFinish,
      ),
    );
  }
}

/// Shown instead of the exercises when the plan has none.
class _NoExercises extends StatelessWidget {
  const _NoExercises({required this.planName});

  final String planName;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
    child: CustomPaint(
      foregroundPainter: const _DashedBorderPainter(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: const BoxDecoration(
          color: Color(0x59FFFFFF),
          borderRadius: BorderRadius.all(Radius.circular(28)),
        ),
        child: Text(
          context.l10n.trainingSessionEmpty(planName),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: AppColors.inkMuted),
        ),
      ),
    ),
  );
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          const Radius.circular(27),
        ),
      );
    final dashes = Path();
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += 10) {
        dashes.addPath(metric.extractPath(at, at + 6), Offset.zero);
      }
    }
    canvas.drawPath(
      dashes,
      Paint()
        ..color = AppColors.ink.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) => false;
}

/// Tells [onHeight] the height of [child] after each layout that changes
/// it, so the page can leave room for the bar.
class _HeightReporter extends SingleChildRenderObjectWidget {
  const _HeightReporter({required this.onHeight, required super.child});

  final ValueChanged<double> onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderHeightReporter(onHeight);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderHeightReporter renderObject,
  ) => renderObject.onHeight = onHeight;
}

class _RenderHeightReporter extends RenderProxyBox {
  _RenderHeightReporter(this.onHeight);

  ValueChanged<double> onHeight;
  double? _reported;

  @override
  void performLayout() {
    super.performLayout();
    final height = size.height;
    if (height == _reported) return;
    _reported = height;
    // Not during layout: the page is rebuilt with the new room.
    WidgetsBinding.instance.addPostFrameCallback((_) => onHeight(height));
  }
}
