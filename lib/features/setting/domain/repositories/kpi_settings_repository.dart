import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/kpi_settings.dart';

/// Access to the KPI settings.
abstract interface class KpiSettingsRepository {
  /// The settings now and after every change; [KpiSettings.initial] until
  /// the first change.
  Stream<KpiSettings> watch();

  /// Stores [settings] in place of the current ones.
  Future<Result<void>> update(KpiSettings settings);
}
