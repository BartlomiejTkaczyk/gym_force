import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:gym_force/features/sleep/presentation/states/night_state.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/nights_load_error.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/type_night.dart';
import 'package:gym_force/features/sleep/presentation/tiles/recent_nights_tile/night_range_chart.dart';
import 'package:gym_force/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:gym_force/shared/ui/glass_card.dart';

/// The last seven nights on the clock: today and the six days before, each
/// with a column from falling asleep to waking up, so both how long and how
/// regularly the user slept show. A day without a night has an empty place.
/// The average and the goal are in the header.
///
/// A tap on a day opens the dialog to type its night in, or to correct it.
class RecentNightsTile extends ConsumerWidget {
  const RecentNightsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nights = ref.watch(nightViewModelProvider);
    final targets = ref.watch(sleepTargetsProvider);
    final today = ref.watch(todayProvider);
    return switch ((nights.value, targets.value)) {
      (final nights?, final targets?) => _Chart(
        days: [
          for (var back = NightState.recentCount - 1; back >= 0; back--)
            DateTime(today.year, today.month, today.day - back),
        ],
        nights: nights,
        targets: targets,
        onPick: (day) => typeNight(context, ref, day: day),
      ),
      _ when nights.hasError || targets.hasError => NightsLoadError(
        onRetry: () => ref
          ..invalidate(nightViewModelProvider)
          ..invalidate(sleepTargetsProvider),
      ),
      // The local database answers at once; until then nothing shows.
      _ => const SizedBox.shrink(),
    };
  }
}

/// The header and the chart of the nights of [days].
class _Chart extends StatelessWidget {
  const _Chart({
    required this.days,
    required this.nights,
    required this.targets,
    required this.onPick,
  });

  final List<DateTime> days;
  final NightState nights;
  final SleepTargets targets;
  final ValueChanged<DateTime> onPick;

  /// The scale without any night: from 21:00 to 9:00, in minutes since noon.
  static const _emptyTop = 9 * 60;
  static const _emptyBottom = 21 * 60;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final weekdays = WeekdayNames.of(context);
    final columns = [
      for (final day in days) _column(day, nights.endedOn(day), l10n, weekdays),
    ];
    final filled = [
      for (var i = 0; i < columns.length; i++)
        if (!columns[i].empty) i,
    ];
    if (filled.isNotEmpty) {
      final last = columns[filled.last];
      columns[filled.last] = NightColumn(
        label: last.label,
        spoken: last.spoken,
        from: last.from,
        to: last.to,
        accent: true,
      );
    }

    final count = days.length;
    final minutes = [for (final i in filled) columns[i].to! - columns[i].from!];
    final goal = l10n.sleepRecentNightsGoal(
      formatDurationMinutes(targets.goalMinutes, l10n),
    );
    // From the full hour half an hour before the earliest falling asleep to
    // the one half an hour after the latest waking up; a line every 2 hours.
    var top = _emptyTop;
    var bottom = _emptyBottom;
    if (filled.isNotEmpty) {
      final earliest = filled
          .map((i) => columns[i].from!)
          .reduce((a, b) => a < b ? a : b);
      final latest = filled
          .map((i) => columns[i].to!)
          .reduce((a, b) => a > b ? a : b);
      top = ((earliest - 30) / 60).floor() * 60;
      bottom = ((latest + 30) / 60).ceil() * 60;
    }

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: 8,
            children: [
              Expanded(
                child: Text(
                  l10n.sleepRecentNightsTitle(count),
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                minutes.isEmpty
                    ? goal
                    : '${l10n.sleepRecentNightsAverage(formatDurationMinutes((minutes.reduce((a, b) => a + b) / minutes.length).round(), l10n))} · $goal',
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: AppColors.inkMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          NightRangeChart(
            label: l10n.sleepRecentNightsChartLabel,
            columns: columns,
            top: top,
            bottom: bottom,
            onPick: (index) => onPick(days[index]),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.sleepRecentNightsHint,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }

  /// The column of [day], with its [night] if there is one.
  NightColumn _column(
    DateTime day,
    Night? night,
    AppLocalizations l10n,
    WeekdayNames weekdays,
  ) {
    final label = weekdays.short(day.weekday);
    final name = l10n.sleepNightTitle(nightName(day, weekdays));
    String spoken(String value) =>
        '${l10n.sleepRecentNightsColumn(name, value)} ${l10n.sleepTypeInHint}';
    final wokeAt = night?.wokeAt;
    if (night == null || wokeAt == null) {
      return NightColumn(label: label, spoken: spoken(l10n.sleepNoEntry));
    }
    final minutes = night.sleptMinutes(targets.latency, end: wokeAt);
    final from = _sinceNoon(night.asleepAt(targets.latency, end: wokeAt));
    return NightColumn(
      label: label,
      spoken: spoken(formatDurationMinutes(minutes, l10n)),
      from: from,
      to: from + minutes,
    );
  }

  /// A time of day as minutes since noon, so a night runs on without jumping
  /// at midnight: 23:30 is 690.
  static int _sinceNoon(DateTime at) => (at.hour * 60 + at.minute + 720) % 1440;
}
