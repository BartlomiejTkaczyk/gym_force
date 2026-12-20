import 'package:gym_force/features/sleep/presentation/providers/sleep_status_provider.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_tile.dart';
import 'package:gym_force/features/sleep/presentation/tiles/recent_nights_tile/recent_nights_tile.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

/// The Sleep Area on Home: the night card, then the last seven nights.
final sleepDayArea = DayArea(
  id: 'sleep',
  name: (l10n) => l10n.sleepAreaName,
  icon: Icons.bedtime_outlined,
  statusProvider: sleepStatusProvider.call,
  tilesBuilder: (ref) => const [NightTile(), RecentNightsTile()],
);
