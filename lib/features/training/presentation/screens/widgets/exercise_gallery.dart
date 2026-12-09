import 'dart:ui';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/training/presentation/screens/widgets/photo_placeholder.dart';
import 'package:health_force_mockup/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The photos of an exercise side by side: swiped, or chosen with the dots
/// under them. Without photos one placeholder stands in for the machine.
/// With a film, it comes last and its dot is a play sign.
class ExerciseGallery extends HookWidget {
  const ExerciseGallery({
    super.key,
    required this.name,
    required this.photoCaptions,
    required this.hasFilm,
  });

  /// The exercise's name, for what the photos are read out as.
  final String name;
  final List<String> photoCaptions;
  final bool hasFilm;

  @override
  Widget build(BuildContext context) {
    final pages = usePageController();
    final current = useState(0);
    final captions = photoCaptions.isEmpty
        ? const ['Zdjęcie maszyny']
        : photoCaptions;
    final count = captions.length + (hasFilm ? 1 : 0);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    void show(int index) => reduceMotion
        ? pages.jumpToPage(index)
        : pages.animateToPage(
            index,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
          );

    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Stack(
        children: [
          Positioned.fill(
            child: Semantics(
              label: hasFilm ? 'Zdjęcia i film: $name' : 'Zdjęcia: $name',
              child: PageView(
                controller: pages,
                onPageChanged: (index) => current.value = index,
                children: [
                  for (final caption in captions)
                    PhotoPlaceholder(
                      label: '$name: $caption',
                      caption: caption,
                    ),
                  if (hasFilm) const _FilmSlide(),
                ],
              ),
            ),
          ),
          if (count > 1)
            Positioned(
              left: 0,
              right: 0,
              bottom: 10,
              child: Center(
                child: _Dots(
                  captions: captions,
                  hasFilm: hasFilm,
                  current: current.value,
                  onTap: show,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The dots under the photos, on a dark frosted pill: the current one is
/// long and white.
class _Dots extends StatelessWidget {
  const _Dots({
    required this.captions,
    required this.hasFilm,
    required this.current,
    required this.onTap,
  });

  final List<String> captions;
  final bool hasFilm;
  final int current;
  final ValueChanged<int> onTap;

  static const _pill = BorderRadius.all(Radius.circular(99));

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: _pill,
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFF12163A).withValues(alpha: 0.35),
          borderRadius: _pill,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 2,
            children: [
              for (final (index, caption) in captions.indexed)
                _Dot(
                  label: 'Pokaż zdjęcie ${index + 1}: $caption',
                  active: index == current,
                  onTap: () => onTap(index),
                ),
              if (hasFilm)
                _Dot(
                  label: 'Pokaż film',
                  active: current == captions.length,
                  film: true,
                  onTap: () => onTap(captions.length),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.label,
    required this.active,
    required this.onTap,
    this.film = false,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final bool film;

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFFFFFFFF) : const Color(0x99FFFFFF);

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: 16,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Center(
              child: film
                  ? Icon(Icons.play_arrow_rounded, size: 13, color: color)
                  : AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: active ? 16 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(3),
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The film's slide: a play sign and where the film opens. Opening it is
/// not there yet.
class _FilmSlide extends StatelessWidget {
  const _FilmSlide();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [SessionColors.filmFrom, Color(0xFF12163A)],
      ),
    ),
    child: Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0x26FFFFFF),
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(color: Color(0x4DFFFFFF)),
              ),
            ),
            child: SizedBox.square(
              dimension: 56,
              child: Icon(
                Icons.play_arrow_rounded,
                size: 30,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ),
          Text(
            'Film: jak wykonać',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFFFFFF),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              Text(
                'Otwórz na YouTube',
                style: TextStyle(fontSize: 12, color: Color(0xB3FFFFFF)),
              ),
              Icon(Icons.open_in_new, size: 12, color: Color(0xB3FFFFFF)),
            ],
          ),
        ],
      ),
    ),
  );
}
