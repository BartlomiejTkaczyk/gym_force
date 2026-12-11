import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';

/// Logs what happens to the providers as text only: the provider, what
/// happened and the type of its state or error, e.g.
/// `dayWaterViewModelProvider(…) updated: AsyncData<DayWater>` →
/// `AsyncData<DayWater>`.
///
/// No state or error object goes into the log. The log keeps its entries in
/// memory, so an entry holding a state would keep the user's data, and the
/// bytes of every photo shown, for as long as the entry stays.
final class AppProviderObserver extends ProviderObserver {
  const AppProviderObserver();

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) =>
      appLog.debug('${context.provider} initialized: ${value.runtimeType}');

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) => appLog.debug(
    '${context.provider} updated: '
    '${previousValue.runtimeType} → ${newValue.runtimeType}',
  );

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) => appLog.error(
    '${context.provider} failed: ${error.runtimeType}',
    null,
    stackTrace,
  );
}
