// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_nutrition_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the calories and macros of a day are read and kept.

@ProviderFor(dayNutritionRepository)
final dayNutritionRepositoryProvider = DayNutritionRepositoryProvider._();

/// Where the calories and macros of a day are read and kept.

final class DayNutritionRepositoryProvider
    extends
        $FunctionalProvider<
          DayNutritionRepository,
          DayNutritionRepository,
          DayNutritionRepository
        >
    with $Provider<DayNutritionRepository> {
  /// Where the calories and macros of a day are read and kept.
  DayNutritionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dayNutritionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dayNutritionRepositoryHash();

  @$internal
  @override
  $ProviderElement<DayNutritionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DayNutritionRepository create(Ref ref) {
    return dayNutritionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DayNutritionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DayNutritionRepository>(value),
    );
  }
}

String _$dayNutritionRepositoryHash() =>
    r'1b82737a3559523471e4522564e4fe38f1f0bee8';
