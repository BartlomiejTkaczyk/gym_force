import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/training_session.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/features/training/presentation/providers/session_plans_provider.dart';
import 'package:health_force_mockup/features/training/presentation/screens/layouts/training_choice/training_choice_layout.dart';
import 'package:health_force_mockup/features/training/presentation/screens/layouts/training_session/training_session_layout.dart';
import 'package:health_force_mockup/features/training/presentation/screens/widgets/finish_dialog.dart';
import 'package:health_force_mockup/features/training/presentation/view_models/training_session_view_model.dart';
import 'package:health_force_mockup/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/shared/ui/screen_header.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The training screen, opened by "Rozpocznij trening" and "Wznów
/// trening". First it asks which plan it is, A or B; then it shows the
/// training. "Zakończ trening" ends the training: asked first while sets
/// are left, it sets the training done and leaves. Every change is stored
/// at once.
///
/// [onBack] leaves the screen with the training going on; [onFinished]
/// leaves it once the training is done.
class TrainingSessionScreen extends HookConsumerWidget {
  const TrainingSessionScreen({
    super.key,
    required this.date,
    required this.onBack,
    required this.onFinished,
  });

  /// The day of the training shown. It stays the same past midnight, so a
  /// training going on then is still there and still ends on its own day.
  final DateTime date;

  final VoidCallback onBack;
  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Read here so it is there to store the end of the training.
    final week = weekPlanViewModelProvider(WeekPlan.startOf(date));
    ref.watch(week);
    final sessionProvider = trainingSessionViewModelProvider(date);
    final session = ref.watch(sessionProvider);
    final viewModel = ref.read(sessionProvider.notifier);
    final now = _useNow(ticking: _isResting(session.value));

    /// Waits for [change] to be stored and says so when it was not.
    Future<bool> store(Future<Result<void>> change) async {
      final result = await change;
      if (result is Err<void> && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
      }
      return result is Ok<void>;
    }

    Future<void> finish(TrainingSession session) async {
      final left = session.setsLeft;
      if (left > 0 && !await showFinishDialog(context, setsLeft: left)) {
        return;
      }
      final done = await store(
        ref
            .read(week.notifier)
            .setStatus(date.weekday, WeekTrainingStatus.done),
      );
      if (done && context.mounted) onFinished();
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: switch (session) {
        AsyncData(value: null) => switch (ref.watch(
          sessionPlansProvider(date),
        )) {
          AsyncData(value: final plans) => TrainingChoiceLayout(
            plans: plans,
            today: date,
            onChosen: (plan) => store(viewModel.choose(plan)),
            onBack: onBack,
          ),
          AsyncError() => _Failed(onBack: onBack),
          _ => const AppBackground(),
        },
        AsyncData(value: final session?) => TrainingSessionLayout(
          session: session,
          now: now,
          onBack: onBack,
          onFinish: () => finish(session),
          onExerciseOpened: (id) => store(viewModel.open(id)),
          onSetSaved: (exerciseId, index, result) => store(
            viewModel.saveSet(
              exerciseId,
              index,
              weightKg: result.weightKg,
              reps: result.reps,
            ),
          ),
          onRated: (exerciseId, index, rating) =>
              store(viewModel.rate(exerciseId, index, rating)),
          onRestChanged: (exerciseId, index, seconds) =>
              store(viewModel.changeRest(exerciseId, index, seconds)),
          onRestSkipped: (exerciseId, index) =>
              store(viewModel.skipRest(exerciseId, index)),
        ),
        AsyncError() => _Failed(onBack: onBack),
        _ => const AppBackground(),
      },
    );
  }

  /// Whether a rest of the open exercise is going on.
  static bool _isResting(TrainingSession? session) {
    final exercise = session?.openExercise;
    if (session == null || exercise == null) return false;
    return session.logOf(exercise).restingAfter(DateTime.now()) != null;
  }
}

/// Shown when the training could not be read.
class _Failed extends StatelessWidget {
  const _Failed({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const AppBackground(),
      SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              BackLink(onTap: onBack),
              const Text(
                'Nie udało się wczytać treningu.',
                style: TextStyle(fontSize: 15, color: AppColors.inkMuted),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

/// The current time, read again four times a second while [ticking], so a
/// rest counts down and ends on screen.
DateTime _useNow({required bool ticking}) {
  final tick = useState(0);
  useEffect(() {
    if (!ticking) return null;
    final timer = Timer.periodic(
      const Duration(milliseconds: 250),
      (_) => tick.value++,
    );
    return timer.cancel;
  }, [ticking]);
  return DateTime.now();
}
