import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/strength_plan_name.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/strength_series.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Siła as tables: one per plan, an exercise per row, its trainings newest
/// first. A cell lists every set of the training, one per line ("80 × 10"),
/// with the × of a column lined up. The latest training's column is tinted;
/// an arrow marks a training with a heavier top weight than the one before.
class StrengthTables extends StatelessWidget {
  const StrengthTables({super.key, required this.plans});

  /// The plans to show, each with a result.
  final List<StrengthPlan> plans;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        for (final plan in plans)
          _PlanTable(key: ValueKey(plan.id), plan: plan),
        Row(
          spacing: 5,
          children: [
            const Icon(Icons.arrow_upward, size: 11, color: AppColors.brand600),
            Flexible(
              child: Text(
                context.l10n.kpiStrengthHigherWeight,
                style: const TextStyle(
                  fontSize: 11.5,
                  height: 1.5,
                  color: AppColors.inkMuted,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

const _rule = Color(0x12292B26);
const _newestTint = Color(0xFFFCF3E8);

/// The names' column, with its padding.
const _nameWidth = 128.0;

/// Room for the arrow before the first set.
const _arrowWidth = 11.0;
const _headPadding = EdgeInsets.fromLTRB(9, 9, 9, 7);

/// Top: the line over the row and the room under it.
const _cellPadding = EdgeInsets.fromLTRB(9, 9, 9, 8);

const _headStyle = TextStyle(
  fontSize: 11.5,
  height: 1.5,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  color: AppColors.inkMuted,
);
const _nameStyle = TextStyle(
  fontSize: 12.5,
  height: 1.25,
  fontWeight: FontWeight.w500,
  color: AppColors.ink,
);
const _setStyle = TextStyle(
  fontSize: 12.5,
  height: 1.5,
  fontFeatures: [FontFeature.tabularFigures()],
  color: AppColors.ink,
);
const _weightStyle = TextStyle(
  fontSize: 12.5,
  height: 1.5,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  color: AppColors.ink,
);
const _timesStyle = TextStyle(fontSize: 11, color: AppColors.inkSubtle);

/// Every line of a cell is this tall, whatever is written in it.
const _setStrut = StrutStyle(
  fontSize: 12.5,
  height: 1.5,
  forceStrutHeight: true,
);

/// What shows at the sides of a table: the shadow of the names' column
/// once something has scrolled under it, and the fade over the right edge
/// while there are more trainings that way.
typedef _Edges = ({bool scrolled, bool more});

/// A training of the plan: what each exercise did on it, in the order of
/// the rows, and how wide the weights and the repetitions are.
typedef _Training = ({
  DateTime date,
  List<StrengthPoint?> points,
  double weightWidth,
  double repsWidth,
});

/// One plan's table.
///
/// The trainings scroll sideways under the names' column, which stays in
/// view.
class _PlanTable extends HookWidget {
  const _PlanTable({super.key, required this.plan});

  final StrengthPlan plan;

  /// The widths of a set's parts, in digits.
  static const _weightDigits = 4.3;
  static const _timesDigits = 1.7;
  static const _repsDigits = 2.1;

  /// The width of a digit of a weight, the widest of a set.
  static double _digitWidthOf(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(
        text: '0',
        style: DefaultTextStyle.of(context).style.merge(_weightStyle),
      ),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width;
  }

  _Training _trainingOf(DateTime date, double digit, AppLocalizations l10n) {
    final points = [
      for (final exercise in plan.exercises) exercise.pointOn(date),
    ];
    var weightLength = 0;
    var repsLength = 0;
    for (final point in points.nonNulls) {
      for (final set in point.sets) {
        weightLength = math.max(
          weightLength,
          l10n.formatKg(set.weightGrams).length,
        );
        repsLength = math.max(repsLength, '${set.reps}'.length);
      }
    }
    return (
      date: date,
      points: points,
      weightWidth: math.max(_weightDigits, weightLength.toDouble()) * digit,
      repsWidth: math.max(_repsDigits, repsLength.toDouble()) * digit,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = useScrollController();
    final edges = useValueNotifier<_Edges>((scrolled: false, more: false));

    void readEdges(ScrollMetrics metrics) => edges.value = (
      scrolled: metrics.pixels > 1,
      more: metrics.extentAfter > 1,
    );

    final digit = _digitWidthOf(context);
    final timesWidth = _timesDigits * digit;
    // Newest first.
    final trainings = [
      for (final date in plan.dates.reversed)
        _trainingOf(date, digit, context.l10n),
    ];
    double widthOf(_Training training) =>
        _cellPadding.horizontal +
        _arrowWidth +
        training.weightWidth +
        timesWidth +
        training.repsWidth;
    final trainingsWidth = trainings.fold(
      0.0,
      (sum, training) => sum + widthOf(training),
    );

    Widget pinned(Widget child) =>
        _Pinned(controller: controller, edges: edges, child: child);

    // The longest list of sets in a row.
    int linesOf(int row) => trainings
        .map((training) => training.points[row]?.sets.length ?? 1)
        .fold(1, math.max);

    // The names are the last cell of each row, so they are painted over the
    // trainings that scroll under them; the table runs right to left to
    // have them on the left. [rest] is the room a narrow table leaves: its
    // lines still go right across.
    Widget tableOf(double rest) => Table(
      textDirection: TextDirection.rtl,
      columnWidths: {
        0: FixedColumnWidth(rest),
        for (final (index, training) in trainings.reversed.indexed)
          index + 1: FixedColumnWidth(widthOf(training)),
        trainings.length + 1: const FixedColumnWidth(_nameWidth),
      },
      children: [
        TableRow(
          children: [
            const SizedBox.shrink(),
            for (final training in trainings.reversed)
              _DateCell(
                date: training.date,
                newest: training.date == trainings.first.date,
              ),
            pinned(const _NamesHead()),
          ],
        ),
        for (final (row, exercise) in plan.exercises.indexed)
          TableRow(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: _rule)),
            ),
            children: [
              const SizedBox.shrink(),
              for (final training in trainings.reversed)
                _SetsCell(
                  point: training.points[row],
                  weightWidth: training.weightWidth,
                  timesWidth: timesWidth,
                  repsWidth: training.repsWidth,
                ),
              pinned(_NameCell(exercise: exercise, lines: linesOf(row))),
            ],
          ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        StrengthPlanName(
          name: context.l10n.commonTrainingPlanName(plan.id),
          focus: plan.focus,
        ),
        ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0x9EFFFFFF),
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              border: Border.all(color: _rule),
            ),
            child: Stack(
              children: [
                // The scrolling stays the table's own business: nothing
                // above hears of it.
                NotificationListener<ScrollMetricsNotification>(
                  onNotification: (notification) {
                    readEdges(notification.metrics);
                    return true;
                  },
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      readEdges(notification.metrics);
                      return true;
                    },
                    child: ScrollConfiguration(
                      behavior: ScrollConfiguration.of(context)
                          .copyWith(overscroll: false, scrollbars: false),
                      child: LayoutBuilder(
                        builder: (context, constraints) =>
                            SingleChildScrollView(
                              controller: controller,
                              scrollDirection: Axis.horizontal,
                              physics: const ClampingScrollPhysics(),
                              child: Stack(
                                children: [
                                  // The latest training, from its date down.
                                  Positioned(
                                    left: _nameWidth,
                                    top: 0,
                                    bottom: 0,
                                    width: widthOf(trainings.first),
                                    child: const ColoredBox(color: _newestTint),
                                  ),
                                  tableOf(
                                    math.max(
                                      0.0,
                                      constraints.maxWidth -
                                          _nameWidth -
                                          trainingsWidth,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ),
                    ),
                  ),
                ),
                // More trainings to the right.
                Positioned(
                  top: 0,
                  right: 0,
                  bottom: 0,
                  width: 26,
                  child: IgnorePointer(
                    child: ValueListenableBuilder(
                      valueListenable: edges,
                      builder: (context, edges, child) => AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: edges.more ? 1 : 0,
                        child: child,
                      ),
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                            colors: [AppColors.surface, Color(0x00FFFEFA)],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Keeps a cell of the names' column in view while the trainings scroll
/// under it. Its shadow shows once something has.
class _Pinned extends StatelessWidget {
  const _Pinned({
    required this.controller,
    required this.edges,
    required this.child,
  });

  final ScrollController controller;
  final ValueListenable<_Edges> edges;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, child) => Transform.translate(
      offset: Offset(controller.hasClients ? controller.offset : 0, 0),
      child: child,
    ),
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: 0,
          right: -10,
          bottom: 0,
          width: 10,
          child: ValueListenableBuilder(
            valueListenable: edges,
            builder: (context, edges, child) => AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: edges.scrolled ? 1 : 0,
              child: child,
            ),
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0x1A292B26), Color(0x00292B26)],
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// "Ćwiczenie" over the names' column.
class _NamesHead extends StatelessWidget {
  const _NamesHead();

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.surface,
    child: Padding(
      padding: _headPadding,
      child: Text(context.l10n.kpiStrengthExercise, style: _headStyle),
    ),
  );
}

/// The day of a training over its column.
class _DateCell extends StatelessWidget {
  const _DateCell({required this.date, required this.newest});

  final DateTime date;

  /// Whether this is the latest training.
  final bool newest;

  @override
  Widget build(BuildContext context) => Padding(
    padding: _headPadding,
    child: Text(
      formatAxisDate(date, context.l10n.localeName),
      textAlign: TextAlign.right,
      style: newest
          ? _headStyle.copyWith(color: AppColors.brand700)
          : _headStyle,
    ),
  );
}

/// The colour key and the name of an exercise; a long name wraps.
class _NameCell extends StatelessWidget {
  const _NameCell({required this.exercise, required this.lines});

  final StrengthSeries exercise;

  /// The longest list of sets in the row.
  final int lines;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: _rule)),
    ),
    child: Padding(
      padding: _cellPadding,
      child: Stack(
        children: [
          // As tall as the sets beside it, so the cell covers all that
          // scrolls under it.
          ExcludeSemantics(
            child: Text(
              List.filled(lines, ' ').join('\n'),
              style: _setStyle,
              strutStyle: _setStrut,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 7,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: SizedBox.square(
                  dimension: 8,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: exercise.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              Expanded(child: Text(exercise.name, style: _nameStyle)),
            ],
          ),
        ],
      ),
    ),
  );
}

/// The sets of an exercise on one training, one per line; a dash when the
/// exercise was not done.
class _SetsCell extends StatelessWidget {
  const _SetsCell({
    required this.point,
    required this.weightWidth,
    required this.timesWidth,
    required this.repsWidth,
  });

  final StrengthPoint? point;

  /// The widths the column gives to the weights, the × and the
  /// repetitions, so the × of every set in it lines up.
  final double weightWidth;
  final double timesWidth;
  final double repsWidth;

  @override
  Widget build(BuildContext context) {
    final point = this.point;
    if (point == null) {
      return Padding(
        padding: _cellPadding,
        child: Text(
          '–',
          semanticsLabel: context.l10n.kpiStrengthMissingResult,
          textAlign: TextAlign.right,
          style: _setStyle.copyWith(color: AppColors.inkSubtle),
          strutStyle: _setStrut,
        ),
      );
    }

    final sets = point.sets;
    final results = sets
        .map((set) => '${context.l10n.formatKg(set.weightGrams)} × ${set.reps}')
        .join(', ');
    return Semantics(
      label: point.isUp
          ? context.l10n.kpiStrengthImprovedResult(results)
          : results,
      child: ExcludeSemantics(
        child: Padding(
          padding: _cellPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // The arrow, in the middle of the first line.
              SizedBox(
                width: _arrowWidth,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    const Text(' ', style: _setStyle, strutStyle: _setStrut),
                    if (point.isUp)
                      const Icon(
                        Icons.arrow_upward,
                        size: 10,
                        color: AppColors.brand600,
                      ),
                  ],
                ),
              ),
              SizedBox(
                width: weightWidth,
                child: _Lines([
                  for (final set in sets)
                    context.l10n.formatKg(set.weightGrams),
                ], style: _weightStyle),
              ),
              SizedBox(
                width: timesWidth,
                child: _Lines(
                  List.filled(sets.length, '×'),
                  align: TextAlign.center,
                  style: _timesStyle,
                ),
              ),
              SizedBox(
                width: repsWidth,
                child: _Lines([
                  for (final set in sets) '${set.reps}',
                ], style: _setStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One part of every set of a cell, a set per line.
class _Lines extends StatelessWidget {
  const _Lines(this.lines, {this.align = TextAlign.right, required this.style});

  final List<String> lines;
  final TextAlign align;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => Text(
    lines.join('\n'),
    textAlign: align,
    softWrap: false,
    overflow: TextOverflow.visible,
    style: style,
    strutStyle: _setStrut,
  );
}
