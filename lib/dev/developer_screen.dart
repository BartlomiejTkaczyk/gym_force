import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/di/rest_countdown_provider.dart';
import 'package:gym_force/features/training/di/rest_reminder_provider.dart';
import 'package:gym_force/features/training/presentation/formatters/rest_countdown_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/link_row.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Development tool: the developer's screen, opened from Profile once
/// developer mode is on. Tries out what is hard to reach otherwise, e.g.
/// the countdown of a rest in the Dynamic Island without a training.
///
/// [onBack] leaves the screen.
class DeveloperScreen extends ConsumerWidget {
  const DeveloperScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  /// The length of the rest tried out.
  static const _rest = Duration(seconds: 90);

  /// [_rest] as the countdown shows it.
  static const _restTime = '1:30';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countdown = ref.watch(restCountdownProvider);
    final reminder = ref.watch(restReminderProvider);
    final l10n = context.l10n;
    final exercise = l10n.developerSampleExercise;

    Future<void> run(Future<Result<void>> action, String done) async {
      final result = await action;
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result is Ok<void> ? done : l10n.developerActionFailed),
        ),
      );
    }

    // As in a training: the countdown, and the notification whose sound
    // says that the rest is over.
    Future<Result<void>> startRest() async {
      final now = DateTime.now();
      final endsAt = now.add(_rest);
      await reminder.requestPermission();
      final shown = await countdown.show(
        startedAt: now,
        endsAt: endsAt,
        exercise: exercise,
        nextSet: 2,
        setCount: 3,
        texts: restCountdownTexts(
          l10n,
          exercise: exercise,
          nextSet: 2,
          setCount: 3,
        ),
      );
      final scheduled = await reminder.schedule(
        at: endsAt,
        title: l10n.trainingRestNotificationTitle,
        body: l10n.trainingRestNotificationBody(2, exercise),
      );
      return shown is Err<void> ? shown : scheduled;
    }

    Future<Result<void>> endRest() async {
      final ended = await countdown.end();
      final cancelled = await reminder.cancel();
      return ended is Err<void> ? ended : cancelled;
    }

    void showRest() => run(startRest(), l10n.developerRestStarted(_restTime));

    return Scaffold(
      backgroundColor: AppColors.mist,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 4, bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ScreenHeader(title: l10n.developerTitle, onBack: onBack),
                  SettingsGroup(
                    title: l10n.developerIslandTitle,
                    note: l10n.developerIslandNote,
                    children: [
                      LinkRow(
                        icon: const RowIcon(
                          icon: Icons.timer_outlined,
                          background: AppColors.brand100,
                          foreground: AppColors.brand700,
                        ),
                        label: l10n.developerShowRest,
                        value: l10n.developerShowRestValue(_restTime),
                        onTap: showRest,
                      ),
                      LinkRow(
                        icon: const RowIcon(
                          icon: Icons.stop_circle_outlined,
                          background: AppColors.mist,
                          foreground: AppColors.ink,
                        ),
                        label: l10n.developerEndRest,
                        value: l10n.developerEndRestValue,
                        onTap: () => run(endRest(), l10n.developerRestEnded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
