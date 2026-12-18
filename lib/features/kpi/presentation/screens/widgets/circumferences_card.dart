import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/card_head.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/legend_chip.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/circumferences_chart.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/circumferences_limits.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// Obwody on the full view of KPI: the waist, the arm, the chest and the
/// thigh on one chart of their changes.
///
/// Under the chart is the legend: a chip for each body part with its latest
/// measurement, then whose the dashed and the dotted limits are. Tapping a
/// chip brings that body part forward and leaves only its own limits;
/// tapping it again lets go.
class CircumferencesCard extends HookWidget {
  const CircumferencesCard({super.key, required this.circumferences});

  /// Every circumference measured, oldest first.
  final List<CircumferenceMeasurement> circumferences;

  /// One colour each: the waist in ink, the arm and the chest in the app's
  /// two chart hues, the thigh in a gold apart from both.
  static Color _colorOf(BodyPart part) => switch (part) {
    BodyPart.waist => AppColors.ink,
    BodyPart.arm => AppColors.brand600,
    BodyPart.chest => const Color(0xFF567465),
    BodyPart.thigh => const Color(0xFF926C24),
  };

  @override
  Widget build(BuildContext context) {
    final chosen = useState<BodyPart?>(null);
    final locale = Localizations.localeOf(context).toLanguageTag();

    // The body parts with a measurement, the waist first.
    final series = <CircumferenceSeries>[
      for (final part in BodyPart.values)
        (
          part: part,
          color: _colorOf(part),
          entries: [
            for (final entry in circumferences)
              if (entry.part == part) entry,
          ],
        ),
    ].where((part) => part.entries.isNotEmpty).toList();
    final limits = CircumferenceLimits.of(series.map((part) => part.part));
    final latest = circumferences.lastOrNull;
    // A body part that is no longer on the chart cannot stay in front.
    final focus = series.any((part) => part.part == chosen.value)
        ? chosen.value
        : null;

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardHead(
            icon: Icons.straighten,
            title: context.l10n.kpiCircumferencesTitle,
            note: latest == null
                ? context.l10n.kpiNoMeasurements
                : context.l10n.kpiCircumferencesLatest(
                    formatShortDate(latest.date, locale),
                  ),
            sage: true,
          ),
          if (latest == null)
            CardEmptyNote(context.l10n.kpiChartAwaitingMeasurement)
          else ...[
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: CircumferencesChart(
                series: series,
                limits: limits,
                focus: focus,
                locale: locale,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final part in series)
                    LegendChip(
                      color: part.color,
                      name: context.l10n.bodyPartLabel(part.part),
                      value:
                          '${context.l10n.formatCm(part.entries.last.mm)} cm',
                      chosen: focus == part.part,
                      dimmed: focus != null && focus != part.part,
                      onTap: () =>
                          chosen.value = focus == part.part ? null : part.part,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Wrap(
                spacing: 14,
                runSpacing: 4,
                children: [
                  for (final group in limits)
                    _LimitKey(
                      limits: group,
                      steppedBack: group.stepsBackFor(focus),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Whose a kind of limit line is: a piece of the line and the name of its
/// body parts.
class _LimitKey extends StatelessWidget {
  const _LimitKey({required this.limits, required this.steppedBack});

  final CircumferenceLimits limits;

  /// Whether a body part with other limits is brought forward.
  final bool steppedBack;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    duration: const Duration(milliseconds: 240),
    opacity: steppedBack ? 0.35 : 1,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        CustomPaint(size: const Size(18, 6), painter: _LimitKeyPainter(limits)),
        Flexible(
          child: Text(
            limits.label(context.l10n),
            style: const TextStyle(
              fontSize: 12,
              height: 1.5,
              color: AppColors.inkMuted,
            ),
          ),
        ),
      ],
    ),
  );
}

class _LimitKeyPainter extends CustomPainter {
  const _LimitKeyPainter(this.limits);

  final CircumferenceLimits limits;

  @override
  void paint(Canvas canvas, Size size) => paintCircumferenceLimit(
    canvas,
    limits,
    Offset(1, size.height / 2),
    Offset(size.width - 1, size.height / 2),
  );

  @override
  bool shouldRepaint(_LimitKeyPainter oldDelegate) =>
      oldDelegate.limits != limits;
}
