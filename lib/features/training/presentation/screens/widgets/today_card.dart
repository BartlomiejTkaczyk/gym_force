import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/entities/training_session.dart';
import 'package:gym_force/features/training/domain/enums/set_rating.dart';
import 'package:gym_force/features/training/presentation/formatters/session_format.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/manual_entry_dialog.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/rating_picker.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/rest_panel.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_card_header.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/set_entry.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// "Dzisiaj": the exercise step by step, set, rest, set and so on, joined
/// by a line. The step going on is marked; a done set shows its result and
/// how it felt. Under the steps, in one place, the result of the set to do
/// is entered, or the rest going on counts down.
class TodayCard extends StatelessWidget {
  const TodayCard({
    super.key,
    required this.exercise,
    required this.log,
    required this.now,
    required this.startOf,
    required this.onSetSaved,
    required this.onRated,
    required this.onRestChanged,
    required this.onRestSkipped,
  });

  final SessionExercise exercise;
  final ExerciseLog log;

  /// The moment the screen shows.
  final DateTime now;

  /// Where the result of the set at an index starts on the wheels.
  final SetResult Function(int index) startOf;

  /// Called with the set's index and its result.
  final void Function(int index, SetResult result) onSetSaved;

  /// Called with the set's index and how it felt.
  final void Function(int index, SetRating rating) onRated;

  /// Called with the index of the set the rest follows and the seconds to
  /// add, or to take away when below zero.
  final void Function(int index, int seconds) onRestChanged;

  /// Called with the index of the set the rest follows.
  final ValueChanged<int> onRestSkipped;

  @override
  Widget build(BuildContext context) {
    final restingAfter = log.restingAfter(now);
    final nextSet = restingAfter == null ? log.nextSet : null;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SessionCardHeader(
            icon: Icons.checklist,
            title: context.l10n.trainingSessionToday,
            note: context.l10n.trainingSessionSetsCompleted(
              log.doneCount,
              log.sets.length,
            ),
          ),
          const SizedBox(height: 8),
          Stack(
            children: [
              // The line joining the steps.
              const Positioned(
                top: 20,
                bottom: 20,
                left: 11,
                child: SizedBox(
                  width: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0x1A292B26),
                      borderRadius: BorderRadius.all(Radius.circular(1)),
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, set) in log.sets.indexed) ...[
                    _SetStep(
                      number: index + 1,
                      set: set,
                      isNow: index == nextSet,
                      lastTime: exercise.history.firstOrNull?.sets
                          .elementAtOrNull(index),
                      onRated: (rating) => onRated(index, rating),
                    ),
                    if (index < log.rests.length)
                      _RestStep(
                        rest: log.rests[index],
                        now: now,
                        isNow: index == restingAfter,
                        plannedSeconds: exercise.restSeconds,
                      ),
                  ],
                ],
              ),
            ],
          ),
          AnimatedSize(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 250),
              child: switch ((restingAfter, nextSet)) {
                (final index?, _) => Padding(
                  key: ValueKey('rest $index'),
                  padding: const EdgeInsets.only(top: 12),
                  child: RestPanel(
                    rest: log.rests[index]!,
                    now: now,
                    nextNumber: index + 2,
                    onChanged: (seconds) => onRestChanged(index, seconds),
                    onSkipped: () => onRestSkipped(index),
                  ),
                ),
                (_, final index?) => Padding(
                  key: ValueKey('set $index'),
                  padding: const EdgeInsets.only(top: 12),
                  child: SetEntry(
                    number: index + 1,
                    count: log.sets.length,
                    start: startOf(index),
                    lastTime: exercise.lastTimeSet(index),
                    onSaved: (result) => onSetSaved(index, result),
                  ),
                ),
                _ => const SizedBox(width: double.infinity),
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// The light band behind the step going on.
const _nowBand = BoxDecoration(
  color: Color(0xB3FFFFFF),
  borderRadius: BorderRadius.all(Radius.circular(16)),
);

class _SetStep extends StatelessWidget {
  const _SetStep({
    required this.number,
    required this.set,
    required this.isNow,
    required this.lastTime,
    required this.onRated,
  });

  final int number;
  final LoggedSet set;
  final bool isNow;

  /// The same set last time; null when there was none.
  final PastSet? lastTime;
  final ValueChanged<SetRating> onRated;

  @override
  Widget build(BuildContext context) {
    final LoggedSet(:weightKg, :reps) = set;
    final lastTime = this.lastTime;
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.fromLTRB(32, 6, 6, 6),
      decoration: isNow ? _nowBand : null,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.centerStart,
        children: [
          // Centred on the line, which runs 12 pixels from the left.
          Positioned(
            left: -29,
            top: 0,
            bottom: 0,
            child: Center(
              child: _SetMark(done: set.isDone, isNow: isNow),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          context.l10n.trainingSessionSet(number),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.inkMuted,
                          ),
                        ),
                        if (isNow) const NowBadge(),
                      ],
                    ),
                    if (weightKg != null && reps != null)
                      Text(
                        '${formatWeight(weightKg, context.l10n.localeName)} kg × $reps',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      )
                    else if (lastTime != null)
                      Text(
                        context.l10n.trainingSessionPreviousResult(
                          formatResult(
                            lastTime.weightKg,
                            lastTime.reps,
                            context.l10n.localeName,
                          ),
                        ),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.inkSubtle,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                  ],
                ),
              ),
              if (set.isDone)
                RatingPicker(
                  setLabel: context.l10n.trainingSessionSet(number),
                  value: set.rating,
                  onChanged: onRated,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The circle of a set on the line: filled once done, ringed in brand
/// colour while it is next.
class _SetMark extends StatelessWidget {
  const _SetMark({required this.done, required this.isNow});

  final bool done;
  final bool isNow;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    width: 18,
    height: 18,
    decoration: BoxDecoration(
      color: done ? AppColors.night900 : const Color(0xFFFFFFFF),
      shape: BoxShape.circle,
      border: Border.all(
        width: 2,
        color: done
            ? AppColors.night900
            : isNow
            ? AppColors.brand600
            : const Color(0x33292B26),
      ),
    ),
  );
}

