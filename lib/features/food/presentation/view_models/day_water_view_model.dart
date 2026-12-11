import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/di/day_water_repository_provider.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_water.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_water_view_model.g.dart';

/// The water of [date]. A change is shown at once and stored in turn; see
/// [ChangeQueue].
@riverpod
class DayWaterViewModel extends _$DayWaterViewModel {
  late final _changes = ChangeQueue<DayWater>(
    show: (water) {
      if (ref.mounted) state = AsyncData(water);
    },
  );

  @override
  Stream<DayWater> build(DateTime date) =>
      ref.watch(dayWaterRepositoryProvider).watchDay(date).map(_changes.read);

  /// Sets the water drunk to [ml], kept between 0 and [DayWater.maxMl].
  Future<Result<void>> changeDrunk(int ml) {
    final repository = ref.read(dayWaterRepositoryProvider);
    return _changes.add(
      (water) => water.withDrunk(ml),
      store: (water) => repository.setDrunk(date, water.drunkMl),
    );
  }
}
