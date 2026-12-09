import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/week_plan_tile/week_rack.dart';
import 'package:health_force_mockup/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/tile_card.dart';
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
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
      }
    }

    return TileCard(
      icon: Icons.calendar_month_outlined,
      title: 'Plan na ten tydzień',
      child: switch (ref.watch(week)) {
        AsyncData(:final value) => WeekRack(
          plan: value,
          today: today,
          onStatusChosen: (weekday, status) =>
              store((week) => week.setStatus(weekday, status)),
          onTrainingPut: ({required from, required to}) =>
              store((week) => week.put(from: from, to: to)),
        ),
        AsyncError() => const Text(
          'Nie udało się wczytać planu tygodnia.',
          style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        // As high as the rack with its hint.
        _ => const SizedBox(height: 211),
      },
    );
  }
}
