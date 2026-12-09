// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The status of Trening on [date]: how the training of that day stands.
///
/// A training still ahead needs an action only today. A day without a
/// training needs nothing.

@ProviderFor(trainingStatus)
final trainingStatusProvider = TrainingStatusFamily._();

/// The status of Trening on [date]: how the training of that day stands.
///
/// A training still ahead needs an action only today. A day without a
/// training needs nothing.

final class TrainingStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<DayAreaStatus>,
          AsyncValue<DayAreaStatus>,
          AsyncValue<DayAreaStatus>
        >
    with $Provider<AsyncValue<DayAreaStatus>> {
  /// The status of Trening on [date]: how the training of that day stands.
  ///
  /// A training still ahead needs an action only today. A day without a
  /// training needs nothing.
  TrainingStatusProvider._({
    required TrainingStatusFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'trainingStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$trainingStatusHash();

  @override
  String toString() {
    return r'trainingStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<DayAreaStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<DayAreaStatus> create(Ref ref) {
    final argument = this.argument as DateTime;
    return trainingStatus(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<DayAreaStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<DayAreaStatus>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is TrainingStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$trainingStatusHash() => r'29b91e2bc8f2d1ec586e22fcc5374f11d97e2650';

/// The status of Trening on [date]: how the training of that day stands.
///
/// A training still ahead needs an action only today. A day without a
/// training needs nothing.

final class TrainingStatusFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<DayAreaStatus>, DateTime> {
  TrainingStatusFamily._()
    : super(
        retry: null,
        name: r'trainingStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The status of Trening on [date]: how the training of that day stands.
  ///
  /// A training still ahead needs an action only today. A day without a
  /// training needs nothing.

  TrainingStatusProvider call(DateTime date) =>
      TrainingStatusProvider._(argument: date, from: this);

  @override
  String toString() => r'trainingStatusProvider';
}
