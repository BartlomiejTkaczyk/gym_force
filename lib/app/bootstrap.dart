import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/app/day_areas.dart';
import 'package:health_force_mockup/app/health_force_app.dart';
import 'package:health_force_mockup/shared/day_areas/day_areas_provider.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

/// Prepares what the app needs before the first frame and starts the UI.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  appLog.info('Application started');
  runApp(
    ProviderScope(
      observers: [
        TalkerRiverpodObserver(
          talker: appLog,
          settings: const TalkerRiverpodLoggerSettings(),
        ),
      ],
      overrides: [dayAreasProvider.overrideWithValue(appDayAreas)],
      child: const HealthForceApp(),
    ),
  );
}
