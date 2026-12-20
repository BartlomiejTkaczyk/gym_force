import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/domain/entities/progress_photo.dart';
import 'package:gym_force/features/kpi/domain/values/calendar_day.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/photo_picture.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// "tydzień 3" for a day of the plan that starts on [planStartDate],
/// "przed planem" for a day before it; null without a start.
String? planWeekLabel(
  DateTime date,
  DateTime? planStartDate,
  AppLocalizations l10n,
) {
  if (planStartDate == null) return null;
  final days = planStartDate.daysUntil(date);
  return days < 0
      ? l10n.kpiPhotosBeforePlan
      : l10n.kpiPhotosPlanWeek(days ~/ 7 + 1);
}

/// The photo sessions as columns on a line, oldest first, [width] wide. It
/// opens scrolled to the newest; a fade and an arrow at an edge show there
/// is more that way.
///
/// The columns are built as they come into view, so a long history reads
/// only the photos near the ones shown.
class PhotosTimeline extends HookWidget {
  const PhotosTimeline({
    super.key,
    required this.width,
    required this.sessions,
    required this.planStartDate,
    required this.locale,
    required this.firstTurn,
    required this.onPhotoTap,
  });

  final double width;

  /// The photos of each day, oldest day first.
  final List<List<ProgressPhoto>> sessions;
  final DateTime? planStartDate;
  final String locale;

  /// The photos here come into focus after those above them.
  final int firstTurn;
  final ValueChanged<ProgressPhoto> onPhotoTap;

  /// The columns in view.
  static const visible = 3;

  /// The small print under a session's day.
  static const noteStyle = TextStyle(
    fontSize: 11.5,
    height: 1.25,
    color: AppColors.inkMuted,
  );

  static const _gap = 8.0;

  @override
  Widget build(BuildContext context) {
    final column = math.max(0.0, (width - (visible - 1) * _gap) / visible);
    final step = column + _gap;
    final last = sessions.length - 1;
    // The columns out of view to the left when it opens.
    final hidden = math.max(0, sessions.length - visible);
    final controller = useScrollController(initialScrollOffset: hidden * step);
    // Whether there is more to the left and to the right.
    final more = useState((left: hidden > 0, right: false));

    useEffect(() {
      void update() {
        if (!controller.hasClients) return;
        final position = controller.position;
        more.value = (
          left: position.pixels > 1,
          right: position.pixels < position.maxScrollExtent - 1,
        );
      }

      controller.addListener(update);
      return () => controller.removeListener(update);
    }, [controller]);

    void page(int direction) {
      final position = controller.position;
      controller.animateTo(
        (position.pixels + direction * visible * step).clamp(
          0.0,
          position.maxScrollExtent,
        ),
        duration: MediaQuery.disableAnimationsOf(context)
            ? const Duration(milliseconds: 1)
            : const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    }

    if (sessions.isEmpty) return const SizedBox.shrink();
    final most = sessions.map((photos) => photos.length).reduce(math.max);

    return SizedBox(
      width: width,
      child: Stack(
        children: [
          // Unseen and without pictures, every session's day and week over
          // as many boxes as the most photos of a day give the timeline its
          // height: a list built on demand cannot measure the columns it has
          // not built. Any day or week may take the most lines, e.g. with
          // large text.
          ExcludeSemantics(
            child: IgnorePointer(
              child: Opacity(
                opacity: 0,
                child: SizedBox(
                  width: column,
                  child: Stack(
                    fit: StackFit.passthrough,
                    children: [
                      for (final photos in sessions)
                        _Session(
                          photos: photos,
                          planStartDate: planStartDate,
                          locale: locale,
                          first: false,
                          newest: false,
                          firstTurn: 0,
                          onPhotoTap: onPhotoTap,
                          emptyBoxes: most,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: ListView.builder(
              controller: controller,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              physics: _ColumnSnapPhysics(step: step),
              itemCount: sessions.length,
              // Known widths, so it opens at the newest columns without
              // building the older ones on the way. The gap follows each
              // column but the last.
              itemExtentBuilder: (index, _) => index > last
                  ? null
                  : index == last
                  ? column
                  : step,
              itemBuilder: (context, index) => Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: column,
                  child: _Session(
                    photos: sessions[index],
                    planStartDate: planStartDate,
                    locale: locale,
                    first: index == 0,
                    newest: index == last,
                    firstTurn: firstTurn + math.max(0, index - hidden),
                    onPhotoTap: onPhotoTap,
                  ),
                ),
              ),
            ),
          ),
          if (more.value.left)
            _Edge(
              left: true,
              label: context.l10n.kpiPhotosOlder,
              onTap: () => page(-1),
            ),
          if (more.value.right)
            _Edge(
              left: false,
              label: context.l10n.kpiPhotosNewer,
              onTap: () => page(1),
            ),
        ],
      ),
    );
  }
}

/// A session on the timeline: its dot on the line, the day and the plan's
/// week, then its photos one under another.
class _Session extends StatelessWidget {
  const _Session({
    required this.photos,
    required this.planStartDate,
    required this.locale,
    required this.first,
    required this.newest,
    required this.firstTurn,
    required this.onPhotoTap,
    this.emptyBoxes,
  });

  final List<ProgressPhoto> photos;
  final DateTime? planStartDate;
  final String locale;
  final bool first;
  final bool newest;
  final int firstTurn;
  final ValueChanged<ProgressPhoto> onPhotoTap;

  /// For measuring: this many empty boxes of a photo's size in place of the
  /// photos, which then read no pictures. Null shows the photos.
  final int? emptyBoxes;

  @override
  Widget build(BuildContext context) {
    final day = formatShortDate(photos.first.date, locale);
    final week = planWeekLabel(photos.first.date, planStartDate, context.l10n);
    final emptyBoxes = this.emptyBoxes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomPaint(
          size: const Size.fromHeight(14),
          painter: _RailPainter(first: first, newest: newest),
        ),
        const SizedBox(height: 4),
        Text(
          day,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            height: 1.25,
            fontWeight: FontWeight.w600,
            color: newest ? AppColors.ink : AppColors.inkMuted,
          ),
        ),
        if (week != null)
          Text(
            week,
            textAlign: TextAlign.center,
            style: PhotosTimeline.noteStyle,
          ),
        const SizedBox(height: 7),
        if (emptyBoxes != null)
          for (var index = 0; index < emptyBoxes; index++)
            Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : 6),
              // The same shape as a picture.
              child: const AspectRatio(aspectRatio: 3 / 4),
            )
        else
          for (final (index, photo) in photos.indexed)
            Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : 6),
              child: PhotoPicture(
                key: ValueKey(photo.id),
                photoId: photo.id,
                label: context.l10n.kpiPhotosDateLabel(index + 1, day),
                turn: firstTurn + index,
                onTap: () => onPhotoTap(photo),
              ),
            ),
      ],
    );
  }
}

