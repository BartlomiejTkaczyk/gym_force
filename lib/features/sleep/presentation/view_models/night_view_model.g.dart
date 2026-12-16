// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'night_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The nights of the Sleep Tiles and what the user does with them.
///
/// A change is shown at once and stored; if storing fails, it is taken back.
/// A night going on for [Night.forgottenAfter] is removed, as if cancelled.

@ProviderFor(NightViewModel)
final nightViewModelProvider = NightViewModelProvider._();

/// The nights of the Sleep Tiles and what the user does with them.
///
/// A change is shown at once and stored; if storing fails, it is taken back.
/// A night going on for [Night.forgottenAfter] is removed, as if cancelled.
final class NightViewModelProvider
    extends $StreamNotifierProvider<NightViewModel, NightState> {
  /// The nights of the Sleep Tiles and what the user does with them.
  ///
  /// A change is shown at once and stored; if storing fails, it is taken back.
  /// A night going on for [Night.forgottenAfter] is removed, as if cancelled.
  NightViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nightViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nightViewModelHash();

  @$internal
  @override
  NightViewModel create() => NightViewModel();
}

String _$nightViewModelHash() => r'918a270f62f9fac115234d053b5b2c15c830c696';

/// The nights of the Sleep Tiles and what the user does with them.
///
/// A change is shown at once and stored; if storing fails, it is taken back.
/// A night going on for [Night.forgottenAfter] is removed, as if cancelled.

abstract class _$NightViewModel extends $StreamNotifier<NightState> {
  Stream<NightState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NightState>, NightState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NightState>, NightState>,
              AsyncValue<NightState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
