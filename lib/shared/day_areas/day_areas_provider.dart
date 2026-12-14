import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_areas_provider.g.dart';

/// All Areas, in Home order. `app/` overrides it with the list of Areas.
@Riverpod(keepAlive: true)
List<DayArea> dayAreas(Ref ref) =>
    throw UnimplementedError('dayAreasProvider must be overridden in app/.');
