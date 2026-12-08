import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/app/day_areas.dart';
import 'package:health_force_mockup/app/health_force_app.dart';
import 'package:health_force_mockup/dev/sample_data.dart';
import 'package:health_force_mockup/shared/database/app_database_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_areas_provider.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

/// Prepares what the app needs before the first frame and starts the UI.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  appLog.info('Application started');

  final container = ProviderContainer(
    observers: [
      TalkerRiverpodObserver(
        talker: appLog,
        // Types only: states and errors may hold the user's health data.
        settings: const TalkerRiverpodLoggerSettings(
          printStateFullData: false,
          printFailFullData: false,
        ),
      ),
    ],
    overrides: [dayAreasProvider.overrideWithValue(appDayAreas)],
  );
  await _writeSampleData(container);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const HealthForceApp(),
    ),
  );
}

/// Development tool: the app cannot enter its data yet, so sample data stands
/// in. The app starts even if it fails.
Future<void> _writeSampleData(ProviderContainer container) async {
  try {
    await writeSampleData(container.read(appDatabaseProvider));
  } on Object catch (error, stackTrace) {
    // The type only: the message may contain stored data.
    appLog.error(
      'Sample data could not be written: ${error.runtimeType}',
      null,
      stackTrace,
    );
  }
}
