// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_plan_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the trainings of the weeks are read and kept.

@ProviderFor(weekPlanRepository)
final weekPlanRepositoryProvider = WeekPlanRepositoryProvider._();

/// Where the trainings of the weeks are read and kept.

final class WeekPlanRepositoryProvider
    extends
        $FunctionalProvider<
          WeekPlanRepository,
          WeekPlanRepository,
          WeekPlanRepository
        >
    with $Provider<WeekPlanRepository> {
  /// Where the trainings of the weeks are read and kept.
  WeekPlanRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weekPlanRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weekPlanRepositoryHash();

  @$internal
  @override
  $ProviderElement<WeekPlanRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WeekPlanRepository create(Ref ref) {
    return weekPlanRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeekPlanRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeekPlanRepository>(value),
    );
  }
}

String _$weekPlanRepositoryHash() =>
    r'cabbb758daa7e90a089b0ca2a69f68bb43d4fbe5';
