// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The status of the Sleep Area on [date], shown by its Pebble.
///
/// Today: in progress while a night goes on, otherwise how last night went
/// against the goal. An earlier day: how its night went. No night yet: it
/// needs an action.

@ProviderFor(sleepStatus)
final sleepStatusProvider = SleepStatusFamily._();

/// The status of the Sleep Area on [date], shown by its Pebble.
///
/// Today: in progress while a night goes on, otherwise how last night went
/// against the goal. An earlier day: how its night went. No night yet: it
/// needs an action.

final class SleepStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<DayAreaStatus>,
          DayAreaStatus,
          FutureOr<DayAreaStatus>
        >
    with $FutureModifier<DayAreaStatus>, $FutureProvider<DayAreaStatus> {
  /// The status of the Sleep Area on [date], shown by its Pebble.
  ///
  /// Today: in progress while a night goes on, otherwise how last night went
  /// against the goal. An earlier day: how its night went. No night yet: it
  /// needs an action.
  SleepStatusProvider._({
    required SleepStatusFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'sleepStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sleepStatusHash();

  @override
  String toString() {
    return r'sleepStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DayAreaStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DayAreaStatus> create(Ref ref) {
    final argument = this.argument as DateTime;
    return sleepStatus(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SleepStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sleepStatusHash() => r'e1e7f84574d5c4584d73f32a78173308cefcaeeb';

/// The status of the Sleep Area on [date], shown by its Pebble.
///
/// Today: in progress while a night goes on, otherwise how last night went
/// against the goal. An earlier day: how its night went. No night yet: it
/// needs an action.

final class SleepStatusFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DayAreaStatus>, DateTime> {
  SleepStatusFamily._()
    : super(
        retry: null,
        name: r'sleepStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The status of the Sleep Area on [date], shown by its Pebble.
  ///
  /// Today: in progress while a night goes on, otherwise how last night went
  /// against the goal. An earlier day: how its night went. No night yet: it
  /// needs an action.

  SleepStatusProvider call(DateTime date) =>
      SleepStatusProvider._(argument: date, from: this);

  @override
  String toString() => r'sleepStatusProvider';
}
