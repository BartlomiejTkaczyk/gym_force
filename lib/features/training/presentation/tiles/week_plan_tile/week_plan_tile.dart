import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/week_plan_tile/week_rack.dart';
import 'package:health_force_mockup/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Plan na ten tydzień: the trainings of this week as kettlebells on a
/// rack, one per training. A bell carried to another day moves its
/// training there; a tap on a bell sets its training back to planned, or
/// to done or missed.
class WeekPlanTile extends ConsumerWidget {
  const WeekPlanTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final week = weekPlanViewModelProvider(WeekPlan.startOf(today));

    return TileCard(
      icon: Icons.calendar_month_outlined,
      title: 'Plan na ten tydzień',
      child: WeekRack(
        plan: ref.watch(week),
        today: today,
        onStatusChosen: (weekday, status) =>
            ref.read(week.notifier).setStatus(weekday, status),
        onTrainingPut: ({required from, required to}) =>
            ref.read(week.notifier).put(from: from, to: to),
      ),
    );
  }
}
