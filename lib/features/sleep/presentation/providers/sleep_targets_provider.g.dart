// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_targets_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The sleep goal and the usual time to fall asleep, from the sleep settings.

@ProviderFor(sleepTargets)
final sleepTargetsProvider = SleepTargetsProvider._();

/// The sleep goal and the usual time to fall asleep, from the sleep settings.

final class SleepTargetsProvider
    extends
        $FunctionalProvider<
          AsyncValue<SleepTargets>,
          SleepTargets,
          Stream<SleepTargets>
        >
    with $FutureModifier<SleepTargets>, $StreamProvider<SleepTargets> {
  /// The sleep goal and the usual time to fall asleep, from the sleep settings.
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
  $StreamProviderElement<SleepTargets> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<SleepTargets> create(Ref ref) {
    return sleepTargets(ref);
  }
}

String _$sleepTargetsHash() => r'dc21b0f26418224ea0196fff08e308fd4910577e';
