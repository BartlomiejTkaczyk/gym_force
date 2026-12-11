// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_plans_import_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Importing training plans from a file: first [read], then, once the user
/// agrees, [store]. The state says whether either is running.

@ProviderFor(TrainingPlansImportViewModel)
final trainingPlansImportViewModelProvider =
    TrainingPlansImportViewModelProvider._();

/// Importing training plans from a file: first [read], then, once the user
/// agrees, [store]. The state says whether either is running.
final class TrainingPlansImportViewModelProvider
    extends $NotifierProvider<TrainingPlansImportViewModel, bool> {
  /// Importing training plans from a file: first [read], then, once the user
  /// agrees, [store]. The state says whether either is running.
  TrainingPlansImportViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingPlansImportViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingPlansImportViewModelHash();

  @$internal
  @override
  TrainingPlansImportViewModel create() => TrainingPlansImportViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$trainingPlansImportViewModelHash() =>
    r'778d9dff26c9663101a8ef41b8a1352173813453';

/// Importing training plans from a file: first [read], then, once the user
/// agrees, [store]. The state says whether either is running.

abstract class _$TrainingPlansImportViewModel extends $Notifier<bool> {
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
