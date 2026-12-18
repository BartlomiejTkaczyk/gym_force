// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_preferences_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The device settings from [openSharedPreferences]; null when the platform
/// could not open them, and the app then runs on the defaults.
///
/// Bootstrap puts them in the ProviderScope; without that, reading this
/// provider throws.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// The device settings from [openSharedPreferences]; null when the platform
/// could not open them, and the app then runs on the defaults.
///
/// Bootstrap puts them in the ProviderScope; without that, reading this
/// provider throws.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferencesWithCache?,
          SharedPreferencesWithCache?,
          SharedPreferencesWithCache?
        >
    with $Provider<SharedPreferencesWithCache?> {
  /// The device settings from [openSharedPreferences]; null when the platform
  /// could not open them, and the app then runs on the defaults.
  ///
  /// Bootstrap puts them in the ProviderScope; without that, reading this
  /// provider throws.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferencesWithCache?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferencesWithCache? create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferencesWithCache? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferencesWithCache?>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'f370087d79fdf31ecaf38d6b9b8bab2cbea4d454';
