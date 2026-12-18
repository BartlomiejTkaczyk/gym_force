import 'package:gym_force/shared/preferences/preference_keys.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_preferences_provider.g.dart';

/// Reads the device settings into memory, so that from then on they are
/// read at once. Bootstrap calls it before the UI starts.
Future<SharedPreferencesWithCache> openSharedPreferences() =>
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: PreferenceKeys.all,
      ),
    );

/// The device settings from [openSharedPreferences]; null when the platform
/// could not open them, and the app then runs on the defaults.
///
/// Bootstrap puts them in the ProviderScope; without that, reading this
/// provider throws.
@Riverpod(keepAlive: true)
SharedPreferencesWithCache? sharedPreferences(Ref ref) =>
    throw UnimplementedError('Bootstrap overrides sharedPreferencesProvider.');
