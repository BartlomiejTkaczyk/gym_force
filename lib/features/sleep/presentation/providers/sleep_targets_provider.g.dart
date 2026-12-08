// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_targets_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The sleep goal and the usual time to fall asleep.
///
/// Fake for now: the defaults of the sleep settings, 8 h and 15 min, until
/// the Area reads the settings from the database.

@ProviderFor(sleepTargets)
final sleepTargetsProvider = SleepTargetsProvider._();

/// The sleep goal and the usual time to fall asleep.
///
/// Fake for now: the defaults of the sleep settings, 8 h and 15 min, until
/// the Area reads the settings from the database.

final class SleepTargetsProvider
    extends $FunctionalProvider<SleepTargets, SleepTargets, SleepTargets>
    with $Provider<SleepTargets> {
  /// The sleep goal and the usual time to fall asleep.
  ///
  /// Fake for now: the defaults of the sleep settings, 8 h and 15 min, until
  /// the Area reads the settings from the database.
  SleepTargetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepTargetsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepTargetsHash();

  @$internal
  @override
  $ProviderElement<SleepTargets> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SleepTargets create(Ref ref) {
    return sleepTargets(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SleepTargets value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SleepTargets>(value),
    );
  }
}

String _$sleepTargetsHash() => r'f851796fd8d3f16680080281bd089274c4b1ce26';
