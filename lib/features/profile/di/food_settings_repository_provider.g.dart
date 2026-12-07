// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_settings_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the food settings are kept.

@ProviderFor(foodSettingsRepository)
final foodSettingsRepositoryProvider = FoodSettingsRepositoryProvider._();

/// Where the food settings are kept.

final class FoodSettingsRepositoryProvider
    extends
        $FunctionalProvider<
          FoodSettingsRepository,
          FoodSettingsRepository,
          FoodSettingsRepository
        >
    with $Provider<FoodSettingsRepository> {
  /// Where the food settings are kept.
  FoodSettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodSettingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodSettingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<FoodSettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FoodSettingsRepository create(Ref ref) {
    return foodSettingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FoodSettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FoodSettingsRepository>(value),
    );
  }
}

String _$foodSettingsRepositoryHash() =>
    r'd69c89bb345a1e2f0ce5996da3835e26ad60e14e';
