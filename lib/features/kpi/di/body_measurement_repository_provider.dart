import 'package:health_force_mockup/features/kpi/domain/repositories/body_measurement_repository.dart';
import 'package:health_force_mockup/features/kpi/infrastructure/repositories/drift_body_measurement_repository.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'body_measurement_repository_provider.g.dart';

/// Where the weigh-ins and the circumferences are kept.
@Riverpod(keepAlive: true)
BodyMeasurementRepository bodyMeasurementRepository(Ref ref) =>
    DriftBodyMeasurementRepository(ref.watch(appDatabaseProvider));
