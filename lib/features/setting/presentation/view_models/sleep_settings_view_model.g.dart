// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_settings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The sleep settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

@ProviderFor(SleepSettingsViewModel)
final sleepSettingsViewModelProvider = SleepSettingsViewModelProvider._();

/// The sleep settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
final class SleepSettingsViewModelProvider
    extends $StreamNotifierProvider<SleepSettingsViewModel, SleepSettings> {
  /// The sleep settings and their changes. Each change is shown at once and
  /// stored in turn; see [ChangeQueue].
  SleepSettingsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepSettingsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepSettingsViewModelHash();

  @$internal
  @override
  SleepSettingsViewModel create() => SleepSettingsViewModel();
}

String _$sleepSettingsViewModelHash() =>
    r'36ab782b7ef73881b49b1960161cc63b4721a418';

/// The sleep settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

abstract class _$SleepSettingsViewModel extends $StreamNotifier<SleepSettings> {
  Stream<SleepSettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SleepSettings>, SleepSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SleepSettings>, SleepSettings>,
              AsyncValue<SleepSettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
