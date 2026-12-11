// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kpi_settings_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the KPI settings are kept.

@ProviderFor(kpiSettingsRepository)
final kpiSettingsRepositoryProvider = KpiSettingsRepositoryProvider._();

/// Where the KPI settings are kept.

final class KpiSettingsRepositoryProvider
    extends
        $FunctionalProvider<
          KpiSettingsRepository,
          KpiSettingsRepository,
          KpiSettingsRepository
        >
    with $Provider<KpiSettingsRepository> {
  /// Where the KPI settings are kept.
  KpiSettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kpiSettingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kpiSettingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<KpiSettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  KpiSettingsRepository create(Ref ref) {
    return kpiSettingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KpiSettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KpiSettingsRepository>(value),
    );
  }
}

String _$kpiSettingsRepositoryHash() =>
    r'f26145f7c5e70435abed196d3f17111a1bb247ee';
