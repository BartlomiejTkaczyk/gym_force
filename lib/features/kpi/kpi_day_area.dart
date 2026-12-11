import 'package:health_force_mockup/features/kpi/presentation/providers/kpi_status_provider.dart';
import 'package:health_force_mockup/features/kpi/presentation/tiles/body_figure_tile/body_figure_tile.dart';
import 'package:health_force_mockup/features/kpi/presentation/tiles/overview_link_tile.dart';
import 'package:health_force_mockup/features/kpi/presentation/tiles/training_progress_tile/training_progress_tile.dart';
import 'package:health_force_mockup/features/kpi/presentation/tiles/upcoming_tile/upcoming_tile.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

/// KPI on Home: its Pebble and four Tiles – the way to the full view, the
/// next measurements, the body with its measurements and the progress on
/// the trainings. [onOverviewOpened] opens the full view; the app supplies
/// it, as it knows the routes.
DayArea kpiDayArea({
  required void Function(BuildContext context) onOverviewOpened,
}) => DayArea(
  id: 'kpi',
  name: 'KPI',
  icon: Icons.speed,
  statusProvider: kpiStatusProvider.call,
  tilesBuilder: (ref) => [
    Builder(
      builder: (context) =>
          OverviewLinkTile(onOpened: () => onOverviewOpened(context)),
    ),
    const UpcomingTile(),
    const BodyFigureTile(),
    const TrainingProgressTile(),
  ],
);
