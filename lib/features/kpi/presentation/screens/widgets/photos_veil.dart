import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

/// The veil over the body photos: a dark card that follows the finger to
/// the left and uncovers the photos once it is pulled far enough, or
/// flicked. A tap does not open it, so the photos do not show by accident.
///
/// Let go too early, it springs back; what is behind it says when letting
/// go will show the photos. When [entering], it slides back in from the
/// left, where it went.
class PhotosVeil extends HookWidget {
  const PhotosVeil({
    super.key,
    required this.note,
    this.entering = false,
    required this.onOpened,
  });

  /// What is hidden, e.g. "6 zdjęć z 3 sesji".
  final String note;
  final bool entering;
  final VoidCallback onOpened;

  /// A swipe left over this share of the width opens the veil.
  static const _openShare = 0.35;

  /// And so does a quick one: pixels a second to the left, once it has
  /// moved a little.
  static const _flick = 600.0;

  static const _height = 136.0;
  static const _radius = BorderRadius.all(Radius.circular(20));
  static const _glide = Cubic(0.32, 0.72, 0, 1);

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    // How far the finger has gone since it came down.
    final moved = useRef(0.0);
    final shift = useState(0.0);
    final dragging = useState(false);
    final leaving = useState(false);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final past = -shift.value > width * _openShare;

        void end(double velocity) {
          if (!dragging.value) return;
          dragging.value = false;
          final flicked = velocity < -_flick && shift.value < -24;
          if (!past && !flicked) {
            shift.value = 0;
            return;
          }
          // Slides off to the left, then the photos show.
          leaving.value = true;
          shift.value = -(width + 24);
          Future<void>.delayed(Duration(milliseconds: still ? 0 : 240), () {
            if (context.mounted) onOpened();
          });
        }

        return Semantics(
          button: true,
          label: context.l10n.kpiPhotosHiddenLabel(note),
          excludeSemantics: true,
          onTap: onOpened,
          child: ClipRRect(
            borderRadius: _radius,
            child: SizedBox(
              height: _height,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // The track the veil slides off.
                  const ColoredBox(color: Color(0x0D292B26)),
                  Opacity(
                    opacity: (-shift.value / 56).clamp(0.0, 1.0),
                    child: _Under(past: past),
                  ),
                  TweenAnimationBuilder<double>(
                    tween: Tween(end: shift.value),
                    duration: dragging.value || still
                        ? Duration.zero
                        : Duration(milliseconds: leaving.value ? 260 : 460),
                    curve: leaving.value
                        ? _glide
                        : const Cubic(0.34, 1.56, 0.64, 1),
                    builder: (context, x, child) =>
                        Transform.translate(offset: Offset(x, 0), child: child),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragStart: (_) {
                        if (leaving.value) return;
                        moved.value = 0;
                        dragging.value = true;
                      },
                      onHorizontalDragUpdate: (details) {
                        if (!dragging.value) return;
                        moved.value += details.delta.dx;
                        // To the left it follows the finger; to the right
                        // it only gives a little.
                        shift.value = moved.value < 0
                            ? moved.value
                            : moved.value * 0.12;
                      },
                      onHorizontalDragEnd: (details) =>
                          end(details.primaryVelocity ?? 0),
                      onHorizontalDragCancel: () => end(0),
                      // Hidden again: the veil comes back from where it
                      // left.
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(
                          begin: entering && !still ? -1.04 : 0,
                          end: 0,
                        ),
                        duration: const Duration(milliseconds: 440),
                        curve: _glide,
                        builder: (context, x, child) => FractionalTranslation(
                          translation: Offset(x, 0),
                          child: child,
                        ),
                        child: _Face(note: note),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// What shows on the track as the veil goes: whether letting go now shows
/// the photos.
class _Under extends StatelessWidget {
  const _Under({required this.past});

  /// Whether the veil is pulled far enough.
  final bool past;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 18),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      spacing: 8,
      children: [
        AnimatedScale(
          duration: const Duration(milliseconds: 320),
          curve: const Cubic(0.34, 1.56, 0.64, 1),
          scale: past ? 1.14 : 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: past ? AppColors.brand600 : const Color(0xFFFFFFFF),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0x14292B26)),
            ),
            child: Icon(
              Icons.visibility_outlined,
              size: 18,
              color: past ? const Color(0xFFFFFFFF) : AppColors.inkMuted,
            ),
          ),
        ),
        Text(
          past
              ? context.l10n.kpiPhotosRelease
              : context.l10n.kpiPhotosKeepSliding,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: past ? AppColors.brand700 : AppColors.inkMuted,
          ),
        ),
      ],
    ),
  );
}

/// The dark face of the veil: the crossed eye, the way to swipe, the note
/// and a handle on the edge that gets pulled.
class _Face extends StatelessWidget {
  const _Face({required this.note});

  final String note;

  Widget _hint(BuildContext context) => Text(
    context.l10n.kpiPhotosSlideLeft,
    style: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Color(0xE6FFFFFF),
    ),
  );

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF465146), AppColors.night900],
      ),
      borderRadius: PhotosVeil._radius,
    ),
    child: DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-0.8, -1),
          radius: 1.6,
          colors: [Color(0x80535244), Color(0x00535244)],
          stops: [0, 0.55],
        ),
        borderRadius: PhotosVeil._radius,
      ),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 7,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0x1FFFFFFF),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0x2EFFFFFF)),
                  ),
                  child: const Icon(
                    Icons.visibility_off_outlined,
                    size: 18,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    const Icon(
                      Icons.keyboard_double_arrow_left,
                      size: 16,
                      color: Color(0xFFFFFFFF),
                    ),
                    // Light running through the words from right to left:
                    // the way to swipe.
                    if (MediaQuery.disableAnimationsOf(context))
                      _hint(context)
                    else
                      Shimmer.fromColors(
                        baseColor: const Color(0x99FFFFFF),
                        highlightColor: const Color(0xFFFFFFFF),
                        direction: ShimmerDirection.rtl,
                        period: const Duration(milliseconds: 2600),
                        child: _hint(context),
                      ),
                  ],
                ),
                Text(
                  note,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xADFFFFFF),
                  ),
                ),
              ],
            ),
          ),
          const Positioned(
            right: 8,
            top: 0,
            bottom: 0,
            child: Center(
              child: SizedBox(
                width: 4,
                height: 34,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0x52FFFFFF),
                    borderRadius: BorderRadius.all(Radius.circular(2)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
