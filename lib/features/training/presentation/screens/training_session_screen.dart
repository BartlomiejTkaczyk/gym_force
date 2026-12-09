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
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The training screen, opened by "Rozpocznij trening" and "Wznów
/// trening". First it asks which plan it is, A or B; then it shows the
/// training. "Zakończ trening" ends today's training: asked first while
/// sets are left, it sets the training done and leaves.
///
/// [onBack] leaves the screen with the training going on; [onFinished]
/// leaves it once the training is done.
class TrainingSessionScreen extends HookConsumerWidget {
  const TrainingSessionScreen({
    super.key,
    required this.onBack,
    required this.onFinished,
  });

  final VoidCallback onBack;
  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    // Read here so it is there to store the end of the training.
    final week = weekPlanViewModelProvider(WeekPlan.startOf(today));
    ref.watch(week);
    final session = ref.watch(trainingSessionViewModelProvider);
    final viewModel = ref.read(trainingSessionViewModelProvider.notifier);
    final now = _useNow(ticking: _isResting(session));

    Future<void> finish(TrainingSession session) async {
      final left = session.setsLeft;
      if (left > 0 && !await showFinishDialog(context, setsLeft: left)) {
        return;
      }
      final result = await ref
          .read(week.notifier)
          .setStatus(today.weekday, WeekTrainingStatus.done);
      if (!context.mounted) return;
      if (result is Err<void>) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
        return;
      }
      viewModel.close();
      onFinished();
    }

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: switch (session) {
        null => TrainingChoiceLayout(
          plans: ref.watch(sessionPlansProvider),
          today: today,
          onChosen: viewModel.choose,
          onBack: onBack,
        ),
        final session => TrainingSessionLayout(
          session: session,
          now: now,
          onBack: onBack,
          onFinish: () => finish(session),
          onExerciseOpened: viewModel.open,
          onSetSaved: (index, result) => viewModel.saveSet(
            index,
            weightKg: result.weightKg,
            reps: result.reps,
          ),
          onRated: viewModel.rate,
          onRestChanged: viewModel.changeRest,
          onRestSkipped: viewModel.skipRest,
        ),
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
