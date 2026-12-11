import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:health_force_mockup/features/sleep/presentation/formatters/sleep_formats.dart';
import 'package:health_force_mockup/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/common/nights_load_error.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/recent_nights_tile/night_range_chart.dart';
import 'package:health_force_mockup/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';
import 'package:health_force_mockup/shared/ui/formatters/weekday_names.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';

/// The last nights on the clock: a column from falling asleep to waking up
/// for each, so both how long and how regularly the user slept show. The
/// average and the goal are in the header, each night's share of the goal in
/// its tooltip.
class RecentNightsTile extends ConsumerWidget {
  const RecentNightsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nights = ref.watch(nightViewModelProvider);
    final targets = ref.watch(sleepTargetsProvider);
    return switch ((nights.value, targets.value)) {
      (final nights?, final targets?) => _Chart(nights.ended, targets),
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

/// The header and the chart of [nights].
class _Chart extends StatelessWidget {
  const _Chart(this.nights, this.targets);

  final List<Night> nights;
  final SleepTargets targets;

  @override
  Widget build(BuildContext context) {
    final columns = [
      for (final night in nights)
        if (night.wokeAt case final wokeAt?)
          _column(
            asleepAt: night.asleepAt(targets.latency, end: wokeAt),
            wokeAt: wokeAt,
            goalMinutes: targets.goalMinutes,
          ),
    ];
    if (columns.isEmpty) return const SizedBox.shrink();
    columns.last = columns.last.accented();

    final count = columns.length;
    final average =
        (columns.fold(0, (sum, column) => sum + column.minutes) / count).round();
    // From the full hour half an hour before the earliest falling asleep to
    // the one half an hour after the latest waking up; a line every 2 hours.
    final earliest = columns.map((column) => column.from).reduce((a, b) => a < b ? a : b);
    final latest = columns.map((column) => column.to).reduce((a, b) => a > b ? a : b);
    final top = ((earliest - 30) / 60).floor() * 60;
    final bottom = ((latest + 30) / 60).ceil() * 60;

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
                  'Ostatnie $count ${plural(count, 'noc', 'noce', 'nocy')}',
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
                'średnio ${formatDuration(average)} · '
                'cel ${formatDuration(targets.goalMinutes)}',
                style: const TextStyle(fontSize: 12, height: 1.5, color: AppColors.inkMuted),
              ),
            ],
          ),
          const SizedBox(height: 16),
          NightRangeChart(
            label: 'Godziny snu w ostatnich nocach',
            columns: columns,
            top: top,
            bottom: bottom,
          ),
        ],
      ),
    );
  }

  NightColumn _column({
    required DateTime asleepAt,
    required DateTime wokeAt,
    required int goalMinutes,
  }) {
    final minutes = wokeAt.difference(asleepAt).inMinutes;
    final from = _sinceNoon(asleepAt);
    final weekday = wokeAt.weekday;
    final dayBefore = weekday == DateTime.monday ? DateTime.sunday : weekday - 1;
    return NightColumn(
      label: WeekdayNames.short(weekday),
      title:
          'noc ${WeekdayNames.abbreviated(dayBefore)} → '
          '${WeekdayNames.abbreviated(weekday)}',
      value: formatDuration(minutes),
      detail:
          '${formatClock(asleepAt)}–${formatClock(wokeAt)} · '
          '${(minutes / goalMinutes * 100).round()}% celu',
      minutes: minutes,
      from: from,
      to: from + minutes,
    );
  }

  /// A time of day as minutes since noon, so a night runs on without jumping
  /// at midnight: 23:30 is 690.
  static int _sinceNoon(DateTime at) => (at.hour * 60 + at.minute + 720) % 1440;
}
