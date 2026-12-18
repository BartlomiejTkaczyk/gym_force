import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry_dialog.dart';
import 'package:gym_force/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the dialog of the night that belongs to [day] and stores what the
/// user saves. [field] is the time the user tapped on the card, if any.
///
/// The night the card is about is the one going on, or else the one that
/// ended on [day]; another day's night is the one that ended on it, or a new
/// one.
Future<void> typeNight(
  BuildContext context,
  WidgetRef ref, {
  required DateTime day,
  NightField? field,
}) async {
  final nights = ref.read(nightViewModelProvider).value;
  final targets = ref.read(sleepTargetsProvider).value;
  if (nights == null || targets == null) return;
  final current = Night.dayOf(DateTime.now()) == day;
  final night = current
      ? nights.current ?? nights.endedOn(day)
      : nights.endedOn(day);
  final entry = NightEntry(
    day: day,
    current: current,
    targets: targets,
    night: night,
  );

  final draft = await showNightEntryDialog(context, entry: entry, field: field);
  if (draft == null || !context.mounted) return;
  final now = DateTime.now();
  final (:asleepAt, :wokeAt) = entry.timesOf(draft, now);
  await storeNightChange(
    context,
    ref
        .read(nightViewModelProvider.notifier)
        .typeNight(night, asleepAt: asleepAt, wokeAt: wokeAt, now: now),
    done: wokeAt == null
        ? context.l10n.sleepNightSavedAsleep(
            formatLocalClock(context, asleepAt),
          )
        : context.l10n.sleepNightSaved(
            nightName(day, WeekdayNames.of(context)),
            formatDurationMinutes(
              wokeAt.difference(asleepAt).inMinutes,
              context.l10n,
            ),
          ),
  );
}

/// Waits for [change] to be stored and says at the bottom of the screen if
/// it failed, or that it is [done].
Future<void> storeNightChange(
  BuildContext context,
  Future<Result<void>> change, {
  String? done,
}) async {
  final result = await change;
  if (!context.mounted) return;
  final text = result is Err ? context.l10n.commonChangeSaveFailed : done;
  if (text == null) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
