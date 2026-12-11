import 'package:health_force_mockup/features/kpi/domain/entities/plan_progress.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The twelve weeks of the plan as pills, in three groups of four (a
/// summary falls after each): the weeks behind are dark, the current
/// [week] is terracotta with a pale ring, the rest are empty.
class PlanWeeks extends StatelessWidget {
  const PlanWeeks({super.key, required this.week});

  /// The current week, from 1; 0 before the start, past 12 once the plan is
  /// over.
  final int week;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      spacing: 10,
      children: [
        for (
          var first = 1;
          first <= PlanProgress.planWeeks;
          first += PlanProgress.summaryEveryWeeks
        )
          Expanded(
            child: Row(
              spacing: 4,
              children: [
                for (
                  var number = first;
                  number < first + PlanProgress.summaryEveryWeeks;
                  number++
                )
                  Expanded(
                    child: _Pill(number: number, week: week),
                  ),
              ],
            ),
          ),
      ],
    ),
  );
}

class _Pill extends StatelessWidget {
  const _Pill({required this.number, required this.week});

  final int number;
  final int week;

  @override
  Widget build(BuildContext context) {
    final isNow = number == week;
    final isDone = number < week;

    return Container(
      height: 6,
      decoration: BoxDecoration(
        color: const Color(0x1A292B26),
        borderRadius: const BorderRadius.all(Radius.circular(3)),
        boxShadow: [
          if (isNow)
            const BoxShadow(color: AppColors.brand100, spreadRadius: 3),
        ],
      ),
      // The pill fills from the left, one after another.
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: isNow || isDone ? 1 : 0),
        duration: Duration(milliseconds: 420 + number * 55),
        curve: Interval(
          (number * 55) / (420 + number * 55),
          1,
          curve: const Cubic(0.32, 0.72, 0, 1),
        ),
        builder: (context, filled, _) => FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: filled,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: isNow ? const Color(0xFFE87939) : AppColors.night900,
              borderRadius: const BorderRadius.all(Radius.circular(3)),
            ),
          ),
        ),
      ),
    );
  }
}
