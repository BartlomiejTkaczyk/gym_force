import 'package:health_force_mockup/features/kpi/domain/entities/measurement_plan.dart';
import 'package:health_force_mockup/features/kpi/domain/repositories/measurement_plan_repository.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the measurement plan from the KPI settings in the local database.
class DriftMeasurementPlanRepository implements MeasurementPlanRepository {
  const DriftMeasurementPlanRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<MeasurementPlan> watch() => _database
      .select(_database.kpiSettings)
      .watchSingleOrNull()
      .map(
        (row) => row == null
            ? MeasurementPlan.initial
            : MeasurementPlan(
                planStartDate: row.planStartDate,
                weighDays: {
                  for (
                    var weekday = DateTime.monday;
                    weekday <= DateTime.sunday;
                    weekday++
                  )
                    // Monday is bit 0.
                    if (row.weighDays & (1 << (weekday - 1)) != 0) weekday,
                },
                waistEveryDays: row.waistEveryDays,
                circumferenceEveryDays: row.circumferenceEveryDays,
                photosEveryDays: row.photosEveryDays,
                showPreviousPhotos: row.showPreviousPhotos,
              ),
      )
      .mapDriftErrors();
}
