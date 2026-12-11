// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_settings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The food settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

@ProviderFor(FoodSettingsViewModel)
final foodSettingsViewModelProvider = FoodSettingsViewModelProvider._();

/// The food settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
final class FoodSettingsViewModelProvider
    extends $StreamNotifierProvider<FoodSettingsViewModel, FoodSettings> {
  /// The food settings and their changes. Each change is shown at once and
  /// stored in turn; see [ChangeQueue].
  FoodSettingsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodSettingsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodSettingsViewModelHash();

  @$internal
  @override
  FoodSettingsViewModel create() => FoodSettingsViewModel();
}

String _$foodSettingsViewModelHash() =>
    r'3da991005db7a8e336dc3d04615acf439ce89b41';

/// The food settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

abstract class _$FoodSettingsViewModel extends $StreamNotifier<FoodSettings> {
  Stream<FoodSettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<FoodSettings>, FoodSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<FoodSettings>, FoodSettings>,
              AsyncValue<FoodSettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
