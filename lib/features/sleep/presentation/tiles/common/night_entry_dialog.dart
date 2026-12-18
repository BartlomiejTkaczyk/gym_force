import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_dialog.dart';
import 'package:gym_force/shared/ui/formatters/emphasized_spans.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// The night of [entry] typed in by hand: the time of falling asleep and of
/// waking up, each picked on the clock, and how long the night comes to.
/// [field] is the time the user tapped on the card, if any: it stands out.
///
/// Completes with the times on "Save"; "Cancel", a tap outside or the back
/// button complete with null. While the times cannot be saved, the one to
/// fix turns red, the reason shows under them and "Save" waits.
Future<NightDraft?> showNightEntryDialog(
  BuildContext context, {
  required NightEntry entry,
  NightField? field,
}) => showAppDialog<NightDraft>(
  context,
  builder: (context) => _NightEntryDialog(entry: entry, field: field),
);

class _NightEntryDialog extends HookWidget {
  const _NightEntryDialog({required this.entry, required this.field});

  final NightEntry entry;
  final NightField? field;

  @override
  Widget build(BuildContext context) {
    final draft = useState(
      useMemoized(() => entry.draftAt(DateTime.now(), field: field)),
    );
    final active = useState(field);
    final now = DateTime.now();
    final problem = entry.problemOf(draft.value, now);
    final goal = entry.targets.goalMinutes;
    final NightDraft(:asleep, :woke) = draft.value;
    final l10n = context.l10n;
    final date = DateFormat.MMMMd(l10n.localeName).format(entry.day);

    Future<void> pick(NightField which) async {
      active.value = which;
      final shown = which == NightField.asleep
          ? asleep
          : woke ?? minuteOf(now) ~/ 5 * 5;
      final picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: shown ~/ 60, minute: shown % 60),
        helpText: which == NightField.asleep
            ? l10n.sleepNightEntryAsleepLabel
            : l10n.sleepNightEntryWokeLabel,
      );
      if (picked == null || !context.mounted) return;
      final minute = picked.hour * 60 + picked.minute;
      draft.value = which == NightField.asleep
          ? draft.value.withAsleep(minute)
          : draft.value.withWoke(minute);
    }

    return Dialog(
      backgroundColor: AppColors.surface,
      surfaceTintColor: const Color(0x00000000),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(28)),
        side: BorderSide(color: AppColors.rule),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 330),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.sleepNightTitle(
                    nightName(entry.day, WeekdayNames.of(context)),
                  ),
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                entry.current
                    ? l10n.sleepNightEntryCurrentWakeDate(date)
                    : l10n.sleepNightWakeDate(date),
                style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Expanded(
                    child: _TimeField(
                      label: l10n.sleepNightEntryAsleepLabel,
                      minute: asleep,
                      active: active.value == NightField.asleep,
                      bad: problem?.field == NightField.asleep,
                      onTap: () => pick(NightField.asleep),
                    ),
                  ),
                  Expanded(
                    child: _TimeField(
                      label: l10n.sleepNightEntryWokeLabel,
                      minute: woke,
                      hint: woke == null && entry.current
                          ? l10n.sleepNightEntryPlannedHint(
                              formatLocalTimeOfDay(context, asleep + goal),
                            )
                          : null,
                      active: active.value == NightField.woke,
                      bad: problem?.field == NightField.woke,
                      onTap: () => pick(NightField.woke),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 42),
                child: Semantics(
                  liveRegion: true,
                  child: _Total(
                    problem: problem,
                    minutes: draft.value.minutes,
                    goal: goal,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: AppDialogButton(
                      label: l10n.commonCancel,
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
                  Expanded(
                    child: AppDialogButton(
                      label: l10n.commonSave,
                      primary: true,
                      onTap: problem == null
                          ? () => Navigator.pop(context, draft.value)
                          : null,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A time of the night: its name, the time, and a hint under it. A tap
/// opens the clock.
class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.label,
    required this.minute,
    this.hint,
    required this.active,
    required this.bad,
    required this.onTap,
  });

  final String label;

  /// Minutes from midnight; null while the time is not typed in.
  final int? minute;
  final String? hint;

  /// Whether this is the time the user is busy with.
  final bool active;

  /// Whether this time has to be fixed.
  final bool bad;
  final VoidCallback onTap;

  static const _radius = BorderRadius.all(Radius.circular(14));

  @override
  Widget build(BuildContext context) {
    final minute = this.minute;
    final ring = bad
        ? AppColors.dangerInk
        : active
        ? AppColors.brand600
        : null;
    return Semantics(
      button: true,
      label: label,
      value: minute == null
          ? context.l10n.sleepNoTime
          : formatLocalTimeOfDay(context, minute),
      hint: hint,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 9),
            decoration: BoxDecoration(
              color: AppColors.mist,
              borderRadius: _radius,
              border: Border.all(color: AppColors.rule),
            ),
            foregroundDecoration: ring == null
                ? null
                : BoxDecoration(
                    borderRadius: _radius,
                    border: Border.all(color: ring, width: 2),
                  ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkMuted,
                  ),
                ),
                Text(
                  minute == null
                      ? '--:--'
                      : formatLocalTimeOfDay(context, minute),
                  style: TextStyle(
                    fontSize: 22,
                    height: 30 / 22,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: minute == null ? AppColors.inkMuted : AppColors.ink,
                  ),
                ),
                SizedBox(
                  height: 16,
                  child: Text(
                    hint ?? '',
                    style: const TextStyle(
                      fontSize: 12,
                      height: 16 / 12,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Under the times: what is wrong, or how long the night comes to.
class _Total extends StatelessWidget {
  const _Total({
    required this.problem,
    required this.minutes,
    required this.goal,
  });

  final NightProblem? problem;
  final int? minutes;
  final int goal;

  static const _style = TextStyle(
    fontSize: 14,
    height: 1.5,
    color: AppColors.ink,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final problem = this.problem;
    final minutes = this.minutes;
    if (problem != null) {
      return Text(switch (problem.fault) {
        NightFault.wakeMissing => l10n.sleepNightEntryWakeMissing,
        NightFault.wakeNotAfterAsleep => l10n.sleepNightEntryWakeNotAfterAsleep,
        NightFault.tooLong => l10n.sleepNightEntryTooLong(
          formatDurationMinutes(NightEntry.longestMinutes, l10n),
        ),
        NightFault.wakeAhead => l10n.sleepNightEntryWakeAhead,
      }, style: _style.copyWith(color: AppColors.dangerInk));
    }
    if (minutes == null) {
      return Text(
        l10n.sleepNightEntryNoWake(l10n.sleepNightTileWakeButton),
        style: _style,
      );
    }
    final duration = formatDurationMinutes(minutes, l10n);
    return Text.rich(
      TextSpan(
        style: _style,
        children: emphasizedSpans(
          l10n.sleepNightEntryTotal(duration, (minutes / goal * 100).round()),
          duration,
          const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
