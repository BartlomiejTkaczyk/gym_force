// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'night_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The nights of the night card and what the user does with them.
///
/// Nights are not stored yet: they are kept in memory and start from fake
/// data, last night from 23:15 to 6:50, not rated.

@ProviderFor(NightViewModel)
final nightViewModelProvider = NightViewModelProvider._();

/// The nights of the night card and what the user does with them.
///
/// Nights are not stored yet: they are kept in memory and start from fake
/// data, last night from 23:15 to 6:50, not rated.
final class NightViewModelProvider
    extends $NotifierProvider<NightViewModel, NightState> {
  /// The nights of the night card and what the user does with them.
  ///
  /// Nights are not stored yet: they are kept in memory and start from fake
  /// data, last night from 23:15 to 6:50, not rated.
  NightViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nightViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nightViewModelHash();

  @$internal
  @override
  NightViewModel create() => NightViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NightState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NightState>(value),
    );
  }
}

String _$nightViewModelHash() => r'a8cb8e675696bdf71063600bae216cde04bfbdc4';

/// The nights of the night card and what the user does with them.
///
/// Nights are not stored yet: they are kept in memory and start from fake
/// data, last night from 23:15 to 6:50, not rated.

abstract class _$NightViewModel extends $Notifier<NightState> {
  NightState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NightState, NightState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NightState, NightState>,
              NightState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
