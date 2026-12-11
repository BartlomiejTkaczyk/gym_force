// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kpi_settings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The KPI settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

@ProviderFor(KpiSettingsViewModel)
final kpiSettingsViewModelProvider = KpiSettingsViewModelProvider._();

/// The KPI settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
final class KpiSettingsViewModelProvider
    extends $StreamNotifierProvider<KpiSettingsViewModel, KpiSettings> {
  /// The KPI settings and their changes. Each change is shown at once and
  /// stored in turn; see [ChangeQueue].
  KpiSettingsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kpiSettingsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kpiSettingsViewModelHash();

  @$internal
  @override
  KpiSettingsViewModel create() => KpiSettingsViewModel();
}

String _$kpiSettingsViewModelHash() =>
    r'd92623420991fc48ea21f5d28e1df6bf77afe04f';

/// The KPI settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

abstract class _$KpiSettingsViewModel extends $StreamNotifier<KpiSettings> {
  Stream<KpiSettings> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<KpiSettings>, KpiSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<KpiSettings>, KpiSettings>,
              AsyncValue<KpiSettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
