import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/kpi_settings_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/kpi_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'kpi_settings_view_model.g.dart';

/// The KPI settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
@riverpod
class KpiSettingsViewModel extends _$KpiSettingsViewModel {
  late final _changes = ChangeQueue<KpiSettings>(
    show: (settings) {
      if (ref.mounted) state = AsyncData(settings);
    },
  );

  @override
  Stream<KpiSettings> build() =>
      ref.watch(kpiSettingsRepositoryProvider).watch().map(_changes.read);

  /// Changes the settings by [change], which sets only what the user
  /// changed, e.g. `(settings) => settings.withWeighInWeeks(5)`.
  Future<Result<void>> change(
    KpiSettings Function(KpiSettings settings) change,
  ) {
    final repository = ref.read(kpiSettingsRepositoryProvider);
    return _changes.add(change, store: repository.update);
  }
}
