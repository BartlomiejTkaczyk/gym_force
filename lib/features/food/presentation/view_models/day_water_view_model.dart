import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/di/day_water_repository_provider.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_water.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_water_view_model.g.dart';

/// The water of [date]. A change is shown at once and stored; if storing
/// fails, it is taken back.
@riverpod
class DayWaterViewModel extends _$DayWaterViewModel {
  @override
  Stream<DayWater> build(DateTime date) =>
      ref.watch(dayWaterRepositoryProvider).watchDay(date);

  /// Sets the water drunk to [ml], kept between 0 and [DayWater.maxMl].
  Future<Result<void>> changeDrunk(int ml) async {
    final current = state.value;
    if (current == null) return const Ok(null);

    final changed = current.withDrunk(ml);
    if (changed == current) return const Ok(null);
    state = AsyncData(changed);
    final result = await ref
        .read(dayWaterRepositoryProvider)
        .setDrunk(date, changed.drunkMl);
    if (result is Err && ref.mounted) state = AsyncData(current);
    return result;
  }
}