/// The line the sessions sit on, with a dot for this one; the newest is
/// filled.
class _RailPainter extends CustomPainter {
  const _RailPainter({required this.first, required this.newest});

  final bool first;
  final bool newest;

  @override
  void paint(Canvas canvas, Size size) {
    final middle = Offset(size.width / 2, 7);
    // The line runs into the gaps, so it joins the next column's.
    canvas.drawLine(
      Offset(first ? middle.dx : -4, 7),
      Offset(newest ? middle.dx : size.width + 4, 7),
      Paint()
        ..color = const Color(0x24292B26)
        ..strokeWidth = 1,
    );
    if (newest) {
      canvas
        ..drawCircle(middle, 7, Paint()..color = AppColors.brand100)
        ..drawCircle(middle, 5, Paint()..color = const Color(0xFFFFFFFF))
        ..drawCircle(middle, 3.5, Paint()..color = AppColors.brand600);
    } else {
      canvas
        ..drawCircle(middle, 5, Paint()..color = const Color(0xFFFFFFFF))
        ..drawCircle(
          middle,
          4,
          Paint()
            ..color = const Color(0x4D292B26)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
    }
  }

  @override
  bool shouldRepaint(_RailPainter oldDelegate) =>
      oldDelegate.first != first || oldDelegate.newest != newest;
}

/// A fade and an arrow at an edge of the timeline, when there are more
/// sessions that way.
class _Edge extends StatelessWidget {
  const _Edge({required this.left, required this.label, required this.onTap});

  final bool left;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Positioned(
    left: left ? 0 : null,
    right: left ? null : 0,
    top: 0,
    bottom: 0,
    width: 40,
    child: Stack(
      fit: StackFit.expand,
      children: [
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: left ? Alignment.centerLeft : Alignment.centerRight,
                end: left ? Alignment.centerRight : Alignment.centerLeft,
                colors: const [AppColors.surface, Color(0x00FFFEFA)],
              ),
            ),
          ),
        ),
        Align(
          alignment: left ? Alignment.centerLeft : Alignment.centerRight,
          child: Semantics(
            button: true,
            label: label,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0x14292B26)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x2E292B26),
                      offset: Offset(0, 2),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Icon(
                  left ? Icons.chevron_left : Icons.chevron_right,
                  size: 19,
                  color: AppColors.ink,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// Scrolling that comes to rest with a column at the left edge, the
/// columns being [step] apart.
class _ColumnSnapPhysics extends ScrollPhysics {
  const _ColumnSnapPhysics({required this.step, super.parent});

  final double step;

  @override
  _ColumnSnapPhysics applyTo(ScrollPhysics? ancestor) =>
      _ColumnSnapPhysics(step: step, parent: buildParent(ancestor));

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    // Past an end: the usual way back.
    if ((velocity <= 0 && position.pixels <= position.minScrollExtent) ||
        (velocity >= 0 && position.pixels >= position.maxScrollExtent)) {
      return super.createBallisticSimulation(position, velocity);
    }
    final tolerance = toleranceFor(position);
    // A flick carries it a column or more further.
    final carried = velocity.abs() < tolerance.velocity
        ? 0.0
        : (velocity / 900).clamp(-3.0, 3.0) + 0.5 * velocity.sign;
    final target = ((position.pixels / step + carried).roundToDouble() * step)
        .clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((target - position.pixels).abs() < tolerance.distance) return null;
    return ScrollSpringSimulation(
      spring,
      position.pixels,
      target,
      velocity,
      tolerance: tolerance,
    );
  }

  @override
  bool get allowImplicitScrolling => false;
}
