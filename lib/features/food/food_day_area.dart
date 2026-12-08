import 'package:health_force_mockup/features/food/presentation/providers/food_status_provider.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/nutrition_tile.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/supplements_tile/supplements_tile.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/water_tile/water_tile.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

/// Jedzenie on Home: its Pebble and three Tiles, supplements first, then
/// water, then calories and macros.
final foodDayArea = DayArea(
  id: 'food',
  name: 'Jedzenie',
  icon: Icons.restaurant,
  statusProvider: foodStatusProvider.call,
  tilesBuilder: (ref) => const [
    SupplementsTile(),
    WaterTile(),
    NutritionTile(),
  ],
);
