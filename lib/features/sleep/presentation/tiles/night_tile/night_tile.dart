import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/common/nights_load_error.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/evening_card.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/morning_card.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';
import 'package:health_force_mockup/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The night card: one card in two modes, the one that fits the night.
///
/// - Evening: no night going on and the last one rated, or none yet: the
///   moon and "Zaczynam sen". A night going on stays on it, counting, until
///   4:00.
/// - Morning: from 4:00 the night going on, with the sun as "Wstaję", and
///   after it the night that has just ended, until it is rated. A moment
///   after the answer the evening comes back.
class NightTile extends HookConsumerWidget {
  const NightTile({super.key});

  /// A night going on turns to the morning at this hour.
  static const _morningHour = 4;

  /// How long the answer stays on the morning card before the evening comes
  /// back.
  static const _ratedPause = Duration(milliseconds: 1600);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nightsValue = ref.watch(nightViewModelProvider);
    final targetsValue = ref.watch(sleepTargetsProvider);
    final nights = nightsValue.value;
    final targets = targetsValue.value;
    final current = nights?.current;
    final last = nights?.last;
    // For the turn to the morning at 4:00.
    final now = useNow(current != null ? const Duration(seconds: 30) : null);

    final justRated = useState(false);
    useEffect(() {
      if (!justRated.value) return null;
      final timer = Timer(_ratedPause, () => justRated.value = false);
      return timer.cancel;
    }, [justRated.value]);

    if (nights == null || targets == null) {
      if (!nightsValue.hasError && !targetsValue.hasError) {
        // The local database answers at once; until then nothing shows.
        return const SizedBox.shrink();
      }
      return NightsLoadError(
        onRetry: () => ref
          ..invalidate(nightViewModelProvider)
          ..invalidate(sleepTargetsProvider),
      );
    }

    final viewModel = ref.read(nightViewModelProvider.notifier);
    Future<void> store(Future<Result<void>> change) async {
      if (await change is Err && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
      }
    }

    final Night? morningNight = current != null
        ? (now.isBefore(_morningAfter(current.markedAt)) ? null : current)
        : last != null && last.wokeAt != null && (last.rating == null || justRated.value)
        ? last
        : null;

    final Widget card = morningNight != null
        ? MorningCard(
            key: const ValueKey('morning'),
            night: morningNight,
            targets: targets,
            onWake: () => store(viewModel.wake(DateTime.now())),
            onStillAsleep: () => store(viewModel.stillAsleep()),
            onRate: (rating) {
              justRated.value = true;
              store(viewModel.rate(rating));
            },
            onAsleepTimePicked: (minuteOfDay) => store(
              viewModel.typeAsleepAt(
                _lastAt(minuteOfDay, before: morningNight.wokeAt ?? DateTime.now()),
              ),
            ),
            onAsleepTimeRestored: () => store(viewModel.typeAsleepAt(null)),
          )
        : EveningCard(
            key: const ValueKey('evening'),
            startedAt: current?.markedAt,
            targets: targets,
            onStart: () => store(viewModel.start(DateTime.now())),
            onCancel: () => store(viewModel.cancel()),
          );

    return AnimatedSize(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.topCenter,
          children: [...previous, ?current],
        ),
        child: card,
      ),
    );
  }

  /// The first 4:00 after [at].
  static DateTime _morningAfter(DateTime at) {
    final sameDay = DateTime(at.year, at.month, at.day, _morningHour);
    return sameDay.isAfter(at) ? sameDay : sameDay.add(const Duration(days: 1));
  }

  /// The last moment at [minuteOfDay] that is not after [before]: 23:30 typed
  /// in the morning is the evening before.
  static DateTime _lastAt(int minuteOfDay, {required DateTime before}) {
    final sameDay = DateTime(
      before.year,
      before.month,
      before.day,
      minuteOfDay ~/ 60,
      minuteOfDay % 60,
    );
    return sameDay.isAfter(before)
        ? sameDay.subtract(const Duration(days: 1))
        : sameDay;
  }
}
