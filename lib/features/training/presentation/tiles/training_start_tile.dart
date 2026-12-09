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
/// training. While the training is on it says since when, with "Wznów
/// trening" and "Anuluj"; once it is done, when it ended and how long it
/// took, with "Cofnij".
class TrainingStartTile extends ConsumerWidget {
  const TrainingStartTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final week = weekPlanViewModelProvider(WeekPlan.startOf(today));
    final training = ref.watch(week).trainingOn(today.weekday);

    void setPlanned() => ref
        .read(week.notifier)
        .setStatus(today.weekday, WeekTrainingStatus.planned);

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
              // The training screen it goes back to is not there yet.
              WeekTrainingStatus.active => [
                Expanded(
                  child: _StartButton(label: 'Wznów trening', onPressed: () {}),
                ),
                _StartButton(
                  label: 'Anuluj',
                  primary: false,
                  onPressed: setPlanned,
                ),
              ],
              WeekTrainingStatus.done => [
                _StartButton(
                  label: 'Cofnij',
                  primary: false,
                  onPressed: setPlanned,
                ),
              ],
              _ => [
                Expanded(
                  child: _StartButton(
                    label: 'Rozpocznij trening',
                    onPressed: training == null
                        ? null
                        : () => ref.read(week.notifier).start(today.weekday),
                  ),
                ),
              ],
            },
          ),
        ],
      ),
    );
  }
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
                side: const BorderSide(color: Color(0x1A141833)),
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
