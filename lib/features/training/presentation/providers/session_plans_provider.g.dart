// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_plans_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The plans A and B to choose from on the training screen.
///
/// They are made up, with three earlier trainings each: the plans and
/// results are not read from the database yet.

@ProviderFor(sessionPlans)
final sessionPlansProvider = SessionPlansProvider._();

/// The plans A and B to choose from on the training screen.
///
/// They are made up, with three earlier trainings each: the plans and
/// results are not read from the database yet.

final class SessionPlansProvider
    extends
        $FunctionalProvider<
          List<SessionPlan>,
          List<SessionPlan>,
          List<SessionPlan>
        >
    with $Provider<List<SessionPlan>> {
  /// The plans A and B to choose from on the training screen.
  ///
  /// They are made up, with three earlier trainings each: the plans and
  /// results are not read from the database yet.
  SessionPlansProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionPlansProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionPlansHash();

  @$internal
  @override
  $ProviderElement<List<SessionPlan>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<SessionPlan> create(Ref ref) {
    return sessionPlans(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<SessionPlan> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<SessionPlan>>(value),
    );
  }
}

String _$sessionPlansHash() => r'7966736f3546a657eff8542e08751ac188c20753';
