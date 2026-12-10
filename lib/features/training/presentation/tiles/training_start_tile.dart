import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/time_format.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The start card: what is planned for today and the button that starts the
/// training and opens the training screen. While the training is on it says
/// since when, with "Wznów trening", which opens the screen again, and
/// "Anuluj"; once it is done, when it ended and how long it took, with
/// "Cofnij". A change is stored at once.
class TrainingStartTile extends ConsumerWidget {
  const TrainingStartTile({super.key, required this.onSessionOpened});

  /// Opens the training screen over Home, on the training of the date.
  final void Function(BuildContext context, DateTime date) onSessionOpened;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final week = weekPlanViewModelProvider(WeekPlan.startOf(today));

    /// Whether the change got stored.
    Future<bool> store(
      Future<Result<void>> Function(WeekPlanViewModel week) change,
    ) async {
      final result = await change(ref.read(week.notifier));
      if (result is Err && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
      }
      return result is Ok;
    }

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            spacing: 6,
            children: [
              Icon(Icons.fitness_center, size: 14, color: AppColors.inkMuted),
              Text(
                'Trening',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.inkMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Semantics(
            header: true,
            child: const Text(
              'Trening siłowy',
              style: TextStyle(
                fontSize: 17,
                height: 1.25,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.4,
                color: AppColors.ink,
              ),
            ),
          ),
          const SizedBox(height: 4),
          switch (ref.watch(week)) {
            AsyncData(:final value) => _TodayTraining(
              value.trainingOn(today.weekday),
              // A training still in the plan has none chosen, so the
              // screen starts with the choice of one. It opens once the
              // start is stored, as the chosen plan is kept with it.
              onStart: () async {
                if (await store((week) => week.start(today.weekday)) &&
                    context.mounted) {
                  onSessionOpened(context, today);
                }
              },
              onResume: () => onSessionOpened(context, today),
              // Back in the plan, it loses the sets saved in it.
              onSetPlanned: () => store(
                (week) =>
                    week.setStatus(today.weekday, WeekTrainingStatus.planned),
              ),
            ),
            AsyncError() => const Text(
              'Nie udało się wczytać treningu.',
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
            // About as high as the line and the button.
            _ => const SizedBox(height: 82),
          },
        ],
      ),
    );
  }
}

/// What stands with today's [training] and the buttons that go with it.
class _TodayTraining extends StatelessWidget {
  const _TodayTraining(
    this.training, {
    required this.onStart,
    required this.onResume,
    required this.onSetPlanned,
  });

  /// Null on a day without a training.
  final WeekTraining? training;
  final VoidCallback onStart;

  /// Called to go back to the training going on.
  final VoidCallback onResume;

  /// Called to put the training back in the plan.
  final VoidCallback onSetPlanned;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(
        liveRegion: true,
        child: Text(
          _detailOf(training),
          style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
      ),
      const SizedBox(height: 16),
      Row(
        spacing: 8,
        children: switch (training?.status) {
          WeekTrainingStatus.active => [
            Expanded(
              child: _StartButton(label: 'Wznów trening', onPressed: onResume),
            ),
            _StartButton(
              label: 'Anuluj',
              primary: false,
              onPressed: onSetPlanned,
            ),
          ],
          WeekTrainingStatus.done => [
            _StartButton(
              label: 'Cofnij',
              primary: false,
              onPressed: onSetPlanned,
            ),
          ],
          _ => [
            Expanded(
              child: _StartButton(
                label: 'Rozpocznij trening',
                onPressed: training == null ? null : onStart,
              ),
            ),
          ],
        },
      ),
    ],
  );
}

/// The line under the title: what stands with today's [training], or that
/// there is none.
String _detailOf(WeekTraining? training) {
  String timeOf(DateTime time) =>
      formatMinuteOfDay(time.hour * 60 + time.minute);

  return switch (training) {
    null => 'Dziś nie masz zaplanowanego treningu.',
    WeekTraining(status: WeekTrainingStatus.active, :final startedAt?) =>
      'Rozpoczęty o ${timeOf(startedAt)}',
    WeekTraining(
      status: WeekTrainingStatus.done,
      :final finishedAt?,
      :final duration,
    ) =>
      [
        'Ukończony o ${timeOf(finishedAt)}',
        if (duration != null) _formatDuration(duration),
      ].join(' · '),
    WeekTraining(status: WeekTrainingStatus.done) => 'Ukończony',
    WeekTraining(:final startMinuteOfDay?) =>
      'Zaplanowany na dziś o ${formatMinuteOfDay(startMinuteOfDay)}',
    _ => 'Zaplanowany na dziś',
  };
}

/// E.g. "45 min", "1 h" or "1 h 5 min"; a training always takes a minute at
/// least.
String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes < 1 ? 1 : duration.inMinutes;
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) return '$rest min';
  return rest == 0 ? '$hours h' : '$hours h $rest min';
}

/// A button of the card: the [primary] one dark, the other light with an
/// outline.
class _StartButton extends StatelessWidget {
  const _StartButton({
    required this.label,
    required this.onPressed,
    this.primary = true,
  });

  final String label;

  /// Null makes the button disabled.
  final VoidCallback? onPressed;
  final bool primary;

  static const _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: FilledButton(
      onPressed: onPressed,
      style: primary
          ? FilledButton.styleFrom(
              backgroundColor: AppColors.night900,
              disabledBackgroundColor: AppColors.night900.withValues(
                alpha: 0.4,
              ),
              foregroundColor: const Color(0xFFFFFFFF),
              disabledForegroundColor: const Color(0xFFFFFFFF),
              shape: _shape,
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            )
          : FilledButton.styleFrom(
              backgroundColor: const Color(0xB3FFFFFF),
              foregroundColor: AppColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shape: _shape.copyWith(
                side: const BorderSide(color: Color(0x1A292B26)),
              ),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
      child: Text(label),
    ),
  );
}
