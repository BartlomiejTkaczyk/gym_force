import 'dart:ui';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/photo_placeholder.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_photo_image.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/open_link.dart';
import 'package:material_ui/material_ui.dart';

/// The photos of an exercise side by side: swiped, or chosen with the dots
/// under them. Without photos one placeholder stands in for the machine.
/// With a film, it comes last and its dot is a play sign; a tap on it opens
/// the film.
class ExerciseGallery extends HookWidget {
  const ExerciseGallery({
    super.key,
    required this.name,
    required this.photos,
    required this.videoUrl,
  });

  /// The exercise's name, for what the photos are read out as.
  final String name;
  final List<SessionPhoto> photos;

  /// The link to the film; null without one.
  final String? videoUrl;

  @override
  Widget build(BuildContext context) {
    final pages = usePageController();
    final current = useState(0);
    final shown = photos.isEmpty
        ? [
            SessionPhoto(
              id: '',
              caption: context.l10n.trainingGalleryMachinePhoto,
            ),
          ]
        : photos;
    final captions = [
      for (final (index, photo) in shown.indexed)
        photo.caption.isEmpty
            ? context.l10n.commonPhotoNumber(index + 1)
            : photo.caption,
    ];
    final videoUrl = this.videoUrl;
    final hasFilm = videoUrl != null;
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
              label: hasFilm
                  ? context.l10n.trainingGalleryPhotosAndVideo(name)
                  : context.l10n.trainingGalleryPhotos(name),
              child: PageView(
                controller: pages,
                onPageChanged: (index) => current.value = index,
                children: [
                  for (final (index, photo) in shown.indexed)
                    _PhotoSlide(
                      photo: photo,
                      label: context.l10n.trainingGalleryPhotoLabel(
                        name,
                        captions[index],
                      ),
                    ),
                  if (videoUrl != null) _FilmSlide(url: videoUrl),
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
          color: const Color(0xFF30332C).withValues(alpha: 0.35),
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
                  label: context.l10n.trainingGalleryShowPhoto(
                    index + 1,
                    caption,
                  ),
                  active: index == current,
                  onTap: () => onTap(index),
                ),
              if (hasFilm)
                _Dot(
                  label: context.l10n.trainingGalleryShowVideo,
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

/// A photo, filling the slide. Until its picture is read, and for a photo
/// without one, the placeholder stands in with what the photo shows.
class _PhotoSlide extends StatelessWidget {
  const _PhotoSlide({required this.photo, required this.label});

  final SessionPhoto photo;

  /// What the photo is read out as.
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: label,
    excludeSemantics: true,
    child: SessionPhotoImage(
      photoId: photo.id.isEmpty ? null : photo.id,
      width: MediaQuery.sizeOf(context).width,
      placeholder: PhotoPlaceholder(
        caption: photo.caption.isEmpty ? null : photo.caption,
      ),
    ),
  );
}

/// The film's slide: a play sign and where the film opens. A tap opens it,
/// in the YouTube app or the browser.
class _FilmSlide extends StatelessWidget {
  const _FilmSlide({required this.url});

  final String url;

  Future<void> _open(BuildContext context) async {
    if (await openLink(url) || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.trainingGalleryOpenFailed)),
    );
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.l10n.trainingGalleryOpenVideo,
    // Leaving out what is below takes its tap away from screen readers too.
    excludeSemantics: true,
    onTap: () => _open(context),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(context),
      child: const _FilmFace(),
    ),
  );
}

class _FilmFace extends StatelessWidget {
  const _FilmFace();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [SessionColors.filmFrom, Color(0xFF30332C)],
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          const DecoratedBox(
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
            context.l10n.trainingGalleryVideoTitle,
            style: const TextStyle(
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
                context.l10n.trainingGalleryYouTube,
                style: const TextStyle(fontSize: 12, color: Color(0xB3FFFFFF)),
              ),
              const Icon(Icons.open_in_new, size: 12, color: Color(0xB3FFFFFF)),
            ],
          ),
        ],
      ),
    ),
  );
}