class _RestStep extends StatelessWidget {
  const _RestStep({
    required this.rest,
    required this.now,
    required this.isNow,
    required this.plannedSeconds,
  });

  /// Null until the set before it is done.
  final SetRest? rest;
  final DateTime now;
  final bool isNow;
  final int plannedSeconds;

  @override
  Widget build(BuildContext context) {
    final rest = this.rest;
    final done = rest != null && !isNow;
    final time = switch (rest) {
      final rest? when isNow => context.l10n.trainingRestTimeLeft(
        formatTimer(_left(rest).inSeconds, context.l10n.localeName),
      ),
      final rest? => formatTimer(
        rest.length.inSeconds,
        context.l10n.localeName,
      ),
      null => formatTimer(plannedSeconds, context.l10n.localeName),
    };

    return Container(
      constraints: const BoxConstraints(minHeight: 36),
      padding: const EdgeInsets.fromLTRB(32, 4, 12, 4),
      decoration: isNow ? _nowBand : null,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.centerStart,
        children: [
          Positioned(
            left: -32,
            top: 0,
            bottom: 0,
            child: Center(child: _RestMark(isNow: isNow)),
          ),
          DefaultTextStyle.merge(
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: isNow ? FontWeight.w500 : FontWeight.w400,
              color: isNow ? AppColors.ink : AppColors.inkMuted,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
            child: Row(
              spacing: 6,
              children: [
                Text(context.l10n.trainingRestTitle),
                if (isNow) const NowBadge(),
                const Spacer(),
                Text(time),
                if (done)
                  Semantics(
                    label: context.l10n.trainingRestCompleted,
                    child: const Icon(
                      Icons.check,
                      size: 14,
                      color: SessionColors.doneDark,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// What is left of [rest], rounded up to a whole second, as the bar
  /// shows it.
  Duration _left(SetRest rest) => Duration(
    seconds: (rest.endsAt.difference(now).inMilliseconds / 1000).ceil(),
  );
}

/// The timer on the line: brand coloured while the rest is going on.
class _RestMark extends StatelessWidget {
  const _RestMark({required this.isNow});

  final bool isNow;

  @override
  Widget build(BuildContext context) => Container(
    width: 24,
    height: 24,
    decoration: BoxDecoration(
      color: isNow ? AppColors.brand600 : const Color(0xFFFFFFFF),
      shape: BoxShape.circle,
      border: Border.all(
        color: isNow ? AppColors.brand600 : const Color(0x1A292B26),
      ),
    ),
    child: Icon(
      Icons.timer_outlined,
      size: 13,
      color: isNow ? const Color(0xFFFFFFFF) : AppColors.inkMuted,
    ),
  );
}
