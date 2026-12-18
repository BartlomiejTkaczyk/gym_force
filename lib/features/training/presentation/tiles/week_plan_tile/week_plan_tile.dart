import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/week_rack.dart';
import 'package:gym_force/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Plan na ten tydzień: the trainings of this week as kettlebells on a
/// rack, one per training. A bell carried to another day moves its
/// training there; a tap on a bell sets its training back to planned, or
/// to done or missed. A change is stored at once.
class WeekPlanTile extends ConsumerWidget {
  const WeekPlanTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final week = weekPlanViewModelProvider(WeekPlan.startOf(today));

    Future<void> store(
      Future<Result<void>> Function(WeekPlanViewModel week) change,
    ) async {
      final result = await change(ref.read(week.notifier));
      if (result is Err && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
        );
      }
    }

    return TileCard(
      icon: Icons.calendar_month_outlined,
      title: context.l10n.trainingWeekTitle,
      child: switch (ref.watch(week)) {
        AsyncData(:final value) => WeekRack(
          plan: value,
          today: today,
          onStatusChosen: (weekday, status) =>
              store((week) => week.setStatus(weekday, status)),
          onTrainingPut: ({required from, required to}) =>
              store((week) => week.put(from: from, to: to)),
        ),
        AsyncError() => Text(
          context.l10n.trainingWeekLoadFailed,
          style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        // As high as the rack with its hint.
        _ => const SizedBox(height: 211),
      },
    );
  }
}
