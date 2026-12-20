import 'package:gym_force/features/kpi/domain/entities/training_progress.dart';
import 'package:gym_force/features/kpi/domain/values/calendar_day.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/providers/training_history_provider.dart';
import 'package:gym_force/features/kpi/presentation/tiles/training_progress_tile/progress_pebble.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/extra_glow.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Progres na treningach: a pebble per training on a line, oldest on the
/// left, the days between them written over the line. Green: better than
/// last time in enough exercises; red: in too few; black: a training
/// missed. The pebble carries the letter of its plan; an extra training
/// has a golden glow behind it.
class TrainingProgressTile extends ConsumerWidget {
  const TrainingProgressTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(trainingHistoryProvider);

    return TileCard(
      icon: Icons.show_chart,
      title: context.l10n.kpiTrainingProgressTitle,
      note: context.l10n.kpiTrainingProgressLegend(
        TrainingProgress.progressPercent,
      ),
      child: switch (history) {
        AsyncData(:final value) => _Strip(trainingProgressOf(value.trainings)),
        AsyncError() => Text(
          context.l10n.kpiTrainingProgressLoadFailed,
          style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        _ => const SizedBox(height: _Strip.height),
      },
    );
  }
}

/// The pebbles on their line. Wider than the card, it scrolls sideways and
/// starts at the newest training, on the right.
class _Strip extends StatelessWidget {
  const _Strip(this.trainings);

  final List<TrainingProgress> trainings;

  static const _pebble = 28.0;

  /// The golden glow behind the pebble of an extra training.
  static const _glow = 50.0;
  static const _edge = 22.0;

  /// Room above the pebbles for the day counts.
  static const _top = 26.0;
  static const height = _top + _pebble + 30;

  /// The padding of the card around the Tile: the strip runs over it, from
  /// edge to edge of the card.
  static const _cardPadding = 16.0;

  static double _gapFor(int days) => 34.0 + days * 12;

  static ProgressPebbleLook _lookOf(TrainingProgressKind kind) =>
      switch (kind) {
        TrainingProgressKind.progress ||
        TrainingProgressKind.first => ProgressPebbleLook.done,
        TrainingProgressKind.noProgress => ProgressPebbleLook.missed,
        TrainingProgressKind.skipped => ProgressPebbleLook.skipped,
      };

  /// What a pebble says, e.g. "16 lis, Trening A: progres – lepiej w 4 z 5
  /// ćwiczeń", or "17 gru, Trening A, ekstra: …" for an extra training.
  static String _describe(TrainingProgress entry, AppLocalizations l10n) {
    final day = formatShortDate(entry.training.date, l10n.localeName);
    final status = switch (entry.kind) {
      TrainingProgressKind.skipped => l10n.kpiTrainingSkipped,
      TrainingProgressKind.first => l10n.kpiTrainingFirst,
      TrainingProgressKind.progress => l10n.kpiTrainingImproved(
        entry.better,
        entry.compared,
      ),
      TrainingProgressKind.noProgress => l10n.kpiTrainingNotImproved(
        entry.better,
        entry.compared,
      ),
    };
    final letter = _letterOf(entry);
    final plan = letter == null ? null : l10n.commonTrainingPlanName(letter);
    final label = switch ((plan, entry.training.isExtra)) {
      (null, false) => null,
      (null, true) => l10n.kpiTrainingExtra,
      (final plan?, false) => plan,
      (final plan?, true) => l10n.kpiTrainingExtraPlan(plan),
    };
    return label == null
        ? l10n.kpiTrainingProgressEntry(day, status)
        : l10n.kpiTrainingProgressEntryPlan(day, label, status);
  }

  /// The letter of the plan of a training with results; a missed one has
  /// none.
  static String? _letterOf(TrainingProgress entry) =>
      entry.kind == TrainingProgressKind.skipped
      ? null
      : entry.training.planId ?? entry.training.exercises.firstOrNull?.planId;

  @override
  Widget build(BuildContext context) {
    if (trainings.isEmpty) {
      return Text(
        context.l10n.kpiTrainingProgressEmpty,
        style: const TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
      );
    }
    final l10n = context.l10n;

    // Where the centre of each pebble goes.
    final centres = <double>[];
    var x = _edge + _pebble / 2;
    for (final (index, entry) in trainings.indexed) {
      if (index > 0) {
        x += _gapFor(
          trainings[index - 1].training.date.daysUntil(entry.training.date),
        );
      }
      centres.add(x);
    }
    final width = x + _pebble / 2 + _edge;
    const middle = _top + _pebble / 2;

    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.maxWidth + 2 * _cardPadding;
        return SizedBox(
          height: height,
          child: OverflowBox(
            minWidth: viewport,
            maxWidth: viewport,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              // Starts at the newest training, on the right.
              reverse: true,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: viewport),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: width,
                    height: height,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        for (var i = 1; i < trainings.length; i++) ...[
                          Positioned(
                            left: centres[i - 1] + _pebble / 2 + 2,
                            width: centres[i] - centres[i - 1] - _pebble - 4,
                            top: middle - 0.5,
                            height: 1,
                            child: const ColoredBox(color: Color(0x472D2E24)),
                          ),
                          Positioned(
                            left: centres[i - 1],
                            width: centres[i] - centres[i - 1],
                            top: middle - 17,
                            child: ExcludeSemantics(
                              child: Text(
                                l10n.settingKpiDays(
                                  trainings[i - 1].training.date.daysUntil(
                                    trainings[i].training.date,
                                  ),
                                ),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 10,
                                  height: 1.2,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                  color: Color(0x802D2E24),
                                ),
                              ),
                            ),
                          ),
                        ],
                        for (final (index, entry) in trainings.indexed)
                          Positioned(
                            left: centres[index] - 24,
                            width: 48,
                            top: _top,
                            child: Semantics(
                              label: _describe(entry, l10n),
                              excludeSemantics: true,
                              child: Tooltip(
                                message: _describe(entry, l10n),
                                triggerMode: TooltipTriggerMode.tap,
                                child: Column(
                                  spacing: 6,
                                  children: [
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        // Behind the pebble, without
                                        // taking room around it.
                                        if (entry.training.isExtra)
                                          const Positioned(
                                            left: (_pebble - _glow) / 2,
                                            top: (_pebble - _glow) / 2,
                                            child: ExtraGlow(size: _glow),
                                          ),
                                        ProgressPebble(
                                          look: _lookOf(entry.kind),
                                          letter: _letterOf(entry),
                                          icon: Icons.close,
                                          size: _pebble,
                                        ),
                                      ],
                                    ),
                                    Text(
                                      formatAxisDate(
                                        entry.training.date,
                                        l10n.localeName,
                                      ),
                                      maxLines: 1,
                                      softWrap: false,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        height: 1.2,
                                        fontFeatures: [
                                          FontFeature.tabularFigures(),
                                        ],
                                        color: AppColors.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
