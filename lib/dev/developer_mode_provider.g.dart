// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'developer_mode_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether developer mode is on: Profile then shows the way to the
/// developer's screen. Kept in memory only, so it is off again after the
/// app starts anew.

@ProviderFor(DeveloperMode)
final developerModeProvider = DeveloperModeProvider._();

/// Whether developer mode is on: Profile then shows the way to the
/// developer's screen. Kept in memory only, so it is off again after the
/// app starts anew.
final class DeveloperModeProvider
    extends $NotifierProvider<DeveloperMode, bool> {
  /// Whether developer mode is on: Profile then shows the way to the
  /// developer's screen. Kept in memory only, so it is off again after the
  /// app starts anew.
  DeveloperModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'developerModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$developerModeHash();

  @$internal
  @override
  DeveloperMode create() => DeveloperMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$developerModeHash() => r'e9d8d2642ea813512f3572ba9eedfc66951fdbc3';

/// Whether developer mode is on: Profile then shows the way to the
/// developer's screen. Kept in memory only, so it is off again after the
/// app starts anew.

abstract class _$DeveloperMode extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
