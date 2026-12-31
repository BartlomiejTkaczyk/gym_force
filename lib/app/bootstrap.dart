import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/app/day_areas.dart';
import 'package:gym_force/app/gym_force_app.dart';
import 'package:gym_force/dev/demo_build.dart';
import 'package:gym_force/dev/demo_language.dart';
import 'package:gym_force/dev/sample_data.dart';
import 'package:gym_force/features/training/presentation/alarms/rest_alarm.dart';
import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:gym_force/shared/day_areas/day_areas_provider.dart';
import 'package:gym_force/shared/l10n/di/chosen_language_provider.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:gym_force/shared/logging/app_provider_observer.dart';
import 'package:gym_force/shared/preferences/shared_preferences_provider.dart';
import 'package:gym_force/shared/supabase/supabase_client_provider.dart';
import 'package:gym_force/shared/supabase/supabase_config.dart';
import 'package:gym_force/shared/sync/sync_runner.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Prepares what the app needs before the first frame and starts the UI.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  appLog.info('Application started');

  // Before the first frame: the language is one of them.
  final preferences = await _openPreferences();
  final container = ProviderContainer(
    observers: const [AppProviderObserver()],
    overrides: [
      dayAreasProvider.overrideWithValue(appDayAreas),
      sharedPreferencesProvider.overrideWithValue(preferences),
      supabaseClientProvider.overrideWithValue(await _startSupabase()),
    ],
  );
  // A developer's run and the demo only: any other build starts with what
  // the user stored.
  if (kDebugMode || demoBuild) await _writeSampleData(container);
  // A link to the demo may name its language, as in `?lang=en`. It counts
  // as a choice made in the demo, on every visit through that link.
  final linkLanguage = demoBuild ? demoLanguageOf(Uri.base) : null;
  if (linkLanguage != null) {
    await container.read(chosenLanguageProvider.notifier).choose(linkLanguage);
  }
  // Exchanges the data with the account from now on, while signed in.
  container.read(syncRunnerProvider);

  runApp(
    UncontrolledProviderScope(
      container: container,
      // On every screen: a rest may end anywhere in the app.
      child: const RestAlarm(child: GymForceApp()),
    ),
  );
}

/// The device settings; null if the platform cannot open them. The app then
/// starts with the defaults.
Future<SharedPreferencesWithCache?> _openPreferences() async {
  try {
    return await openSharedPreferences();
  } on Object catch (error, stackTrace) {
    appLog.error(
      'Opening the preferences failed: ${error.runtimeType}',
      null,
      stackTrace,
    );
    return null;
  }
}

/// Connects to the Supabase project this build was made for and reads the
/// session kept on the device. Gives null in a build without a project, and
/// when connecting fails: the app then works on the device only.
Future<SupabaseClient?> _startSupabase() async {
  final config = SupabaseConfig.fromEnvironment();
  if (config == null) return null;

  try {
    final supabase = await Supabase.initialize(
      url: config.url,
      publishableKey: config.publishableKey,
      postgrestOptions: const PostgrestClientOptions(
        requestTimeout: Duration(seconds: 30),
      ),
      // Its own console output stays off: the app logs through appLog.
      debug: false,
    );
    return supabase.client;
  } on Object catch (error, stackTrace) {
    // The type only: the message may contain the session.
    appLog.error(
      'Supabase could not be started: ${error.runtimeType}',
      null,
      stackTrace,
    );
    return null;
  }
}

/// Development tool: sample data to look at in a debug run. The app starts
/// even if it fails.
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
