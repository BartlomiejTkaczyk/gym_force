import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/di/rest_chime_provider.dart';
import 'package:gym_force/features/training/di/rest_countdown_provider.dart';
import 'package:gym_force/features/training/di/rest_reminder_provider.dart';
import 'package:gym_force/features/training/presentation/view_models/training_session_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Tells the user that the rest of today's training has run out, on any
/// screen. With the app on the screen it plays a sound and vibrates; with
/// the app away, e.g. the phone locked, the system shows a notification,
/// which is taken back when the app returns. A rest ended with "Pomiń" or
/// shortened to now ends without a word.
///
/// While a rest goes on, the system also counts it down outside the app:
/// on the Lock Screen and in the Dynamic Island.
///
/// Placed above the app, around [child].
class RestAlarm extends HookConsumerWidget {
  const RestAlarm({super.key, required this.child});

  final Widget child;

  /// How late the end may be noticed in the app and still be rung there.
  /// Later, the app was away when the rest ended, and the notification
  /// said it.
  static const _lateBy = Duration(seconds: 2);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chime = ref.watch(restChimeProvider);
    final reminder = ref.watch(restReminderProvider);
    final countdown = ref.watch(restCountdownProvider);
    final today = ref.watch(todayProvider);
    final last = ref
        .watch(trainingSessionViewModelProvider(today))
        .value
        ?.lastRest;
    final goingOn = last != null && last.rest.isGoingOn(DateTime.now())
        ? last
        : null;
    final endsAt = goingOn?.rest.endsAt;

    // Read when the app goes away, when no frame is built.
    final current = useRef(goingOn)..value = goingOn;
    final scheduled = useRef(false);
    // Each return sets the timer again: a phone asleep may have held it.
    final returns = useState(0);

    // A notification left by the app closed during a rest.
    useEffect(() {
      unawaited(reminder.cancel());
      return null;
    }, const []);

    useEffect(() {
      if (endsAt != null) unawaited(reminder.requestPermission());
      return null;
    }, [endsAt]);

    // Also on the first build: takes away a countdown left by the app
    // closed during a rest.
    useEffect(() {
      final rest = goingOn;
      unawaited(
        rest == null
            ? countdown.end()
            : countdown.show(
                startedAt: rest.rest.startedAt,
                endsAt: rest.rest.endsAt,
                next: 'Seria ${rest.index + 2} · ${rest.exercise.name}',
              ),
      );
      return null;
    }, [endsAt]);

    useEffect(() {
      if (endsAt == null) return null;
      final timer = Timer(endsAt.difference(DateTime.now()), () {
        // A timer held while the app was away goes off on its return.
        final late = DateTime.now().difference(endsAt) > _lateBy;
        unawaited(countdown.end());
        if (!late && _isOnScreen(WidgetsBinding.instance.lifecycleState)) {
          unawaited(chime.play());
        }
      });
      return timer.cancel;
    }, [endsAt, returns.value]);

    useOnAppLifecycleStateChange((previous, state) {
      if (_isOnScreen(state)) {
        if (_isOnScreen(previous)) return;
        returns.value++;
        if (scheduled.value) {
          scheduled.value = false;
          unawaited(reminder.cancel());
        }
        return;
      }
      final rest = current.value;
      if (scheduled.value ||
          rest == null ||
          !rest.rest.isGoingOn(DateTime.now())) {
        return;
      }
      scheduled.value = true;
      unawaited(
        reminder.schedule(
          at: rest.rest.endsAt,
          title: 'Koniec przerwy',
          body: 'Czas na serię ${rest.index + 2}: ${rest.exercise.name}.',
        ),
      );
    });

    return child;
  }

  /// Whether the app can be seen: in use, or under e.g. a system dialog.
  static bool _isOnScreen(AppLifecycleState? state) => switch (state) {
    null || AppLifecycleState.resumed || AppLifecycleState.inactive => true,
    AppLifecycleState.hidden ||
    AppLifecycleState.paused ||
    AppLifecycleState.detached => false,
  };
}
