// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_plans_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The plans A and B to choose from for the training on [today], each with
/// the day it was last done before.

@ProviderFor(sessionPlans)
final sessionPlansProvider = SessionPlansFamily._();

/// The plans A and B to choose from for the training on [today], each with
/// the day it was last done before.

final class SessionPlansProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SessionPlan>>,
          List<SessionPlan>,
          Stream<List<SessionPlan>>
        >
    with
        $FutureModifier<List<SessionPlan>>,
        $StreamProvider<List<SessionPlan>> {
  /// The plans A and B to choose from for the training on [today], each with
  /// the day it was last done before.
  SessionPlansProvider._({
    required SessionPlansFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'sessionPlansProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sessionPlansHash();

  @override
  String toString() {
    return r'sessionPlansProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<SessionPlan>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SessionPlan>> create(Ref ref) {
    final argument = this.argument as DateTime;
    return sessionPlans(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SessionPlansProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sessionPlansHash() => r'2a5a904584a782440bb134b747c905852ad3ad47';

/// The plans A and B to choose from for the training on [today], each with
/// the day it was last done before.

final class SessionPlansFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<SessionPlan>>, DateTime> {
  SessionPlansFamily._()
    : super(
        retry: null,
        name: r'sessionPlansProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The plans A and B to choose from for the training on [today], each with
  /// the day it was last done before.

  SessionPlansProvider call(DateTime today) =>
      SessionPlansProvider._(argument: today, from: this);

  @override
  String toString() => r'sessionPlansProvider';
}
