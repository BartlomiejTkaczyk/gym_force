import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/training_history.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/card_head.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/slide_segmented.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/strength_chart.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/strength_series.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/strength_table.dart';
import 'package:health_force_mockup/features/kpi/presentation/screens/widgets/swap_in.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// How Siła shows the results.
enum _View {
  table('Tabela', 'Wszystkie serie, od najnowszego treningu'),
  chart('Wykres', 'Najwyższy ciężar na treningu i powtórzenia z nim');

  const _View(this.label, this.note);

  final String label;

  /// The line under the card's title.
  final String note;
}

/// Siła on the full view of KPI: every exercise training by training, as a
/// table (the default) or a chart, for plan A, plan B or both.
///
/// The table and the chart differ a lot in height: the card glides from one
/// to the other.
class StrengthCard extends HookWidget {
  const StrengthCard({super.key, required this.history});

  final TrainingHistory history;

  @override
  Widget build(BuildContext context) {
    final plans = useMemoized(() => strengthPlansOf(history), [history]);
    final view = useState(_View.table);
    // The plan to show; null for all of them.
    final choice = useState<String?>(null);
    // The exercise brought forward on the chart.
    final chosen = useState<String?>(null);

    final planId =
        plans.length > 1 && plans.any((plan) => plan.id == choice.value)
        ? choice.value
        : null;
    final shown = useMemoized(
      () => planId == null
          ? plans
          : [plans.firstWhere((plan) => plan.id == planId)],
      [plans, planId],
    );
    final chosenId =
        shown.any(
          (plan) =>
              plan.exercises.any((exercise) => exercise.id == chosen.value),
        )
        ? chosen.value
        : null;
    final still = MediaQuery.disableAnimationsOf(context);

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardHead(
            icon: Icons.fitness_center,
            title: 'Siła',
            note: view.value.note,
          ),
          if (plans.isEmpty)
            const CardEmptyNote('Po pierwszym treningu pojawią się tu wyniki.')
          else ...[
            Padding(
              padding: const EdgeInsets.only(top: 14),
              // Side by side; one under the other only when the text is
              // set very large.
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 8,
                runSpacing: 8,
                children: [
                  SlideSegmented<_View>(
                    label: 'Widok',
                    options: [
                      for (final view in _View.values) (view, view.label),
                    ],
                    value: view.value,
                    onChanged: (next) => view.value = next,
                  ),
                  SlideSegmented<String?>(
                    label: 'Trening',
                    options: [
                      for (final plan in plans) (plan.id, plan.id),
                      if (plans.length > 1) (null, 'Oba'),
                    ],
                    value: plans.length > 1 ? planId : plans.single.id,
                    onChanged: (next) {
                      choice.value = next;
                      chosen.value = null;
                    },
                  ),
                ],
              ),
            ),
            AnimatedSize(
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 440),
              curve: const Cubic(0.32, 0.72, 0, 1),
              alignment: Alignment.topCenter,
              // Another view or choice of plans is a new body: it fades in,
              // and a chart draws its lines again.
              child: SwapIn(
                key: ValueKey((view.value, planId)),
                child: switch (view.value) {
                  _View.table => StrengthTables(plans: shown),
                  _View.chart => StrengthChart(
                    plans: shown,
                    chosenId: chosenId,
                    onChosen: (id) => chosen.value = id,
                  ),
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
