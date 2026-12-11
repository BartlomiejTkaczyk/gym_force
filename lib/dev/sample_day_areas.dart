import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

/// An Area with made-up statuses and placeholder Tiles. It stands in for Sen
/// until that feature exists.
final sampleSleepArea = _sampleArea(
  id: 'sleep',
  name: 'Sen',
  icon: Icons.bedtime_outlined,
  todayStatus: DayAreaStatus.done,
  tiles: ['Noc', 'Ostatnie 7 nocy'],
);

/// How the earlier days ended; each Area starts at another place in the list.
const _pastStatuses = [
  DayAreaStatus.done,
  DayAreaStatus.missed,
  DayAreaStatus.done,
  DayAreaStatus.none,
  DayAreaStatus.missed,
];

DayArea _sampleArea({
  required String id,
  required String name,
  required IconData icon,
  required DayAreaStatus todayStatus,
  required List<String> tiles,
}) {
  final status = Provider.family<AsyncValue<DayAreaStatus>, DateTime>((
    ref,
    date,
  ) {
    final isToday = DateUtils.isSameDay(date, ref.watch(todayProvider));
    return AsyncData(
      isToday
          ? todayStatus
          : _pastStatuses[(date.day + id.length) % _pastStatuses.length],
    );
  });

  return DayArea(
    id: id,
    name: name,
    icon: icon,
    statusProvider: status.call,
    tilesBuilder: (ref) => [for (final title in tiles) _SampleTile(title)],
  );
}

class _SampleTile extends StatelessWidget {
  const _SampleTile(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Container(
    height: 140,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFFFFFEFA),
      borderRadius: const BorderRadius.all(Radius.circular(28)),
      border: Border.all(color: const Color(0xFFDEDFD6)),
    ),
    child: Text(
      'Tile: $title',
      style: const TextStyle(fontSize: 15, color: Color(0xFF66695F)),
    ),
  );
}
