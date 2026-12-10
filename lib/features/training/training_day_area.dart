import 'package:health_force_mockup/features/training/presentation/providers/training_status_provider.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/training_start_tile.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/week_plan_tile/week_plan_tile.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

/// Trening on Home: its Pebble and two Tiles, the plan of the week first,
/// then the start card. [onSessionOpened] opens the training screen on the
/// training of a date; the app supplies it, as it knows the routes.
DayArea trainingDayArea({
  required void Function(BuildContext context, DateTime date) onSessionOpened,
}) => DayArea(
  id: 'training',
  name: 'Trening',
  icon: Icons.fitness_center,
  statusProvider: trainingStatusProvider.call,
  tilesBuilder: (ref) => [
    const WeekPlanTile(),
    TrainingStartTile(onSessionOpened: onSessionOpened),
  ],
);
