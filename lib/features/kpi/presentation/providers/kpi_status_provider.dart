import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'kpi_status_provider.g.dart';

/// The status of KPI on [date]. For now it is the same every day: nothing
/// needs to be done.
@riverpod
AsyncValue<DayAreaStatus> kpiStatus(Ref ref, DateTime date) =>
    const AsyncData(DayAreaStatus.none);
