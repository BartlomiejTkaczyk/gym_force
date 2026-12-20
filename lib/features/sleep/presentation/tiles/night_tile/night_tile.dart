import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/nights_load_error.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/type_night.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_card.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_view.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';
import 'package:gym_force/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The night card ([NightCard]): the night going on, or the one that
/// belongs to the day a night ending now would. Until 14:00 that is the
/// night that ended this morning, from then on the night to come.
///
/// "Going to sleep" starts the night with the usual time to fall asleep, tapped
/// again it takes it back. "Getting up" ends it, tapped again it lets the night
/// go on. A tap on a time opens the dialog to type the night in by hand.
class NightTile extends HookConsumerWidget {
  const NightTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nightsValue = ref.watch(nightViewModelProvider);
    final targetsValue = ref.watch(sleepTargetsProvider);
    final nights = nightsValue.value;
    final targets = targetsValue.value;
    // Every second while counting down to falling asleep, else for the sky.
    final latency = targets?.latency ?? Duration.zero;
    final counting =
        nights?.current?.plannedAsleepAt(latency).isAfter(DateTime.now()) ?? false;
    final now = useNow(Duration(seconds: counting ? 1 : 30));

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

    final view = NightView.of(nights, targets, now);
    final night = view.night;
    final viewModel = ref.read(nightViewModelProvider.notifier);
    Future<void> store(Future<Result<void>> change) => storeNightChange(context, change);

    return NightCard(
      view: view,
      targets: targets,
      now: now,
      onSleep: () => store(
        view.going ? viewModel.cancel() : viewModel.start(DateTime.now()),
      ),
      onWake: () => store(
        view.going || night == null
            ? viewModel.wake(DateTime.now())
            : viewModel.stillAsleep(night, DateTime.now()),
      ),
      onSooner: () => store(viewModel.typeAsleepAt(view.soonerAsleepAt(DateTime.now()))),
      onLater: () => store(viewModel.typeAsleepAt(view.laterAsleepAt())),
      onEdit: (field) => typeNight(context, ref, day: view.day, field: field),
      onRate: (rating) {
        if (night != null) store(viewModel.rate(night, rating));
      },
    );
  }
}
