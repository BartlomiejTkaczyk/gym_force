import 'package:gym_force/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:gym_force/features/kpi/domain/entities/weight_measurement.dart';
import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/providers/measurement_plan_provider.dart';
import 'package:gym_force/features/kpi/presentation/tiles/body_figure_tile/body_figure_painter.dart';
import 'package:gym_force/features/kpi/presentation/view_models/circumference_measurements_view_model.dart';
import 'package:gym_force/features/kpi/presentation/view_models/weight_measurements_view_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Ciało: all the body measurements on one dark card, on a figure of a
/// person – the arm, the chest, the waist and the thigh at their height,
/// the body weight under the feet. Each shows the latest measurement in
/// white and, once measured since the start of the plan, the first such
/// measurement in grey under it. Read only: the measurements are entered on
/// Następne pomiary.
class BodyFigureTile extends ConsumerWidget {
  const BodyFigureTile({super.key});

  static const _grey = Color(0x73FFFFFF);

  /// Where each part is measured on the figure. The arm and the thigh have
  /// their labels on the left, the chest and the waist on the right, so the
  /// labels do not meet.
  static const _spots = {
    BodyPart.chest: FigureSpot(
      y: 92,
      x1: 132,
      x2: 188,
      onLeft: false,
      labelY: 72,
    ),
    BodyPart.waist: FigureSpot(
      y: 145,
      x1: 136,
      x2: 184,
      onLeft: false,
      labelY: 160,
    ),
    BodyPart.arm: FigureSpot(
      y: 112,
      x1: 113,
      x2: 130,
      onLeft: true,
      labelY: 96,
    ),
    BodyPart.thigh: FigureSpot(
      y: 206,
      x1: 130.5,
      x2: 155.5,
      onLeft: true,
      labelY: 218,
    ),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(measurementPlanProvider).value;
    final weights =
        ref.watch(weightMeasurementsViewModelProvider).value ??
        const <WeightMeasurement>[];
    final circumferences =
        ref.watch(circumferenceMeasurementsViewModelProvider).value ??
        const <CircumferenceMeasurement>[];
    final start = plan?.planStartDate;
    final locale = Localizations.localeOf(context).toLanguageTag();

    // The latest measurement, and the one to set it against: the first on
    // or after the start of the plan, or the very first without a start.
    // Until something is measured since the start, there is none: a value
    // from before it is not shown as the one at the start.
    _Values? valuesOf(List<(DateTime, int)> list) {
      if (list.isEmpty) return null;
      final first = start == null
          ? list.first
          : list.where((entry) => !entry.$1.isBefore(start)).firstOrNull;
      return (latest: list.last.$2, first: first?.$2);
    }

    final weight = valuesOf([
      for (final entry in weights) (entry.date, entry.grams),
    ]);
    final parts = {
      for (final part in _spots.keys)
        part: valuesOf([
          for (final entry in circumferences)
            if (entry.part == part) (entry.date, entry.mm),
        ]),
    };
    // The grey values are named only when there are any.
    final anyFirst = [
      weight,
      ...parts.values,
    ].any((values) => values?.first != null);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF465146), Color(0xFF30332C)],
        ),
        borderRadius: const BorderRadius.all(Radius.circular(28)),
        border: Border.all(color: const Color(0x1AFFFFFF)),
        boxShadow: const [
          BoxShadow(
            color: Color(0xB3262C27),
            offset: Offset(0, 18),
            blurRadius: 40,
            spreadRadius: -18,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 8,
            children: [
              Semantics(
                header: true,
                child: Text(
                  context.l10n.kpiBodyTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: context.l10n.kpiBodyNow,
                      style: const TextStyle(color: Color(0xFFFFFFFF)),
                    ),
                    if (anyFirst)
                      TextSpan(
                        text: start == null
                            ? ' · ${context.l10n.kpiBodyFirstMeasurement}'
                            : ' · ${context.l10n.kpiBodyStartDate(formatShortDate(start, locale))}',
                      ),
                  ],
                ),
                style: const TextStyle(fontSize: 12, color: Color(0x99FFFFFF)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AspectRatio(
            aspectRatio:
                BodyFigurePainter.boxSize.width /
                BodyFigurePainter.boxSize.height,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final scale =
                    constraints.maxWidth / BodyFigurePainter.boxSize.width;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: ExcludeSemantics(
                        child: CustomPaint(
                          painter: BodyFigurePainter(
                            spots: _spots.values.toList(),
                          ),
                        ),
                      ),
                    ),
                    for (final MapEntry(key: part, value: spot)
                        in _spots.entries)
                      Positioned(
                        top: spot.labelY * scale,
                        left: spot.onLeft ? 0 : null,
                        right: spot.onLeft ? null : 0,
                        width: BodyFigurePainter.labelWidth * scale,
                        child: FractionalTranslation(
                          translation: const Offset(0, -0.5),
                          child: _Reading(
                            label: context.l10n.bodyPartLabel(part),
                            unit: 'cm',
                            values: parts[part],
                            firstName: start == null
                                ? context.l10n.kpiBodyFirstMeasurement
                                : context.l10n.kpiBodyAtStart,
                            format: context.l10n.formatCm,
                            align: spot.onLeft
                                ? CrossAxisAlignment.start
                                : CrossAxisAlignment.end,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          // The body weight, under the feet.
          Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.only(top: 12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x1FFFFFFF))),
            ),
            child: _Reading(
              label: context.l10n.kpiBodyWeight,
              unit: 'kg',
              values: weight,
              firstName: start == null
                  ? context.l10n.kpiBodyFirstMeasurement
                  : context.l10n.kpiBodyAtStart,
              format: context.l10n.formatKg,
              align: CrossAxisAlignment.center,
            ),
          ),
        ],
      ),
    );
  }
}

/// The latest value of a measurement, and the one to set it against, if
/// there is one yet.
typedef _Values = ({int latest, int? first});

/// A measurement on the card: its name, the latest value in white and the
/// value to set it against in grey; "brak pomiaru" without any.
class _Reading extends StatelessWidget {
  const _Reading({
    required this.label,
    required this.unit,
    required this.values,
    required this.firstName,
    required this.format,
    required this.align,
  });

  final String label;
  final String unit;

  /// Null without a measurement.
  final _Values? values;

  /// What a screen reader calls the grey value, e.g. "na starcie".
  final String firstName;
  final String Function(int value) format;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    final values = this.values;
    final first = values?.first;

    return MergeSemantics(
      child: Column(
        crossAxisAlignment: align,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.92,
              color: Color(0x99FFFFFF),
            ),
          ),
          if (values != null) ...[
            Text(
              '${format(values.latest)} $unit',
              style: const TextStyle(
                fontSize: 17,
                height: 1.25,
                fontWeight: FontWeight.w600,
                color: Color(0xFFFFFFFF),
              ),
            ),
            if (first != null)
              Text(
                '${format(first)} $unit',
                semanticsLabel: context.l10n.kpiBodyBaseline(
                  firstName,
                  '${format(first)} $unit',
                ),
                style: const TextStyle(
                  fontSize: 12,
                  color: BodyFigureTile._grey,
                ),
              ),
          ] else
            Text(
              context.l10n.kpiBodyNoMeasurement,
              style: const TextStyle(fontSize: 13, color: BodyFigureTile._grey),
            ),
        ],
      ),
    );
  }
}
